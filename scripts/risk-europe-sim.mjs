// node scripts/risk-europe-sim.mjs [games] [players] simulates whole games of Risk:
// Europe to compare house rules. Without a player count it runs 2, 3, and 4 at once. Bots follow simple heuristics, so read the differences
// between rows, not the absolute round counts.
//
// Map, tax values, and rules were read from the rulebook page images. Kiev's tax
// value is partly hidden there and assumed to be 2. The mix of the eight order
// cards comes from a search summary of a BGG review. Left out: the Berlin and Kiev
// bonuses, elimination, and buying castles.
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
const TAX = { ...GOLD, ...BLACK };
const PLACES = Object.keys(MAP);
const crownsAt = (t) => (t === "Rome" ? 2 : t in TAX ? 1 : 0);

const HAND = ["siege", "fortify", "fortify", "split", "split", "econ", "econ", "king"];
const COST = [1, 2, 3, 10];
const CAP = [35, 12, 12, 4];

export const DEFAULTS = {
  players: 3,
  target: null, // official: 7, 8, 10 for 4, 3, 2 players
  cap: 40, // rounds
  cards: true, // crown cards for sale
  cardLimit: 8,
  dice: "real", // "average" resolves every battle for the side more likely to win
  mercenaries: "bid", // or "still": they defend but take no turns and no one bids
  sink: null, // [round, target] lowers the target from that round on
  econExtra: 0, // extra Tax or Spend cards in place of a Split Expand
  bash: 1, // how much players favour hitting the leader
  cardLove: null, // fix every player's taste for crown cards, or draw it per player
};

const rngFrom = (seed) => () => {
  seed = (seed + 0x6d2b79f5) | 0;
  let t = Math.imul(seed ^ (seed >>> 15), 1 | seed);
  t = (t + Math.imul(t ^ (t >>> 7), 61 | t)) ^ t;
  return ((t ^ (t >>> 14)) >>> 0) / 4294967296;
};
const size = (a) => a[0] + a[1] + a[2] + a[3];
const strength = (a) => a[0] + 1.6 * a[1] + 2.3 * a[2] + 2.5 * a[3];
// Logistic fit to the exact odds in odds.mjs. Only used for decisions.
export const chance = (a, d, castle = false) => {
  const x = strength(a), y = strength(d) * (castle ? 1.25 : 1);
  if (!x) return 0;
  if (!y) return 1;
  return 1 / (1 + Math.exp(-1.36 * Math.sqrt((x + y) / 2) * Math.log(x / y)));
};
const lose = (a, hits) => {
  for (let i = 0; i < 4 && hits > 0; i++) {
    const n = Math.min(a[i], hits);
    a[i] -= n;
    hits -= n;
  }
};
const take = (army, n) => {
  // Move n units, specialists first, and always leave the cheapest behind.
  const out = [0, 0, 0, 0];
  assert.ok(size(army) >= n);
  for (const i of [3, 2, 1, 0]) {
    const k = Math.min(army[i], n);
    out[i] = k;
    army[i] -= k;
    n -= k;
  }
  return out;
};
const join = (a, b) => b.forEach((n, i) => (a[i] += n));

