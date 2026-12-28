// Simulates whole games of Risk: Europe to compare house rules.
//   node scripts/risk-europe-sim.mjs [games] [players]
// Players look one round ahead: they try each pair of cards, score the board that
// results, and pick the best with some error. WEIGHTS came from self-play
// (scripts/risk-europe-tune.mjs). Compare rows. Don't read a row as a forecast.
//
// Map, tax values, and rules were read from the rulebook page images. Kiev's tax
// value is partly hidden there and assumed to be 2. The mix of the eight order
// cards comes from a search summary of a BGG review. Left out: the Berlin free
// Manoeuvre and recruiting outside cities with Kiev. Mercenary bids are random.
import assert from "node:assert/strict";
import { spawn } from "node:child_process";
import { fileURLToPath } from "node:url";

const LINKS = `Norway:Sweden,Scotland,Denmark Sweden:Finland,Denmark Finland:Estonia,Novgorod
Scotland:England,Ireland England:Wales,Lorraine,Normandy Ireland:Wales,Brittany
Estonia:Novgorod,Lithuania,Smolensk Novgorod:Smolensk Lithuania:Polotsk,Prussia,Pomerania
Smolensk:Polotsk,Rusland Polotsk:Prussia,Poland,Rusland Prussia:Pomerania,Poland
Pomerania:Saxony,Poland,Bohemia Friesland:Denmark,Saxony,Lorraine Denmark:Saxony
Saxony:Lorraine,Franconia,Bohemia Poland:Bohemia,Highlands,Galicia,Rusland Rusland:Galicia
Galicia:Highlands,Hungary,Bulgaria Highlands:Bohemia,Hungary,Bavaria Bohemia:Franconia,Bavaria
Franconia:Lorraine,Swabia,Bavaria Swabia:Lorraine,Bavaria,Lombardy,Burgundy
Bavaria:Lombardy,Hungary,Venice Lorraine:France,Burgundy Normandy:France,Brittany
Brittany:France,Leon France:Burgundy,Navarre,Barcelona Burgundy:Lombardy,Barcelona
Lombardy:Rome,Venice Rome:Sicily,Sardinia Venice:Hungary,Serbia,Sicily Hungary:Serbia,Bulgaria
Serbia:Bulgaria,Greece Bulgaria:Greece,Turkey Greece:Turkey,Tunisia Sardinia:Tunisia
Leon:Navarre,Valencia,Granada,Portugal,Morocco Navarre:Barcelona,Valencia Barcelona:Valencia
Valencia:Granada,Algeria Morocco:Algeria Algeria:Tunisia`;
export const MAP = {};
for (const part of LINKS.split(/\s+/)) {
  const [a, list] = part.split(":");
  for (const b of list.split(",")) {
    (MAP[a] ??= new Set()).add(b);
    (MAP[b] ??= new Set()).add(a);
  }
}
const GOLD = { England: 3, France: 3, Leon: 3, Saxony: 4, Rome: 4, Sweden: 3, Rusland: 2, Turkey: 3 };
const BLACK = { Ireland: 2, Novgorod: 4, Poland: 2, Swabia: 2, Hungary: 3, Greece: 2, Algeria: 3 };
const NAMES = Object.keys(MAP);
const N = NAMES.length;
const id = Object.fromEntries(NAMES.map((n, i) => [n, i]));
const ADJ = NAMES.map((n) => [...MAP[n]].map((m) => id[m]));
const TAX = NAMES.map((n) => GOLD[n] ?? BLACK[n] ?? 0);
const CROWN = NAMES.map((n) => (n === "Rome" ? 2 : TAX[id[n]] ? 1 : 0));
const { England, France, Leon, Saxony, Sweden, Turkey } = id;

const HAND = ["econ", "econ", "king", "fortify", "fortify", "siege", "split", "split"];
const COST = [1, 2, 3, 10];
const CAP = [35, 12, 12, 4];
const MIGHT = [1, 1.6, 2.3, 2.5];

// Four styles from separate self-play runs. Each game seats a random mix.
export const STYLES = [
  { crown: 18.657, income: 0.47, coin: 0.5, idle: 0.1, army: 0.837, threat: 1.298, rival: 1.616, danger: 3.301, card: 3, reach: 2.245, land: 0.154 },
  { crown: 10, income: 0.33, coin: 0.036, idle: 0.041, army: 0.35, threat: 0.5, rival: 2.492, danger: 14.731, card: 1.736, reach: 0.712, land: 0.2 },
  { crown: 14.666, income: 1.942, coin: 0.255, idle: 0.1, army: 0.35, threat: 0.5, rival: 3, danger: 11.861, card: 2.136, reach: 1.078, land: 0.2 },
  { crown: 13.663, income: 0.56, coin: 0.461, idle: 0.1, army: 0.478, threat: 0.941, rival: 1.533, danger: 4.957, card: 3, reach: 0.433, land: 0.235 },
];
export const WEIGHTS = STYLES[0];