export function play(options, seed) {
  const o = { ...DEFAULTS, ...options };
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
  const base = o.target ?? { 4: 7, 3: 8, 2: 10 }[o.players];
  const mercs = 4 - o.players;
  const hand = [...HAND];
  for (let i = 0; i < o.econExtra; i++) hand[hand.indexOf("split")] = "econ";
  const land = Object.fromEntries(PLACES.map((t) => [t, { owner: null, army: [0, 0, 0, 0], castle: false, foe: null }]));
  const sides = Array.from({ length: 4 }, (_, id) => ({
    id, merc: id >= o.players, coins: 5, cards: 0, hand: [...hand],
    love: o.cardLove ?? 0.4 + rnd() * 1.2, bold: 0.7 + rnd() * 0.7,
  }));
  let supply = o.cards ? o.cardLimit : 0;
  const count = { throws: 0, battles: 0, orders: 0, bids: 0 };

  const owned = (s) => PLACES.filter((t) => land[t].owner === s.id);
  const crowns = (s) => s.cards + owned(s).reduce((n, t) => n + crownsAt(t), 0);
  const target = (round) => (o.sink && round >= o.sink[0] ? o.sink[1] : base);

  // Setup
  const place = (s, t, men, castle) => {
    const L = land[t];
    L.owner = s.id;
    L.castle = castle;
    s.coins += TAX[t];
    const near = [...MAP[t]].filter((n) => !(n in TAX) && land[n].owner === null);
    const out = !s.merc && near.length ? Math.floor(men / 2) : 0;
    L.army[0] = men - out;
    if (out) {
      const n = pick(near);
      land[n].owner = s.id;
      land[n].army[0] = out;
    }
  };
  let free = shuffle(Object.keys(GOLD));
  for (const s of sides.filter((x) => x.merc)) {
    for (let i = 0; i < (o.players === 3 ? 2 : 1); i++) place(s, free.pop(), 10, i === 0);
  }
  const each = { 4: 1, 3: 2, 2: 3 }[o.players];
  let first = Math.floor(rnd() * o.players);
  for (let i = 0; i < each; i++) {
    for (let k = 0; k < o.players; k++) {
      const s = sides[(first + k) % o.players];
      const near = (t) => owned(s).some((m) => MAP[m].has(t) || [...MAP[m]].some((n) => MAP[n].has(t)));
      const best = [...free].sort((a, b) => TAX[b] + 2 * crownsAt(b) + 2 * near(b) - (TAX[a] + 2 * crownsAt(a) + 2 * near(a)));
      const t = rnd() < 0.6 ? best[0] : pick(free);
      free = free.filter((x) => x !== t);
      place(s, t, o.players === 4 ? 10 : 5, i < (o.players === 2 ? 2 : 1));
    }
  }

  // Values
  const threat = (s, t) =>
    Math.max(0, ...[...MAP[t]].map((n) => (land[n].owner !== null && land[n].owner !== s.id && !land[n].foe ? strength(land[n].army) : 0)));
  const keep = (s, t) => (t in TAX ? Math.max(1, Math.ceil(0.5 * threat(s, t) * (land[t].castle ? 0.4 : 1))) : 1);
  const worth = (s, t, boss, round) => {
    const L = land[t];
    let v = t in TAX ? 9 * crownsAt(t) + TAX[t] : 1.6;
    if (L.owner !== null) {
      const them = crowns(sides[L.owner]);
      const top = Math.max(...sides.filter((x) => !x.merc && x.id !== boss.id).map(crowns));
      if (!sides[L.owner].merc && them === top) v *= 1 + 0.25 * o.bash;
      if (!sides[L.owner].merc && them >= target(round) - 2) v *= 1 + 0.6 * o.bash;
      if (t in TAX && s === boss && crowns(s) + crownsAt(t) >= target(round)) v *= 2;
    } else if (s === boss && crowns(s) + crownsAt(t) >= target(round)) v *= 2;
    return v;
  };

  const region = (s) => {
    // Best single connected region to tax.
    const seen = new Set();
    let best = { value: 0, cities: [] };
    for (const c of owned(s).filter((t) => t in TAX && !land[t].foe)) {
      if (seen.has(c)) continue;
      const stack = [c], cities = [];
      let value = 0;
      seen.add(c);
      while (stack.length) {
        const t = stack.pop();
        value += TAX[t] ?? 1;
        if (t in TAX) cities.push(t);
        for (const n of MAP[t]) {
          if (!seen.has(n) && land[n].owner === s.id && !land[n].foe) {
            seen.add(n);
            stack.push(n);
          }
        }
      }
      if (value > best.value) best = { value, cities };
    }
    return best;
  };
  const stock = (s, i) => {
    let n = 0;
    for (const t of PLACES) {
      if (land[t].owner === s.id) n += land[t].army[i];
      if (land[t].foe?.id === s.id) n += land[t].foe.army[i];
    }
    return CAP[i] - n;
  };
  const recruit = (s, t, i, n) => (land[t].army[i] += Math.max(0, Math.min(n, stock(s, i))));

  const attacks = (s, boss, round, split) => {
    const list = [];
    for (const from of owned(s)) {
      const L = land[from];
      let can = size(L.army) - keep(s, from);
      if (L.foe) can = Math.min(can, size(L.army) - size(L.foe.army));
      if (can < 1) continue;
      for (const to of MAP[from]) {
        const T = land[to];
        if (T.owner === s.id || T.foe) continue;
        if (T.owner !== null && s.merc && T.owner === boss.id) continue;
        if (T.castle && T.owner !== null && !L.army[3]) continue;
        const v = worth(s, to, boss, round);
        if (T.owner === null) {
          const n = to in TAX ? Math.ceil(can * 0.7) : Math.ceil(can * 0.4);
          list.push({ from, to, n, score: v });
        } else {
          const copy = [...L.army];
          const p = chance(take(copy, can), T.army, T.castle);
          list.push({ from, to, n: can, score: (p * v - (1 - p) * can * 0.6) * boss.bold });
        }
      }
    }
    list.sort((a, b) => b.score - a.score);
    if (!list.length) return { score: 0, go: [] };
    if (!split) return { score: list[0].score, go: [list[0]] };
    const second = list.find((x) => x.from === list[0].from && x.to !== list[0].to && land[x.to].owner === null);
    if (!second) return { score: list[0].score, go: [list[0]] };
    return { score: list[0].score + second.score * 0.8, go: [list[0], { ...second, n: 1 }] };
  };
  const expand = (s, go) => {
    for (const { from, to, n } of [...go].reverse()) {
      const L = land[from], T = land[to];
      const spare = size(L.army) - (L.foe ? size(L.foe.army) : 1);
      const k = Math.min(n, spare);
      if (k < 1) continue;
      if (T.owner !== null && T.castle && !L.army[3]) continue;
      const army = take(L.army, k);
      if (T.owner === null) {
        T.owner = s.id;
        T.army = army;
        s.coins += TAX[to] ?? 0;
      } else T.foe = { id: s.id, army };
    }
  };
  const manoeuvre = (s, boss, round) => {
    let best = { score: 0 };
    for (const from of owned(s)) {
      if (land[from].foe) continue;
      const can = size(land[from].army) - keep(s, from);
      if (can < 1) continue;
      const step = [...MAP[from]];
      const mine = step.filter((n) => land[n].owner === s.id && !land[n].foe);
      for (const to of new Set([...step, ...mine.flatMap((m) => [...MAP[m]])])) {
        if (to === from) continue;
        const T = land[to];
        let score = 0;
        if (T.foe && (T.owner === s.id || T.foe.id === s.id)) {
          const mineNow = T.owner === s.id ? T.army : T.foe.army, them = T.owner === s.id ? T.foe.army : T.army;
          const more = [...mineNow];
          join(more, take([...land[from].army], can));
          score = (chance(more, them) - chance(mineNow, them)) * worth(s, to, boss, round);
        } else if (T.owner === s.id) {
          const gap = threat(s, to) - strength(T.army);
          score = (gap > 0 ? 1.5 : 0) + (threat(s, from) === 0 ? 1 : 0) + (to in TAX && gap > 0 ? 2 : 0);
        }
        if (score > best.score) best = { score, from, to, n: can };
      }
    }
    return best;
  };
  const move = (s, m) => {
    if (!m.from) return;
    const army = take(land[m.from].army, Math.min(m.n, size(land[m.from].army) - 1));
    const T = land[m.to];
    join(T.owner === s.id ? T.army : T.foe.army, army);
  };

  const shops = (s) => owned(s).filter((t) => (t in TAX || land[t].castle) && !land[t].foe);
  const spendScore = (s, coins, round) => {
    if (!shops(s).length || coins < 3) return 0;
    let v = Math.min(coins, 14) * 0.6;
    if (!s.merc && supply && coins >= 10) {
      v = Math.max(v, 9 * s.love);
      if (crowns(s) + 1 >= target(round)) v += 20;
    }
    return v;
  };
  const spend = (s, round) => {
    const where = shops(s).sort((a, b) => threat(s, b) - threat(s, a))[0];
    if (!where) return;
    if (!s.merc && supply && s.coins >= 10 && (crowns(s) + 1 >= target(round) || rnd() < s.love * 0.6)) {
      s.coins -= 10;
      s.cards++;
      supply--;
    }
    const wall = [...MAP[where]].some((n) => land[n].castle && land[n].owner !== null && land[n].owner !== s.id);
    if (wall && s.coins >= 14 && !land[where].army[3] && stock(s, 3) > 0) {
      s.coins -= COST[3];
      recruit(s, where, 3, 1);
      if (land.Turkey.owner === s.id) recruit(s, where, 0, 4);
    }
    // Save for a crown card when close to one, else buy footmen and cavalry 3 to 1.
    if (!s.merc && supply && s.love > 1 && s.coins >= 7 && s.coins < 10) return;
    while (s.coins >= 1) {
      if (s.coins >= 6 && stock(s, 2) > 0 && stock(s, 0) >= 3) {
        s.coins -= 6;
        recruit(s, where, 2, 1);
        recruit(s, where, 0, 3);
      } else if (stock(s, 0) > 0) {
        s.coins--;
        recruit(s, where, 0, 1);
      } else break;
    }
  };
  const tax = (s) => {
    const r = region(s);
    s.coins += r.value;
    if (r.cities.includes("England")) recruit(s, "England", 1, 2);
    if (r.cities.includes("France")) recruit(s, "France", 2, 1), recruit(s, "France", 0, 1);
    if (r.cities.includes("Leon")) recruit(s, "Leon", 0, 4);
  };

  const options2 = (s, boss, card, coins, round) => {
    if (card === "econ" || card === "king") {
      return [["tax", region(s).value * 0.8], ["spend", spendScore(s, coins, round)]];
    }
    return [["expand", attacks(s, boss, round, card === "split").score], ["manoeuvre", manoeuvre(s, boss, round).score]];
  };
  const best = (list) => list.reduce((a, b) => (b[1] > a[1] ? b : a));
  const plan = (s, round) => {
    const kinds = [...new Set(s.hand)];
    let top = null;
    const memo = {};
    const see = (c, coins) => (memo[`${c}${coins}`] ??= best(options2(s, s, c, coins, round)));
    for (const a of kinds) {
      const rest = [...s.hand];
      rest.splice(rest.indexOf(a), 1);
      for (const b of new Set(rest)) {
        const x = see(a, s.coins);
        const y = see(b, s.coins + (x[0] === "tax" ? region(s).value : 0));
        const score = (x[1] + 0.8 * y[1] + 1) * (0.7 + 0.6 * rnd());
        if (!top || score > top.score) top = { score, cards: [a, b] };
      }
    }
    for (const c of top.cards) s.hand.splice(s.hand.indexOf(c), 1);
    return top.cards;
  };
  const act = (s, boss, card, round) => {
    count.orders++;
    if (card === "king" && !s.merc) first = s.id;
    if (card === "fortify") {
      const list = owned(s).filter((t) => t in TAX || land[t].castle);
      const need = (t) => (land[t].foe ? 20 : 0) + threat(s, t) - strength(land[t].army);
      const t = list.sort((a, b) => need(b) - need(a))[0];
      if (t) recruit(s, t, 0, land[t].castle ? 4 : 3);
    }
    if (card === "siege") {
      for (const from of owned(s).filter((t) => land[t].army[3] && !land[t].foe)) {
        const to = [...MAP[from]].filter((n) => land[n].owner !== null && land[n].owner !== s.id && land[n].owner !== boss.id && !land[n].foe)
          .sort((a, b) => worth(s, b, boss, round) - worth(s, a, boss, round))[0];
        if (!to) continue;
        let hits = 0;
        for (let i = 0; i < 2 * land[from].army[3]; i++) hits += die() >= 3;
        lose(land[to].army, hits);
        if (!size(land[to].army)) land[to].owner = null;
        break;
      }
    }
    const [kind] = best(options2(s, boss, card, s.coins, round));
    if (kind === "tax") tax(s);
    else if (kind === "spend") spend(s, round);
    else if (kind === "expand") expand(s, attacks(s, boss, round, card === "split").go);
    else move(s, manoeuvre(s, boss, round));
  };
  const fight = (t) => {
    const L = land[t], a = L.foe.army, d = L.army;
    count.battles++;
    if (o.dice === "average") {
      // The favourite wins and loses units in proportion to how even it was.
      const p = chance(a, d, L.castle);
      const [w, l] = p > 0.5 ? [a, d] : [d, a];
      count.throws += Math.ceil(0.8 * Math.min(size(a), size(d)));
      lose(w, Math.min(size(w) - 1, Math.round((size(w) * strength(l)) / strength(w) * 0.8)));
      l.fill(0);
    }
    while (size(a) && size(d)) {
      let reroll = L.castle;
      for (const [i, dice, need] of [[3, 2, 3], [1, 1, 5], [2, 1, 3]]) {
        if (!a[i] && !d[i]) continue;
        count.throws++;
        const roll = (n) => Array.from({ length: n }, die).filter((x) => x >= need).length;
        const hits = roll(a[i] * dice);
        let back = roll(d[i] * dice);
        if (reroll && d[i] && back < d[i] * dice * 0.4) (back = roll(d[i] * dice)), (reroll = false);
        lose(a, back);
        lose(d, hits);
      }
      if (!size(a) || !size(d)) break;
      count.throws++;
      const A = Array.from({ length: Math.min(3, size(a)) }, die).sort((x, y) => y - x);
      let D = Array.from({ length: Math.min(2, size(d)) }, die).sort((x, y) => y - x);
      if (reroll && D[0] < A[0]) D = D.map(die).sort((x, y) => y - x);
      let hits = 0, back = 0;
      for (let i = 0; i < Math.min(A.length, D.length); i++) A[i] > D[i] ? hits++ : back++;
      lose(a, back);
      lose(d, hits);
    }
    if (size(a)) {
      if (land.Sweden.owner === L.foe.id) sides[L.foe.id].coins += 4;
      L.owner = L.foe.id;
      L.army = a;
    } else if (!size(d)) L.owner = null;
    L.foe = null;
  };
  const standing = () =>
    sides.filter((s) => !s.merc).map((s) => ({ s, c: crowns(s) }))
      .sort((x, y) => y.c - x.c || owned(y.s).length - owned(x.s).length ||
        y.s.coins + 10 * (y.s.id === first) - x.s.coins - 10 * (x.s.id === first));

  const history = [];
  const seats = o.players === 2 ? [0, 2, 1, 3] : [0, 1, 2, 3];
  for (let round = 1; ; round++) {
    const order = seats.slice(seats.indexOf(first)).concat(seats.slice(0, seats.indexOf(first)));
    const plans = {};
    const boss = {};
    for (const s of sides) {
      if (s.merc && o.mercenaries === "still") continue;
      if (!s.hand.length) s.hand = [...hand];
      if (!s.merc) {
        plans[s.id] = plan(s, round);
        boss[s.id] = s;
      } else {
        const shuffled = shuffle(s.hand);
        plans[s.id] = shuffled.slice(0, 2);
        s.hand = shuffled.slice(2);
        const bids = sides.slice(0, o.players).map((p) => ({ p, bid: Math.min(p.coins, Math.floor(rnd() * 5)), tie: rnd() }));
        const win = bids.sort((x, y) => y.bid - x.bid || y.tie - x.tie)[0];
        win.p.coins -= win.bid;
        s.coins += win.bid;
        boss[s.id] = win.p;
        count.bids++;
      }
    }
    for (const turn of [0, 1]) for (const id of order) if (plans[id] && owned(sides[id]).length) act(sides[id], boss[id], plans[id][turn], round);
    for (const t of PLACES) if (land[t].foe) fight(t);

    // Nothing may leak: every crown is on the map or bought, and armies are whole.
    for (const t of PLACES) assert.equal(land[t].owner !== null, size(land[t].army) > 0, `${t} round ${round}`);
    for (const s of sides) assert.ok(s.coins >= 0);
    const now = standing();
    history.push(now[0].s.id);
    const won = now[0].c >= target(round);
    if (won || round >= o.cap) {
      return { round, won, winner: now[0].s.id, crowns: now.map((x) => x.c), lead: now[0].c - now[1].c, history, sold: (o.cards ? o.cardLimit : 0) - supply, seat: now[0].s.id, ...count };
    }
  }
}

// Table time in minutes. These are guesses, not measurements.
export const PACE = { plan: 1.5, order: 0.75, bid: 0.75, battle: 0.5, throw: 0.25 };
export const minutes = (g, k = 1) =>
  25 + k * (g.round * PACE.plan + g.orders * PACE.order + g.bids * PACE.bid + g.battles * PACE.battle + g.throws * PACE.throw);

const at = (list, q) => [...list].sort((a, b) => a - b)[Math.min(list.length - 1, Math.floor(q * list.length))];
export function trial(options, games, seed = 1) {
  const all = Array.from({ length: games }, (_, i) => play(options, seed + i * 7919));
  const col = (f) => all.map(f);
  const share = (f) => all.filter(f).length / games;
  return {
    all,
    rounds: [0.1, 0.5, 0.9].map((q) => at(col((g) => g.round), q)),
    time: [0.1, 0.5, 0.9].map((q) => Math.round(at(col((g) => minutes(g)), q))),
    slow: Math.round(at(col((g) => minutes(g, 1.3)), 0.9)),
    by8: share((g) => g.won && g.round <= 8),
    reached: share((g) => g.won),
    under2h: share((g) => minutes(g) <= 120),
    perRound: col((g) => (minutes(g) - 25) / g.round).reduce((a, b) => a + b) / games,
    tied: share((g) => g.lead === 0),
    sold: col((g) => g.sold).reduce((a, b) => a + b) / games,
  };
}