export const RULES = {
  players: 3,
  target: null, // official: 7, 8, 10 for 4, 3, 2 players
  cap: 30, // last round
  mercenaries: "bid", // "cycle": one auction per four rounds. "still": they only defend
  price: 10, // crown card price
  limit: 8, // most crown cards one player may own
  ration: false, // at most one crown card per player per four rounds
  sale: null, // [round, price] from that round on
  sink: null, // [round, target] from that round on
  lead: null, // [every, by]: win by leading by that much at the end of every nth round
  coronation: 0, // score crowns at the end of every nth round, highest total wins at the cap
  finale: 1, // how many times the last coronation counts
  trophy: false, // taking a rival's city in battle earns a permanent crown, once a round
  realm: false, // the largest connected kingdom is worth one crown, ties to nobody
  harvest: false, // everyone taxes for free whenever cards return to hand
  purse: 0, // extra starting coins
  luck: true, // false: battles go to the likelier winner
  noise: 0.3, // how badly players judge a plan, or one value per player
  novices: 0, // how many players never think to buy crown cards
};

const rngFrom = (seed) => () => {
  seed = (seed + 0x6d2b79f5) | 0;
  let t = Math.imul(seed ^ (seed >>> 15), 1 | seed);
  t = (t + Math.imul(t ^ (t >>> 7), 61 | t)) ^ t;
  return ((t ^ (t >>> 14)) >>> 0) / 4294967296;
};
const size = (a) => a[0] + a[1] + a[2] + a[3];
const might = (a) => a[0] * MIGHT[0] + a[1] * MIGHT[1] + a[2] * MIGHT[2] + a[3] * MIGHT[3];
// Logistic fit to the exact odds in odds.mjs, used only for decisions.
export const chance = (x, y, castle) => {
  if (castle) y *= 1.25;
  if (x <= 0) return 0;
  if (y <= 0) return 1;
  return 1 / (1 + Math.exp(-1.36 * Math.sqrt((x + y) / 2) * Math.log(x / y)));
};
const lose = (a, hits) => {
  const b = [...a];
  for (let i = 0; i < 4 && hits > 0; i++) {
    const n = Math.min(b[i], hits);
    b[i] -= n;
    hits -= n;
  }
  return b;
};
// Move n units, strongest first. Siege Weapons go only when asked.
const split = (army, n, siege = true) => {
  const go = [0, 0, 0, 0], stay = [...army];
  for (const i of siege ? [3, 2, 1, 0] : [2, 1, 0, 3]) {
    const k = Math.min(stay[i], n);
    go[i] = k;
    stay[i] -= k;
    n -= k;
  }
  return [go, stay];
};
const join = (a, b) => [a[0] + b[0], a[1] + b[1], a[2] + b[2], a[3] + b[3]];
// Armies are never changed in place, so a shallow copy of the state is safe.
const copy = (S) => ({ ...S, owner: [...S.owner], army: [...S.army], castle: [...S.castle], foe: [...S.foe], coins: [...S.coins], cards: [...S.cards], buys: [...S.buys] });