for (const list of Object.values(MAP)) assert.ok(list.size);
for (const [a, list] of Object.entries(MAP)) for (const b of list) assert.ok(MAP[b].has(a));
assert.equal(PLACES.reduce((n, t) => n + crownsAt(t), 0), 16);
assert.deepEqual(play({}, 5), play({}, 5)); // the same seed gives the same game

const report = (players, games) => {
  const pct = (x) => `${Math.round(100 * x)}%`;
  const lower = { 4: 6, 3: 7, 2: 9 }[players];
  const list = [
    ["official rules", {}],
    ["nobody buys crown cards", { cards: false }],
    ["everyone loves crown cards", { cardLove: 1.6 }],
    ["nobody targets the leader", { bash: 0 }],
    ["everyone hits the leader", { bash: 3 }],
    ["no dice luck", { dice: "average" }],
    ["one more Tax or Spend card", { econExtra: 1 }],
    ["target one lower", { target: lower }],
    ["target drops by 1 from round 7", { sink: [7, lower] }],
    ["stop after round 8", { cap: 8 }],
  ];
  if (players < 4) {
    list.push(["still mercenaries", { mercenaries: "still" }], ["still mercenaries, target one lower", { mercenaries: "still", target: lower }]);
  }
  const house = { target: lower, mercenaries: "still", cap: { 4: 8, 3: 10, 2: 14 }[players] };
  list.push(["pace.typ rules", house], ["pace.typ rules, few cards bought", { ...house, cardLove: 0.5 }], ["pace.typ rules, all hit the leader", { ...house, bash: 3 }]);
  const out = [`\n${players} players, ${games} games each`];
  out.push(`${"".padEnd(37)}rounds 10/50/90 | minutes 10/50/90 | reached target | by round 8 | under 2h | 90th pct if 30% slower | min/round | cards sold | tied at the end`);
  for (const [name, opt] of list) {
    const r = trial({ players, ...opt }, games);
    out.push([name.padEnd(36), r.rounds.join("/"), r.time.join("/"), pct(r.reached), pct(r.by8), pct(r.under2h), r.slow, r.perRound.toFixed(1), r.sold.toFixed(1), pct(r.tied)].join(" | "));
    if (name === "official rules" || name === "still mercenaries") {
      const long = r.all.filter((g) => g.won && g.round > 8);
      out.push(`    past round 8: ${long.length} finished games, and the round-8 leader won ${pct(long.filter((g) => g.history[7] === g.winner).length / long.length)}`);
      const [q1, , q3] = [0, 1, 2].map((q) => r.all.filter((g) => Math.min(2, Math.floor(g.sold / 3)) === q));
      const mid = (l) => (l.length ? at(l.map((g) => g.round), 0.5) : "-");
      out.push(`    median rounds: ${mid(q1)} when 0 to 2 cards were bought (${q1.length} games), ${mid(q3)} when 6 to 8 were (${q3.length})`);
    }
  }
  console.log(out.join("\n"));
};

if (process.argv[1] === fileURLToPath(import.meta.url)) {
  const [games = 400, players] = process.argv.slice(2).map(Number);
  if (players) report(players, games);
  else for (const n of [4, 3, 2]) spawn(process.execPath, [process.argv[1], games, n], { stdio: "inherit" });
}