export function play(options, seed, minds) {
  const o = { ...RULES, ...options };
  const rnd = rngFrom(seed);
  const die = () => 1 + Math.floor(rnd() * 6);
  const pick = (list) => list[Math.floor(rnd() * list.length)];
  const shuffle = (list) => {
    const a = [...list];
    for (let i = a.length - 1; i > 0; i--) {
      const j = Math.floor(rnd() * (i + 1));
      [a[i], a[j]] = [a[j], a[i]];
    }
    return a;
  };
  const P = o.players;
  const base = o.target ?? { 4: 7, 3: 8, 2: 10 }[P];
  const mind = Array.from({ length: P }, (_, i) => minds?.[i] ?? pick(STYLES));
  const shy = Array.from({ length: P }, (_, i) => i < o.novices);
  const count = { orders: 0, bids: 0, battles: 0, throws: 0, taken: 0 };
  let round = 1, first = 0, planned = false;
  const spentRound = Array(4).fill(false); // one crown card a round, even with two Spend orders
  const target = () => (o.sink && round >= o.sink[0] ? o.sink[1] : base);
  const price = () => (o.sale && round >= o.sale[0] ? o.sale[1] : o.price);
  const bought = Array(P).fill(-1); // cycle of each player's last crown card
  const cycle = () => Math.floor((round - 1) / 4);
  const mayBuy = (Q, s) => Q.supply && !spentRound[s] && !(planned && Q.buys[s] > S.buys[s]) && Q.buys[s] < o.limit && !(o.ration && bought[s] === cycle());
  const isCount = () => o.coronation && round % o.coronation === 0;

  let S = {
    owner: Array(N).fill(-1), army: Array(N).fill(null), castle: Array(N).fill(false), foe: Array(N).fill(null),
    coins: Array(4).fill(5 + o.purse), cards: Array(4).fill(0), buys: Array(4).fill(0), supply: 8,
  };
  const glory = Array(P).fill(0);

  // Setup
  const place = (s, t, men, castle, spread) => {
    S.owner[t] = s;
    S.castle[t] = castle;
    S.coins[s] += TAX[t];
    const near = ADJ[t].filter((n) => !TAX[n] && S.owner[n] < 0);
    // Step toward an empty city when there is one.
    const best = near.sort((a, b) => ADJ[b].filter((x) => TAX[x] && S.owner[x] < 0).length - ADJ[a].filter((x) => TAX[x] && S.owner[x] < 0).length)[0];
    const out = spread && best !== undefined ? Math.floor(men / 2) : 0;
    S.army[t] = [men - out, 0, 0, 0];
    if (out) (S.owner[best] = s), (S.army[best] = [out, 0, 0, 0]);
  };
  let free = shuffle(Object.keys(GOLD).map((n) => id[n]));
  for (let m = P; m < 4; m++) for (let i = 0; i < (P === 3 ? 2 : 1); i++) place(m, free.pop(), 10, i === 0, false);
  first = Math.floor(rnd() * P);
  for (let i = 0; i < { 4: 1, 3: 2, 2: 3 }[P]; i++) {
    for (let k = 0; k < P; k++) {
      const s = (first + k) % P;
      const score = (t) => TAX[t] + 4 * CROWN[t] + 3 * rnd() + ADJ[t].filter((x) => S.owner[x] === s || ADJ[x].some((y) => S.owner[y] === s)).length +
        ADJ[t].filter((x) => TAX[x] && S.owner[x] < 0).length;
      const t = free.map((x) => [score(x), x]).sort((a, b) => b[0] - a[0])[0][1];
      free = free.filter((x) => x !== t);
      place(s, t, P === 4 ? 10 : 5, i < (P === 2 ? 2 : 1), true);
    }
  }

  // Connected kingdoms: the best taxable one and the biggest.
  const kingdoms = (Q, s) => {
    const seen = new Uint8Array(N);
    let income = 0, cities = [], largest = 0;
    for (let c = 0; c < N; c++) {
      if (seen[c] || Q.owner[c] !== s || Q.foe[c]) continue;
      const list = [c];
      seen[c] = 1;
      let value = 0, city = false;
      for (let i = 0; i < list.length; i++) {
        const t = list[i];
        value += TAX[t] || 1;
        if (TAX[t]) city = true;
        for (const n of ADJ[t]) if (!seen[n] && Q.owner[n] === s && !Q.foe[n]) (seen[n] = 1), list.push(n);
      }
      largest = Math.max(largest, list.length);
      if (city && value > income) (income = value), (cities = list);
    }
    return { income, cities, largest };
  };
  const realmHolder = (Q) => {
    if (!o.realm) return -1;
    const sizes = Array.from({ length: P }, (_, s) => kingdoms(Q, s).largest);
    const top = Math.max(...sizes);
    return sizes.filter((x) => x === top).length === 1 ? sizes.indexOf(top) : -1;
  };
  const crowns = (Q) => {
    const c = [...Q.cards];
    for (let t = 0; t < N; t++) if (CROWN[t] && Q.owner[t] >= 0) c[Q.owner[t]] += CROWN[t];
    const r = realmHolder(Q);
    if (r >= 0) c[r]++;
    return c;
  };
  const stock = (Q, s, i) => {
    let n = CAP[i];
    for (let t = 0; t < N; t++) {
      if (Q.owner[t] === s && Q.army[t]) n -= Q.army[t][i];
      if (Q.foe[t]?.s === s) n -= Q.foe[t].army[i];
    }
    return n;
  };
  const recruit = (Q, s, t, i, n) => {
    n = Math.max(0, Math.min(n, stock(Q, s, i)));
    if (!n) return 0;
    Q.army[t] = [...Q.army[t]];
    Q.army[t][i] += n;
    return n;
  };

  // How good a position looks to player s.
  const value = (Q, s) => {
    const w = mind[s];
    const c = [...Q.cards];
    let army = 0, threat = 0, reach = 0, land = 0;
    for (let t = 0; t < N; t++) {
      const own = Q.owner[t];
      if (own < 0) continue;
      const mine = might(Q.army[t]);
      const f = Q.foe[t];
      if (f) {
        const p = chance(might(f.army), mine, Q.castle[t]);
        c[own] += CROWN[t] * (1 - p);
        c[f.s] += CROWN[t] * p + (o.trophy && CROWN[t] && own < P ? p : 0);
        if (own === s) army += mine * (1 - p);
        if (f.s === s) army += might(f.army) * p;
        continue;
      }
      c[own] += CROWN[t];
      if (own !== s) continue;
      army += mine;
      land++;
      let worst = 0, siege = false;
      for (const n of ADJ[t]) {
        if (Q.owner[n] < 0) {
          if (CROWN[n] && size(Q.army[t]) > 1) reach += CROWN[n];
        } else if (Q.owner[n] !== s && !Q.foe[n]) {
          const m = might(Q.army[n]) - 1;
          if (m > worst) worst = m;
          if (Q.army[n][3]) siege = true;
          if (CROWN[n] && (!Q.castle[n] || Q.army[t][3])) reach += CROWN[n] * chance(mine - 1, might(Q.army[n]), Q.castle[n]);
        }
      }
      if (CROWN[t] && worst > 0 && (!Q.castle[t] || siege)) threat += CROWN[t] * chance(worst, mine, Q.castle[t]);
    }
    if (o.realm) {
      const r = realmHolder(Q);
      if (r >= 0) c[r]++;
    }
    let rival = 0;
    for (let r = 0; r < P; r++) if (r !== s && c[r] > rival) rival = c[r];
    const T = target();
    const coins = Q.coins[s], p = price();
    const bank = shy[s] || Q.buys[s] >= o.limit || !Q.supply ? 0 : Math.min(coins, 2 * p) / p;
    let v = w.crown * c[s] + w.income * kingdoms(Q, s).income + w.coin * Math.min(coins, 20) + w.idle * Math.max(0, coins - 20) +
      w.card * bank + w.army * army - w.threat * w.crown * threat * 0.5 + w.reach * reach + w.land * land - w.rival * rival;
    if (!o.coronation) {
      if (c[s] >= T) v += 60 * Math.min(1, c[s] - T + 1);
      if (rival > T - 1) v -= w.danger * 5 * Math.min(1, rival - T + 1);
      if (round >= o.cap) v += 40 * Math.tanh(c[s] - rival);
      if (o.lead && round % o.lead[0] === 0) v += 50 / (1 + Math.exp(-4 * (c[s] - rival - o.lead[1] + 0.5)));
    } else if (isCount()) v += w.crown * 3 * (c[s] - rival) * (round >= o.cap ? o.finale : 1);
    return v;
  };
  // Mercenaries act for whoever pays: judge the board through that player's eyes.
  const judge = (Q, s, boss) => value(Q, boss) + (s === boss ? 0 : 0.02 * army(Q, s));
  const army = (Q, s) => Q.army.reduce((n, a, t) => n + (Q.owner[t] === s ? might(a) : 0), 0);

  // Every order returns new states to choose from.
  const taxes = (Q, s) => {
    const { income, cities } = kingdoms(Q, s);
    if (!income) return [];
    const R = copy(Q);
    R.coins[s] += income;
    if (cities.includes(England)) recruit(R, s, England, 1, 2);
    if (cities.includes(France)) recruit(R, s, France, 2, 1), recruit(R, s, France, 0, 1);
    if (cities.includes(Leon)) recruit(R, s, Leon, 0, 4);
    return [R];
  };
  const spends = (Q, s, boss) => {
    const shops = [];
    for (let t = 0; t < N; t++) {
      if (Q.owner[t] === s && !Q.foe[t] && (TAX[t] || Q.castle[t])) {
        let heat = 0;
        for (const n of ADJ[t]) if (Q.owner[n] !== s) heat += Q.owner[n] < 0 ? 0.3 : might(Q.army[n]) * 0.2 + CROWN[n];
        shops.push([heat, t]);
      }
    }
    if (!shops.length) return [];
    shops.sort((a, b) => b[0] - a[0]);
    const out = [];
    const troops = (R, t) => {
      while (R.coins[s] >= 1) {
        if (R.coins[s] >= 6 && stock(R, s, 2) > 0 && stock(R, s, 0) > 3) {
          R.coins[s] -= 6;
          recruit(R, s, t, 2, 1);
          recruit(R, s, t, 0, 3);
        } else if (stock(R, s, 0) > 0) (R.coins[s] -= 1), recruit(R, s, t, 0, 1);
        else if (R.coins[s] >= 2 && stock(R, s, 1) > 0) (R.coins[s] -= 2), recruit(R, s, t, 1, 1);
        else break;
      }
      return R;
    };
    const cost = price();
    const start = [Q];
    if (s < P && !shy[s] && mayBuy(Q, s) && Q.coins[s] >= cost) {
      const R = copy(Q);
      R.coins[s] -= cost;
      R.cards[s]++;
      R.buys[s]++;
      R.supply--;
      out.push(R);
      start.push(R);
    }
    for (const B of start) {
      for (const [, t] of shops.slice(0, 3)) {
        out.push(troops(copy(B), t));
        if (B.coins[s] >= COST[3] && stock(B, s, 3) > 0) {
          const R = copy(B);
          R.coins[s] -= COST[3];
          recruit(R, s, t, 3, 1);
          if (R.owner[Turkey] === s && !R.foe[Turkey]) recruit(R, s, Turkey, 0, 4);
          out.push(R, troops(copy(R), t));
        }
        const wall = R0(B, s);
        if (!B.castle[t] && B.coins[s] >= wall && B.castle.filter(Boolean).length < 8) {
          const R = copy(B);
          R.coins[s] -= wall;
          R.castle[t] = true;
          out.push(R, troops(copy(R), t));
        }
      }
    }
    return out;
  };
  const R0 = (Q, s) => (Q.owner[Saxony] === s ? 9 : 12);
  const step = (Q, s, from, to, n) => {
    const f = Q.foe[from];
    const spare = size(Q.army[from]) - (f ? size(f.army) : 1);
    if (n > spare || n < 1) return null;
    const enemy = Q.owner[to] >= 0;
    if (enemy && Q.castle[to] && !Q.army[from][3]) return null;
    const R = copy(Q);
    const [go, stay] = split(Q.army[from], n, enemy);
    R.army[from] = stay;
    if (enemy) R.foe[to] = { s, army: go };
    else {
      R.owner[to] = s;
      R.army[to] = go;
      R.coins[s] += TAX[to];
    }
    return R;
  };
  const expands = (Q, s, boss, twice) => {
    const out = [];
    for (let from = 0; from < N; from++) {
      if (Q.owner[from] !== s) continue;
      const spare = size(Q.army[from]) - (Q.foe[from] ? size(Q.foe[from].army) : 1);
      if (spare < 1) continue;
      const each = [];
      for (const to of ADJ[from]) {
        if (Q.owner[to] === s || Q.foe[to] || (s !== boss && Q.owner[to] === boss)) continue;
        const sizes = Q.owner[to] >= 0 ? [spare, Math.ceil(spare * 0.7)] : [1, Math.ceil(spare / 2), spare];
        for (const n of new Set(sizes)) {
          const R = step(Q, s, from, to, n);
          if (R) each.push([R, to]);
        }
      }
      for (const [R] of each) out.push(R);
      if (!twice || spare < 2) continue;
      for (const [R, to] of each) {
        const left = size(R.army[from]) - (R.foe[from] ? size(R.foe[from].army) : 1);
        if (left < 1) continue;
        for (const next of ADJ[from]) {
          if (next <= to || R.owner[next] === s || R.foe[next] || (s !== boss && R.owner[next] === boss)) continue;
          for (const n of R.owner[next] < 0 ? new Set([1, left]) : [left]) {
            const X = step(R, s, from, next, n);
            if (X) out.push(X);
          }
        }
      }
    }
    return out;
  };
  const moves = (Q, s) => {
    const out = [];
    for (let from = 0; from < N; from++) {
      if (Q.owner[from] !== s || Q.foe[from]) continue;
      const spare = size(Q.army[from]) - 1;
      if (spare < 1) continue;
      const goals = new Set();
      for (const a of ADJ[from]) {
        const ours = Q.owner[a] === s, fight = Q.foe[a]?.s === s;
        if (ours || fight) goals.add(a);
        if (ours && !Q.foe[a]) for (const b of ADJ[a]) if (b !== from && (Q.owner[b] === s || Q.foe[b]?.s === s)) goals.add(b);
      }
      for (const to of goals) {
        for (const n of new Set([spare, Math.ceil(spare / 2)])) {
          const R = copy(Q);
          const [go, stay] = split(Q.army[from], n);
          R.army[from] = stay;
          if (Q.owner[to] === s) R.army[to] = join(Q.army[to], go);
          else R.foe[to] = { s, army: join(Q.foe[to].army, go) };
          out.push(R);
        }
      }
    }
    return out;
  };
  const best = (list, s, boss) => {
    let top = null;
    for (const R of list) {
      const v = judge(R, s, boss);
      if (!top || v > top.v) top = { v, R };
    }
    return top;
  };
  const bonus = (Q, s, boss, card, real) => {
    if (card === "fortify") {
      const list = [];
      for (let t = 0; t < N; t++) {
        if (Q.owner[t] !== s || !(TAX[t] || Q.castle[t])) continue;
        const R = copy(Q);
        recruit(R, s, t, 0, Q.castle[t] ? 4 : 3);
        list.push(R);
      }
      return best(list, s, boss)?.R ?? Q;
    }
    if (card === "siege") {
      const list = [];
      for (let t = 0; t < N; t++) {
        if (Q.owner[t] !== s || Q.foe[t] || !Q.army[t][3]) continue;
        for (const n of ADJ[t]) {
          if (Q.owner[n] < 0 || Q.owner[n] === s || Q.foe[n]) continue;
          let hits = Math.round((Q.army[t][3] * 4) / 3);
          if (real) {
            hits = 0;
            for (let i = 0; i < 2 * Q.army[t][3]; i++) hits += die() >= 3;
          }
          const R = copy(Q);
          R.army[n] = lose(Q.army[n], hits);
          if (!size(R.army[n])) (R.owner[n] = -1), (R.army[n] = null);
          list.push(R);
        }
      }
      // Taking the best real roll would be cheating, so choose on the average.
      return real ? (list.length ? list[Math.floor(rnd() * list.length)] : Q) : best(list, s, boss)?.R ?? Q;
    }
    return Q;
  };
  const act = (Q, s, boss, card, real) => {
    const B = bonus(Q, s, boss, card, real);
    const list = card === "econ" || card === "king" ? [...taxes(B, s), ...spends(B, s, boss)] : [...expands(B, s, boss, card === "split"), ...moves(B, s)];
    list.push(B);
    return best(list, s, boss);
  };
  const plan = (s, hand) => {
    const kinds = [...new Set(hand)];
    planned = true;
    let top = null;
    for (const a of kinds) {
      const rest = [...hand];
      rest.splice(rest.indexOf(a), 1);
      const one = act(S, s, s, a, false);
      for (const b of new Set(rest)) {
        const v = act(one.R, s, s, b, false).v + (rnd() + rnd() - 1) * 60 * (o.noise[s] ?? o.noise);
        if (!top || v > top.v) top = { v, cards: [a, b] };
      }
    }
    planned = false;
    return top.cards;
  };

  const fight = (t) => {
    let a = S.foe[t].army, d = S.army[t];
    const s = S.foe[t].s, was = S.owner[t];
    count.battles++;
    if (!o.luck) {
      const p = chance(might(a), might(d), S.castle[t]);
      count.throws += Math.ceil(0.8 * Math.min(size(a), size(d)));
      const [w, l] = p > 0.5 ? [a, d] : [d, a];
      const left = lose(w, Math.min(size(w) - 1, Math.round(((size(w) * might(l)) / might(w)) * 0.8)));
      p > 0.5 ? ((a = left), (d = [0, 0, 0, 0])) : ((d = left), (a = [0, 0, 0, 0]));
    }
    while (size(a) && size(d)) {
      let reroll = S.castle[t];
      for (const [i, dice, need] of [[3, 2, 3], [1, 1, 5], [2, 1, 3]]) {
        if (!a[i] && !d[i]) continue;
        count.throws++;
        const roll = (n) => {
          let h = 0;
          for (let k = 0; k < n; k++) h += die() >= need;
          return h;
        };
        const hits = roll(a[i] * dice);
        let back = roll(d[i] * dice);
        if (reroll && d[i] && back < (d[i] * dice * (7 - need)) / 6) (back = roll(d[i] * dice)), (reroll = false);
        a = lose(a, back);
        d = lose(d, hits);
        if (!size(a) || !size(d)) break;
      }
      if (!size(a) || !size(d)) break;
      count.throws++;
      const dice = (n) => Array.from({ length: n }, die).sort((x, y) => y - x);
      const A = dice(Math.min(3, size(a)));
      let D = dice(Math.min(2, size(d)));
      if (reroll && D[0] < A[0]) D = dice(D.length);
      let hits = 0, back = 0;
      for (let i = 0; i < Math.min(A.length, D.length); i++) A[i] > D[i] ? hits++ : back++;
      a = lose(a, back);
      d = lose(d, hits);
    }
    S.foe[t] = null;
    if (size(a)) {
      if (S.owner[Sweden] === s) S.coins[s] += 4;
      S.owner[t] = s;
      S.army[t] = a;
      if (CROWN[t]) {
        count.taken++;
        if (o.trophy && was < P && s < P && !won.has(s)) won.add(s), S.cards[s]++;
      }
    } else if (size(d)) S.army[t] = d;
    else (S.owner[t] = -1), (S.army[t] = null);
  };
  const won = new Set();

  const hands = Array.from({ length: 4 }, () => []);
  const out = Array(4).fill(false), grace = Array(4).fill(false);
  const boss = [0, 1, 2, 3];
  const seats = P === 2 ? [0, 2, 1, 3] : [0, 1, 2, 3];
  const history = [], log = [];
  const rank = () => {
    const c = crowns(S);
    const land = (s) => S.owner.filter((x) => x === s).length;
    return [...Array(P).keys()].filter((s) => !out[s]).sort((x, y) =>
      (o.coronation ? glory[y] - glory[x] : 0) || c[y] - c[x] || land(y) - land(x) || S.coins[y] + 10 * (y === first) - S.coins[x] - 10 * (x === first));
  };
  for (; ; round++) {
    const k = seats.indexOf(first);
    const order = [...seats.slice(k), ...seats.slice(0, k)];
    const cards = [];
    for (let s = 0; s < 4; s++) {
      if (out[s] || (s >= P && o.mercenaries === "still")) continue;
      if (!hands[s].length) {
        hands[s] = s < P ? [...HAND] : shuffle(HAND);
        if (o.harvest && s < P && round > 1) S = taxes(S, s)[0] ?? S;
      }
      if (s < P) cards[s] = plan(s, hands[s]);
      else {
        cards[s] = hands[s].slice(0, 2);
        if (o.mercenaries === "bid" || round % 4 === 1) {
          const bids = [...Array(P).keys()].filter((x) => !out[x]).map((x) => ({ x, bid: Math.min(S.coins[x], Math.floor(rnd() * 5)), tie: rnd() }));
          const w = bids.sort((x, y) => y.bid - x.bid || y.tie - x.tie)[0];
          S.coins[w.x] -= w.bid;
          S.coins[s] += w.bid;
          boss[s] = w.x;
          count.bids++;
        }
      }
      for (const c of cards[s]) hands[s].splice(hands[s].indexOf(c), 1);
    }
    spentRound.fill(false);
    for (const turn of [0, 1]) {
      for (const s of order) {
        if (!cards[s] || !S.owner.includes(s)) continue;
        count.orders++;
        if (cards[s][turn] === "king") first = s < P ? s : first;
        const had = S.buys[s];
        S = act(S, s, boss[s], cards[s][turn], true).R;
        if (S.buys[s] > had) (spentRound[s] = true), (bought[s] = cycle());
      }
    }
    won.clear();
    for (let t = 0; t < N; t++) if (S.foe[t]) fight(t);

    for (let s = 0; s < P; s++) {
      if (out[s] || S.owner.some((x, t) => x === s && TAX[t])) (grace[s] = false);
      else if (S.cards[s] && !grace[s]) grace[s] = true;
      else {
        out[s] = true;
        for (let t = 0; t < N; t++) if (S.owner[t] === s) (S.owner[t] = -1), (S.army[t] = null);
        if (first === s) first = [...Array(P).keys()].find((x) => !out[x]) ?? 0;
      }
    }
    // Nothing may leak.
    assert.equal(S.buys.reduce((x, y) => x + y), 8 - S.supply);
    assert.ok(S.buys.every((b) => b <= round));
    for (let t = 0; t < N; t++) assert.equal(S.owner[t] >= 0, !!S.army[t] && size(S.army[t]) > 0);
    for (let s = 0; s < 4; s++) {
      assert.ok(S.coins[s] >= 0);
      for (let i = 0; i < 4; i++) assert.ok(stock(S, s, i) >= 0);
    }
    const c = crowns(S);
    if (isCount()) for (let s = 0; s < P; s++) glory[s] += c[s] * (round >= o.cap ? o.finale : 1);
    const r = rank();
    history.push(r[0]);
    log.push({ sorted: c.slice(0, P).sort((x, y) => y - x), merc: c.slice(P).reduce((x, y) => x + y, 0), taken: count.taken, coins: S.coins.slice(0, P), sold: 8 - S.supply,
      free: S.owner.filter((x, t) => x < 0 && TAX[t]).length, orders: count.orders, bids: count.bids, battles: count.battles, throws: count.throws, siege: S.army.reduce((n, a) => n + (a ? a[3] : 0), 0) });
    const main = (s) => (o.coronation ? glory[s] : c[s]);
    const gap = r.length > 1 ? main(r[0]) - main(r[1]) : 99;
    const reached = !o.coronation && (c[r[0]] >= target() || (o.lead && round % o.lead[0] === 0 && gap >= o.lead[1]));
    if (reached || r.length < 2 || round >= o.cap) return { round, reached: !!reached || r.length < 2, winner: r[0], gap, history, log, out: out.filter(Boolean).length, sold: 8 - S.supply, ...count };
  }
}

const at = (list, q) => [...list].sort((a, b) => a - b)[Math.min(list.length - 1, Math.floor(q * list.length))];
const mean = (list, f) => list.reduce((n, g) => n + f(g), 0) / list.length;
export const CORONATION = { coronation: 4, cap: 8, finale: 2 };
const COMPARE = (players) => [
  ["official rules", {}],
  ["official, stop after 8", { cap: 8 }],
  ["official, no dice luck", { luck: false }],
  ["one lower, still mercenaries, stop at 10", { target: { 4: 6, 3: 7, 2: 9 }[players], mercenaries: "still", cap: 10 }],
  ["one crown card per four rounds", { ration: true }],
  ["cards return with a free Tax", { harvest: true }],
  ["two coronations", { coronation: 4, cap: 8 }],
  ["two coronations, second doubled", CORONATION],
  ["same, mercenaries bid once per four", { ...CORONATION, mercenaries: "cycle" }],
  ["same, mercenaries stand still", { ...CORONATION, mercenaries: "still" }],
].filter(([name]) => players < 4 || !name.startsWith("same"));

for (const [a, list] of Object.entries(MAP)) for (const b of list) assert.ok(MAP[b].has(a));
assert.equal(CROWN.reduce((a, b) => a + b), 16);
assert.deepEqual(play({}, 5), play({}, 5)); // the same seed gives the same game

const report = (players, games) => {
  const pct = (x) => `${Math.round(100 * x)}%`;
  console.log(`\n${players} players, ${games} games a cell. Left: everyone buys crown cards. Right: nobody does.`);
  console.log("rounds 10/50/90 | won before the last round | tied | cities taken in battle | leader after round 4 wins || better player's share of wins (even is 1)");
  for (const [name, opt] of COMPARE(players)) {
    const cells = [0, players].map((novices) => {
      const g = Array.from({ length: games }, (_, i) => play({ cap: 25, players, novices, ...opt }, i + 1));
      const r = g.map((x) => x.round), four = g.filter((x) => x.history.length > 4);
      return [`${at(r, 0.1)}/${at(r, 0.5)}/${at(r, 0.9)}`, pct(mean(g, (x) => x.reached)), pct(mean(g, (x) => x.gap === 0)), mean(g, (x) => x.taken).toFixed(1), four.length > 9 ? pct(mean(four, (x) => x.history[3] === x.winner)) : "-"].join(" ");
    });
    const skill = Array.from({ length: games }, (_, i) => play({ cap: 25, players, ...opt, noise: [0.1, 1.5, 1.5, 1.5] }, i + 1));
    console.log(name.padEnd(42), cells.join(" | "), "||", (mean(skill, (x) => x.winner === 0) * players).toFixed(2));
  }
};

if (process.argv[1] === fileURLToPath(import.meta.url)) {
  const [games = 100, players] = process.argv.slice(2).map(Number);
  if (players) report(players, games);
  else for (const n of [4, 3, 2]) spawn(process.execPath, [process.argv[1], games, n], { stdio: "inherit" });
}
