// Simulates whole games of Risk: Europe to compare house rules.
//   node scripts/risk-europe-sim.mjs [games] [players]
//   node scripts/risk-europe-sim.mjs [games] regents [players]
//   node scripts/risk-europe-sim.mjs try [players] [games] retreat=0.25 plunder=1
//   node scripts/risk-europe-sim.mjs [games] solo [players] [levels|rulers]
//   node scripts/risk-europe-sim.mjs snapshots > teaches/risk-europe/snapshots.json
// `try` compares any RULES below with the printed house rules.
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
  mercenaries: "bid", // "none": nobody. "cycle": one auction per four rounds. "still": they only defend
  price: 10, // crown card price
  limit: 8, // most crown cards one player may own
  ration: false, // at most one crown card per player per four rounds
  sale: null, // [round, price] from that round on
  sink: null, // [round, target] from that round on
  lead: null, // [every, by]: win by leading by that much at the end of every nth round
  coronation: 0, // score crowns at the end of every nth round, highest total wins at the cap
  finale: 1, // how many times the last coronation counts
  retreat: 0, // after each pass, a side whose chance is below this withdraws
  rear: 1, // units lost when withdrawing
  plunder: 0, // times the tax value paid for taking a city in battle
  conqueror: 0, // crowns at each coronation for taking the most rival cities, ties to nobody
  passes: 99, // most passes before the attacker must withdraw
  bounty: 0, // coins for holding a territory
  siege: 10, // Siege Weapon price
  trophy: false, // taking a rival's city in battle earns a permanent crown, once a round
  realm: false, // the largest connected kingdom is worth one crown, ties to nobody
  spare: 0, // unplayed cards in hand when all eight come back: 2 resets every three rounds
  harvest: false, // everyone taxes for free whenever cards return to hand
  purse: 0, // extra starting coins
  snap: null, // [rounds]: also return the board after these rounds
  luck: true, // false: battles go to the likelier winner
  noise: 0.3, // how badly players judge a plan, or one value per player
  regents: 0, // card-driven opponents that replace the mercenaries (retired, see ideas.toml)
  regent: {}, // changes to REGENT
  garrison: 0, // neutral footmen in every city left empty at setup
  guards: false, // free cities defend themselves, driven by GUARD (needs mercenaries=none)
  guardMax: 4, // units a free city stops growing at
  archer: 5, // what an archer hits on
  archerDefend: 0, // what a defending archer hits on, if different
  archerDice: 1, // dice an archer rolls
  archerCost: 2,
  cover: false, // archers next door roll in the first pass of one battle a round. "footmen": only if footmen of theirs are in it. "stay": every pass
  absorb: false, // archers next door can take hits, so the last unit in the fight stays alive
  backing: 99, // most archers next door per unit in the battle
  escape: 0, // after a pass, a side whose chance is below this rides out: its cavalry, plus one other unit each
  gallop: false, // cavalry can Expand 2 steps, the first through their own land
  buyArchers: false, // let players consider archers in place of cavalry
  draft: "pick", // "deal": cities after your first are dealt at random
  start: null, // units with each starting city, as footmen/archers/cavalry/siege: 5/1/1/0
  gift: null, // units added to each player's first city: 0/0/0/1
  raid: "leader", // "idle": guards raid the leader among players with no battle this round
  loot: "guards", // who pays the tax value when you take their city: "guards", "players", "both", "none"
  earned: false, // buy a crown card only after attacking a player since your last one. "win": after beating one
  spoils: 0, // coins for beating a player's army in their territory
  barrage: null, // who can fire on a Siege Assault: "either" is Siege Weapons or archers, "both" is all of them. null is Siege Weapons
  edge: 1, // how players judge odds when the dice change: above 1, attacks look worse. About 1.12 for 4/3 and 0.93 for 5/3
  front: null, // "4/3": most General Attack dice, attacker/defender. Overrides lines
  lines: 1, // times the General Attack dice: 2 is up to 6 against up to 4
  volley: 1, // times the dice for siege, archers, and cavalry
  castle: "rank", // re-roll every die of one rank a pass. "miss": only the misses. "every": the misses in every rank
  dice: 0, // dice of coins for beating the guards of a free city, on top of its tax value
  camps: 0, // barbarian camps of 2 footmen and 2 archers on land without a city. Beat one and it joins you
  court: null, // rulers for the Regents of solo.typ: "random", or names like banker/warlord
  courtly: null, // changes to every ruler, such as { purse: 5 }
  novices: 0, // how many players never think to buy crown cards
};

// The card-driven opponent. Eight cards, two a round, reshuffled after round 4.
export const REGENT = {
  deck: ["crown", "troops", "troops", "march", "march", "roads", "roads", "storm"],
  leave: 2, // units kept in a city
  margin: 2, // extra units it wants before attacking
  start: 0, // extra coins
};
// The Regents of solo.typ. They use the real order cards, judge strength, and follow a ruler.
export const COURT = { purse: 0, extra: 0, margin: 2, leave: 2, price: 15, thrift: 0, first: "leader", walls: false };
export const RULERS = {
  banker: { thrift: 4 },
  warlord: { margin: 0 },
  mason: { walls: true, leave: 3 },
  fox: { first: "weak" },
};
const POWER = [1, 2, 2, 3]; // strength as printed: footman, archer, cavalry, Siege Weapon
const power = (a) => a.reduce((n, x, i) => n + x * POWER[i], 0);
const NEUTRAL = 5;
// One card a round, turned over before anyone picks orders and done after the last order.
export const GUARD = ["watch", "watch", "watch", "knights", "knights", "raid", "raid", "raid"];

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
const copy = (S) => ({ ...S, owner: [...S.owner], army: [...S.army], castle: [...S.castle], foe: [...S.foe], coins: [...S.coins], cards: [...S.cards], buys: [...S.buys], bold: [...S.bold] });

// One pass through the four ranks. Returns what is left of both armies.
const clash = (a, d, castle, o, die, thrown, cover = [0, 0]) => {
  // cover holds the archers next door, and changes in place when they take hits.
  const take = (army, hits, k) => {
    if (!o.absorb || !cover[k]) return lose(army, hits);
    const here = Math.min(hits, size(army) - 1), there = Math.min(hits - here, cover[k]);
    cover[k] -= there;
    return lose(army, hits - there);
  };
  let reroll = castle;
  for (const [i, base, need] of [[3, 2, 3], [1, o.archerDice, o.archer], [2, 1, 3]]) {
    const dice = base * o.volley;
    const [ca, cd] = i === 1 ? [Math.min(cover[0], o.backing * size(a)), Math.min(cover[1], o.backing * size(d))] : [0, 0];
    if (!a[i] && !d[i] && !ca && !cd) continue;
    thrown((a[i] + ca + d[i] + cd) * dice);
    const roll = (n, on = need) => {
      let h = 0;
      for (let k = 0; k < n; k++) h += die() >= on;
      return h;
    };
    const guard = (i === 1 && o.archerDefend) || need;
    const hits = roll((a[i] + ca) * dice);
    let back = roll((d[i] + cd) * dice, guard);
    if (reroll && d[i] && o.castle !== "rank" && back < d[i] * dice) {
      back += roll(d[i] * dice - back, guard);
      reroll = o.castle === "every";
    } else if (reroll && d[i] && back < (d[i] * dice * (7 - guard)) / 6) (back = roll(d[i] * dice, guard)), (reroll = false);
    a = take(a, back, 0);
    d = take(d, hits, 1);
    if (!size(a) || !size(d)) return [a, d];
  }
  const [fa, fd] = o.front ? o.front.split("/").map(Number) : [3 * o.lines, 2 * o.lines];
  thrown(Math.min(fa, size(a)) + Math.min(fd, size(d)));
  const dice = (n) => Array.from({ length: n }, die).sort((x, y) => y - x);
  const A = dice(Math.min(fa, size(a)));
  let D = dice(Math.min(fd, size(d)));
  if (reroll && o.castle !== "rank") D = D.map((x, i) => (i < A.length && x < A[i] ? die() : x)).sort((x, y) => y - x);
  else if (reroll && D[0] < A[0]) D = dice(D.length);
  let hits = 0, back = 0;
  for (let i = 0; i < Math.min(A.length, D.length); i++) A[i] > D[i] ? hits++ : back++;
  return [take(a, back, 0), take(d, hits, 1)];
};
// How often the attacker wins one battle, and how many rolls it takes.
export const duel = (a, d, options = {}, games = 20000) => {
  const o = { ...RULES, ...options }, rnd = rngFrom(1), die = () => 1 + Math.floor(rnd() * 6);
  let wins = 0, rolls = 0, spent = 0;
  for (let i = 0; i < games; i++) {
    let x = a, y = d;
    let cover = options.near && [...options.near];
    while (size(x) && size(y)) ([x, y] = clash(x, y, !!options.walls, o, die, () => rolls++, cover)), (cover = o.cover === "stay" ? cover : undefined);
    wins += size(x) > 0;
    spent += (options.near?.[0] ?? 0) - (cover?.[0] ?? options.near?.[0] ?? 0);
  }
  return { win: wins / games, rolls: rolls / games, spent: spent / games };
};

export function play(options, seed, minds) {
  const o = { ...RULES, ...options };
  const COST = [1, o.archerCost, 3, o.siege];
  const units = (x) => x && String(x).split("/").map(Number);
  const starts = units(o.start), gift = units(o.gift);
  const sacked = Array(6).fill(0);
  const conquers = (x) => { const m = Math.max(...sacked); return m > 0 && sacked[x] === m && sacked.filter((y) => y === m).length === 1; };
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
  const P = o.players, C = P + o.regents, SEATS = Math.max(4, C);
  const G = { ...REGENT, ...o.regent };
  // court: a list of rulers, or "random" for a different one in each Regent's seat
  const rulers = o.court && (o.court === "random" ? shuffle(Object.keys(RULERS)) : String(o.court).split("/"));
  const ruler = (s) => ({ ...COURT, ...RULERS[rulers[(s - P) % rulers.length]], ...o.courtly });
  const base = o.target ?? { 5: 7, 4: 7, 3: 8, 2: 10 }[C] ?? 7;
  const mind = Array.from({ length: P }, (_, i) => minds?.[i] ?? pick(STYLES));
  const shy = Array.from({ length: P }, (_, i) => i < o.novices);
  const count = { orders: 0, bids: 0, attackWins: 0, fled: 0, rival: 0, raids: 0, camps: 0, humans: 0, shots: 0, kills: 0, covered: 0, over: 0, walls: 0, battles: 0, throws: 0, taken: 0 };
  let round = 1, first = 0, planned = false;
  const spentRound = Array(6).fill(false); // one crown card a round, even with two Spend orders
  const target = () => (o.sink && round >= o.sink[0] ? o.sink[1] : base);
  const price = () => (o.sale && round >= o.sale[0] ? o.sale[1] : o.price);
  const bought = Array(C).fill(-1); // cycle of each player's last crown card
  const cycle = () => Math.floor((round - 1) / 4);
  const mayBuy = (Q, s) => Q.supply && (!o.earned || Q.bold[s]) && !spentRound[s] && !(planned && Q.buys[s] > S.buys[s]) && Q.buys[s] < o.limit && !(o.ration && bought[s] === cycle());
  const isCount = () => o.coronation && round % o.coronation === 0;

  let S = {
    owner: Array(N).fill(-1), army: Array(N).fill(null), castle: Array(N).fill(false), foe: Array(N).fill(null),
    coins: Array(6).fill(5 + o.purse), cards: Array(6).fill(0), buys: Array(6).fill(0), bold: Array(6).fill(false), supply: 8,
  };
  const glory = Array(C).fill(0);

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
    if (starts && spread && s < C) S.army[t] = [starts[0] - out, starts[1], starts[2], starts[3]];
    if (gift && spread && s < C && castle && !gifted.has(s)) gifted.add(s), (S.army[t] = join(S.army[t], gift));
    if (out) (S.owner[best] = s), (S.army[best] = [out, 0, 0, 0]);
  };
  const gifted = new Set();
  let free = shuffle(Object.keys(GOLD).map((n) => id[n]));
  if (!o.regents && o.mercenaries !== "none") for (let m = P; m < 4; m++) for (let i = 0; i < (P === 3 ? 2 : 1); i++) place(m, free.pop(), 10, i === 0, false);
  if (o.camps) for (const t of shuffle([...Array(N).keys()].filter((t) => !TAX[t] && S.owner[t] < 0)).slice(0, o.camps)) (S.owner[t] = NEUTRAL), (S.army[t] = [2, 2, 0, 0]);
  first = Math.floor(rnd() * C);
  for (let i = 0; i < ({ 4: 1, 3: 2, 2: 3 }[C] ?? 1); i++) {
    for (let k = 0; k < C; k++) {
      const s = (first + k) % C;
      const score = (t) => s >= P && s < C ? 10 * CROWN[t] + TAX[t] + rnd() : TAX[t] + 4 * CROWN[t] + 3 * rnd() + ADJ[t].filter((x) => S.owner[x] === s || ADJ[x].some((y) => S.owner[y] === s)).length +
        ADJ[t].filter((x) => TAX[x] && S.owner[x] < 0).length;
      const t = i && o.draft === "deal" ? pick(free) : free.map((x) => [score(x), x]).sort((a, b) => b[0] - a[0])[0][1];
      free = free.filter((x) => x !== t);
      place(s, t, C >= 4 ? 10 : 5, i < (C === 2 ? 2 : 1), true);
      if (s >= P && i === 0) S.coins[s] += rulers ? ruler(s).purse : G.start;
      if (s >= P && rulers) {
        S.army[t] = join(S.army[t], [ruler(s).extra, 0, 0, 0]);
        if (ruler(s).walls) S.castle[t] = true;
      }
    }
  }
  if (o.garrison) for (let t = 0; t < N; t++) if (TAX[t] && S.owner[t] < 0) (S.owner[t] = NEUTRAL), (S.army[t] = [o.garrison, 0, 0, 0]);

  if (o.guards) for (const t of free) (S.owner[t] = NEUTRAL), (S.army[t] = [3, 0, 1, 0]);
  const guardCard = (card) => {
    const c = crowns(S);
    S = copy(S);
    const busy = new Set(S.foe.flatMap((f, t) => (f ? [f.s, S.owner[t]] : [])));
    const leader = [...Array(C).keys()].filter((s) => !out[s] && !(o.raid === "idle" && busy.has(s))).sort((x, y) => c[y] - c[x] || S.coins[y] - S.coins[x])[0];
    if (card === "raid") {
      // The biggest guard beside the leader goes for the weakest neighbor it outnumbers.
      const list = [];
      for (let from = 0; from < N; from++) {
        if (S.owner[from] !== NEUTRAL || S.foe[from] || !TAX[from]) continue;
        for (const to of ADJ[from]) if (S.owner[to] === leader && !S.foe[to] && !S.castle[to] && size(S.army[from]) - 1 > size(S.army[to])) list.push([size(S.army[from]) * 100 + CROWN[to] * 50 - size(S.army[to]) + rnd(), from, to]);
      }
      const go = list.sort((x, y) => y[0] - x[0])[0];
      if (go) {
        const [move, stay] = split(S.army[go[1]], size(S.army[go[1]]) - 1);
        S.army[go[1]] = stay;
        S.foe[go[2]] = { s: NEUTRAL, army: move };
        count.raids++;
        return;
      }
    }
    for (let t = 0; t < N; t++) {
      if (!TAX[t] || S.foe[t]) continue;
      if (S.owner[t] < 0) (S.owner[t] = NEUTRAL), (S.army[t] = [0, 0, 0, 0]);
      if (S.owner[t] !== NEUTRAL) continue;
      const room = Math.max(0, o.guardMax - size(S.army[t]));
      if (card === "knights") room && recruit(S, NEUTRAL, t, 2, 1);
      else recruit(S, NEUTRAL, t, 0, Math.min(2, room));
      if (!size(S.army[t])) (S.owner[t] = -1), (S.army[t] = null);
    }
  };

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
    const sizes = Array.from({ length: C }, (_, s) => kingdoms(Q, s).largest);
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

  const odds = (x, y, castle) => chance(x, y * o.edge, castle);

  // Archers of player s who could shoot into t from next door.
  const near = (Q, s, t) => (o.cover ? ADJ[t].reduce((n, x) => n + (Q.owner[x] === s && !Q.foe[x] ? Q.army[x][1] : 0), 0) : 0);

  // How good a position looks to player s.
  const value = (Q, s) => {
    const w = mind[s];
    const c = [...Q.cards];
    let hope = Q.bold[s] ? 1 : 0.3;
    let taking = 0, loot = 0, army = 0, threat = 0, reach = 0, land = 0;
    for (let t = 0; t < N; t++) {
      const own = Q.owner[t];
      if (own < 0) continue;
      const mine = might(Q.army[t]);
      const f = Q.foe[t];
      if (f) {
        const p = odds(might(f.army) + near(Q, f.s, t), mine + near(Q, own, t), Q.castle[t]);
        c[own] += CROWN[t] * (1 - p);
        c[f.s] += CROWN[t] * p + (o.trophy && CROWN[t] && own < C ? p : 0);
        if (f.s === s && own < C && o.earned) hope = Math.max(hope, p);
        if (own === s) army += mine * (1 - p);
        if (f.s === s && own === NEUTRAL) army += p * (TAX[t] ? 0 : might([2, 2, 0, 0])), loot += TAX[t] ? p * 3.5 * o.dice : 0;
        if (f.s === s) army += might(f.army) * p, loot += p * (o.plunder * TAX[t] + (own === NEUTRAL ? (o.guards && ["guards", "both"].includes(o.loot) ? TAX[t] : 0) : own < C ? o.spoils + (["players", "both"].includes(o.loot) ? TAX[t] : 0) : 0)), taking += CROWN[t] && own < C ? p : 0;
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
          if (CROWN[n] && (!Q.castle[n] || Q.army[t][3])) reach += CROWN[n] * odds(mine - 1 + near(Q, s, n) - (o.cover ? Q.army[t][1] : 0), might(Q.army[n]), Q.castle[n]);
        }
      }
      if (CROWN[t] && worst > 0 && (!Q.castle[t] || siege)) threat += CROWN[t] * odds(worst, mine + near(Q, s, t), Q.castle[t]);
    }
    if (o.realm) {
      const r = realmHolder(Q);
      if (r >= 0) c[r]++;
    }
    let rival = 0;
    for (let r = 0; r < C; r++) if (r !== s && c[r] > rival) rival = c[r];
    const T = target();
    const coins = Q.coins[s], p = price();
    const bank = shy[s] || Q.buys[s] >= o.limit || !Q.supply ? 0 : (Math.min(coins, 2 * p) / p) * (o.earned ? hope : 1);
    let v = w.crown * c[s] + w.income * kingdoms(Q, s).income + w.coin * Math.min(coins, 20) + Math.max(w.coin, 0.3) * loot * 2 + w.idle * Math.max(0, coins - 20) +
      w.card * bank + w.army * army - w.threat * w.crown * threat * 0.5 + w.reach * reach + w.land * land - w.rival * rival;
    if (o.conqueror) v += w.crown * o.conqueror * 0.5 * taking;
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
    if (s >= P && s < C) return [R]; // Regents ignore city bonuses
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
    const troops = (R, t, bows = false) => {
      while (R.coins[s] >= 1) {
        if (bows && R.coins[s] >= 2 * o.archerCost + 2 && stock(R, s, 1) > 1 && stock(R, s, 0) > 2) {
          R.coins[s] -= 2 * o.archerCost + 2;
          recruit(R, s, t, 1, 2);
          recruit(R, s, t, 0, 2);
        } else if (R.coins[s] >= 6 && stock(R, s, 2) > 0 && stock(R, s, 0) > 3) {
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
      R.bold[s] = false;
      R.supply--;
      out.push(R);
      start.push(R);
    }
    for (const B of start) {
      for (const [, t] of shops.slice(0, 3)) {
        out.push(troops(copy(B), t));
        if (o.buyArchers) out.push(troops(copy(B), t, true));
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
  const step = (Q, s, from, to, n, siege = Q.owner[to] >= 0) => {
    const f = Q.foe[from];
    const spare = size(Q.army[from]) - (f ? size(f.army) : 1);
    if (n > spare || n < 1) return null;
    const enemy = Q.owner[to] >= 0;
    if (enemy && Q.castle[to] && !Q.army[from][3]) return null;
    const R = copy(Q);
    const [go, stay] = split(Q.army[from], n, siege);
    R.army[from] = stay;
    if (enemy) (R.foe[to] = { s, army: go }), (R.bold[s] ||= o.earned !== "win" && Q.owner[to] < C);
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
      if (o.gallop && Q.army[from][2] && !Q.foe[from]) {
        const go = Math.min(Q.army[from][2], spare);
        for (const mid of ADJ[from]) {
          if (Q.owner[mid] !== s || Q.foe[mid]) continue;
          for (const to of ADJ[mid]) {
            if (Q.owner[to] === s || Q.foe[to] || Q.castle[to] || ADJ[from].includes(to) || (s !== boss && Q.owner[to] === boss)) continue;
            const R = copy(Q);
            R.army[from] = [...Q.army[from]];
            R.army[from][2] -= go;
            if (Q.owner[to] >= 0) (R.foe[to] = { s, army: [0, 0, go, 0] }), (R.bold[s] ||= o.earned !== "win" && Q.owner[to] < C);
            else (R.owner[to] = s), (R.army[to] = [0, 0, go, 0]), (R.coins[s] += TAX[to]);
            out.push(R);
          }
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
    if (card === "siege" && o.barrage) {
      const list = [];
      for (let t = 0; t < N; t++) {
        if (Q.owner[t] !== s || Q.foe[t]) continue;
        const [, bows, , guns] = Q.army[t];
        const ways = o.barrage === "both" ? [[guns, bows]] : [[guns, 0], [0, bows]];
        for (const [g, b] of ways) {
          if (!g && !b) continue;
          for (const n of ADJ[t]) {
            if (Q.owner[n] < 0 || Q.owner[n] === s || Q.foe[n]) continue;
            const hit = (hits) => {
              const R = copy(Q);
              R.army[n] = lose(Q.army[n], hits);
              if (!size(R.army[n])) (R.owner[n] = -1), (R.army[n] = null);
              return R;
            };
            const R = hit(Math.round((g * 4 + b) / 3));
            R.fire = [g, b, hit];
            list.push(R);
          }
        }
      }
      // Pick the target on the average, then roll.
      const pick = best(list, s, boss)?.R;
      if (!pick) return Q;
      if (!real) return pick;
      const [g, b, hit] = pick.fire;
      let hits = 0;
      for (let i = 0; i < 2 * g; i++) hits += die() >= 3;
      for (let i = 0; i < b; i++) hits += die() >= 5;
      count.shots++;
      count.kills += hits;
      return hit(hits);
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
    if (S.castle[t]) count.walls++;
    if (!o.luck) {
      const p = odds(might(a), might(d), S.castle[t]);
      count.throws += Math.ceil(0.8 * Math.min(size(a), size(d)));
      const [w, l] = p > 0.5 ? [a, d] : [d, a];
      const left = lose(w, Math.min(size(w) - 1, Math.round(((size(w) * might(l)) / might(w)) * 0.8)));
      p > 0.5 ? ((a = left), (d = [0, 0, 0, 0])) : ((d = left), (a = [0, 0, 0, 0]));
    }
    if (s < P && was < P) count.humans++, struck[was]++, fought[s]++, fought[was]++;
    let pass = 0;
    const haven = (x) => ADJ[t].filter((n) => S.owner[n] === x && !S.foe[n]).sort((p, q) => TAX[q] - TAX[p])[0];
    const flee = (x, army) => {
      const h = haven(x);
      if (h === undefined) return false;
      const left = lose(army, o.rear);
      if (size(left)) (S.army[h] = join(S.army[h], left));
      count.fled++;
      return true;
    };
    const from = [];
    const shots = (x) => {
      let n = 0;
      if (o.cover && x >= 0 && x < C) for (const q of ADJ[t]) if (S.owner[q] === x && !S.foe[q] && !shot.has(q)) (n += o.absorb ? Math.min(S.army[q][1], size(S.army[q]) - 1) : S.army[q][1]), S.army[q][1] && (shot.add(q), from.push([x, q]));
      return n;
    };
    let cover = o.cover ? [shots(s), shots(was)] : undefined;
    if (cover && o.cover === "footmen") cover = [a[0] ? cover[0] : 0, d[0] ? cover[1] : 0];
    if (cover) count.covered += cover[0] + cover[1] > 0;
    const began = cover && [...cover];
    // Take the archers who died next door off the map, but never the last unit there.
    const bury = () => {
      if (!o.absorb || !began) return;
      for (const [k, x] of [[0, s], [1, was]]) {
        let dead = began[k] - (cover?.[k] ?? began[k]);
        for (const [y, q] of from) if (y === x && dead) {
          const n = Math.min(dead, S.army[q][1], size(S.army[q]) - 1);
          (S.army[q] = [...S.army[q]]), (S.army[q][1] -= n), (dead -= n);
        }
      }
    };
    const ride = (x, army) => {
      const h = army[2] && haven(x);
      if (!army[2] || h === undefined) return false;
      let more = army[2];
      const go = [0, 0, army[2], 0];
      for (const i of [3, 1, 0]) (go[i] = Math.min(more, army[i])), (more -= go[i]);
      S.army[h] = join(S.army[h], go);
      count.fled++;
      return true;
    };
    let over = false;
    while (size(a) && size(d)) {
      if (pass >= 1 && o.escape) {
        const p = odds(might(a), might(d), S.castle[t]);
        if (p < o.escape && s < C && ride(s, a)) { a = [0, 0, 0, 0]; break; }
        if (1 - p < o.escape && was < C && ride(was, d)) { d = [0, 0, 0, 0]; break; }
      }
      if (pass >= 1 && o.retreat) {
        const p = odds(might(a), might(d), S.castle[t]);
        if (p < o.retreat && flee(s, a)) { a = [0, 0, 0, 0]; break; }
        if (1 - p < o.retreat && flee(was, d)) { d = [0, 0, 0, 0]; break; }
      }
      if (pass++ >= o.passes && flee(s, a)) { a = [0, 0, 0, 0]; break; }
      [a, d] = clash(a, d, S.castle[t], o, die, (n) => { count.throws++; if (n > 12) over = true; }, cover);
      if (o.cover !== "stay") cover = undefined;
    }
    bury();
    count.over += over;
    S.foe[t] = null;
    if (size(a)) {
      if (S.owner[Sweden] === s && !(s >= P && s < C)) S.coins[s] += 4;
      S.owner[t] = s;
      S.army[t] = a;
      count.attackWins++;
      if (was === NEUTRAL && !TAX[t] && s < C) recruit(S, s, t, 0, 2), recruit(S, s, t, 1, 2), count.camps++;
      if (was === NEUTRAL && TAX[t] && s < C) for (let i = 0; i < o.dice; i++) S.coins[s] += die();
      if (s < C && was < C) (S.coins[s] += o.spoils), (S.bold[s] = true);
      if (CROWN[t]) {
        S.coins[s] += o.plunder * TAX[t];
        if (was < C && s < C && was >= 0) sacked[s]++;
        count.taken++;
        if (was >= 0 && was < C && s < C) count.rival++;
        if (was === NEUTRAL && o.guards && ["guards", "both"].includes(o.loot)) S.coins[s] += TAX[t];
        if (was < C && was >= 0 && s < C && ["players", "both"].includes(o.loot)) S.coins[s] += TAX[t]; // its crown comes from the reserve
        if (o.trophy && was < C && s < C && !won.has(s)) won.add(s), S.cards[s]++;
      }
    } else if (size(d)) {
      (S.army[t] = d), (S.coins[was] += o.bounty);
      if (was === NEUTRAL && !TAX[t]) recruit(S, NEUTRAL, t, 0, 1);
    }
    else (S.owner[t] = -1), (S.army[t] = null);
  };
  const shot = new Set(), won = new Set(), struck = Array(6).fill(0), fought = Array(6).fill(0);
  let lastBuys;

  // A Regent turn, written the way the printed cards read.
  const regentTurn = (s, card) => {
    const mine = () => [...Array(N).keys()].filter((t) => S.owner[t] === s && !S.foe[t]);
    const danger = (t) => Math.max(0, ...ADJ[t].map((n) => (S.owner[n] >= 0 && S.owner[n] !== s ? size(S.army[n]) : 0)));
    const top = (list, f) => list.map((x) => [f(x) + rnd() * 0.01, x]).sort((a, b) => b[0] - a[0])[0]?.[1];
    const shop = top(mine().filter((t) => TAX[t]), (t) => danger(t));
    S = copy(S);
    if (card === "crown" || card === "troops") {
      S = taxes(S, s)[0] ?? S;
      const buy = card === "crown" && mayBuy(S, s) && S.coins[s] >= price();
      if (buy) (spentRound[s] = round), (S.coins[s] -= price()), S.cards[s]++, S.buys[s]++, S.supply--;
      else if (shop !== undefined && (card === "troops" || !mayBuy(S, s))) {
        while (S.coins[s] >= 6 && stock(S, s, 2) > 0 && stock(S, s, 0) >= 3) (S.coins[s] -= 6), recruit(S, s, shop, 2, 1), recruit(S, s, shop, 0, 3);
        S.coins[s] -= recruit(S, s, shop, 0, S.coins[s]);
      }
      return;
    }
    if (card === "march" && shop !== undefined) recruit(S, s, shop, 0, 3);
    if (card === "storm") {
      const t = top(mine(), (x) => size(S.army[x]));
      if (t !== undefined) recruit(S, s, t, 3, 1);
    }
    for (let times = card === "roads" ? 2 : 1; times > 0; times--) {
      const c = crowns(S);
      const list = [];
      for (const from of mine()) {
        const spare = size(S.army[from]) - (TAX[from] ? G.leave : 1);
        if (spare < 1) continue;
        for (const to of ADJ[from]) {
          const own = S.owner[to];
          if (own === s || S.foe[to]) continue;
          if (own >= 0) {
            if ((S.castle[to] && !S.army[from][3]) || spare < size(S.army[to]) + G.margin) continue;
            if (TAX[to]) list.push([2000 + 100 * (own < C ? c[own] : 0) + 10 * CROWN[to] + TAX[to], from, to, spare]);
            else if (ADJ[to].some((x) => TAX[x] && S.owner[x] !== s)) list.push([500 + spare, from, to, spare]); // break a wall
          } else if (TAX[to]) list.push([9000 + 10 * CROWN[to] + TAX[to], from, to, spare]);
          else if (ADJ[to].some((x) => TAX[x] && S.owner[x] !== s)) list.push([1000 + spare, from, to, spare]);
        }
      }
      const go = top(list, (x) => x[0] + x[3] * 0.012); // level: send the bigger army
      if (go) S = step(S, s, go[1], go[2], go[3], true) ?? S;
      else {
        // Nothing to take: bring the biggest idle army to a border.
        const from = top(mine().filter((t) => size(S.army[t]) > (TAX[t] ? G.leave : 1) && !danger(t)), (t) => size(S.army[t]));
        if (from === undefined) return;
        const near = ADJ[from].filter((t) => S.owner[t] === s && !S.foe[t]);
        const to = top([...new Set([...near, ...near.flatMap((t) => ADJ[t].filter((x) => S.owner[x] === s && !S.foe[x]))])].filter((t) => t !== from && danger(t)), danger);
        if (to === undefined) return;
        const [move, stay] = split(S.army[from], size(S.army[from]) - (TAX[from] ? G.leave : 1));
        S = copy(S);
        S.army[from] = stay;
        S.army[to] = join(S.army[to], move);
      }
    }
  };

  // A Regent of solo.typ, written the way the sheet reads.
  const courtTurn = (s, card) => {
    const K = ruler(s);
    const mine = () => [...Array(N).keys()].filter((t) => S.owner[t] === s && !S.foe[t]);
    const enemy = (t) => S.owner[t] >= 0 && S.owner[t] !== s && !S.foe[t];
    const danger = (t) => Math.max(0, ...ADJ[t].filter(enemy).map((n) => power(S.army[n])));
    const top = (list, f) => list.map((x) => [f(x) + rnd() * 0.01, x]).sort((a, b) => b[0] - a[0])[0]?.[1];
    const front = () => top(mine().filter((t) => TAX[t]), danger);
    S = copy(S);
    if (card === "econ" || card === "king") {
      S = taxes(S, s)[0] ?? S;
      if (card === "econ" && S.coins[s] >= K.price - K.thrift && mayBuy(S, s)) (spentRound[s] = true), (S.coins[s] -= Math.min(10, K.price - K.thrift)), S.cards[s]++, S.buys[s]++, S.supply--;
      const t = front();
      if (t === undefined || (card === "econ" && danger(t) <= power(S.army[t]))) return;
      while (S.coins[s] >= 6 && stock(S, s, 2) > 0 && stock(S, s, 1) > 0 && stock(S, s, 0) > 0) (S.coins[s] -= 6), recruit(S, s, t, 2, 1), recruit(S, s, t, 1, 1), recruit(S, s, t, 0, 1);
      S.coins[s] -= recruit(S, s, t, 0, S.coins[s]);
      return;
    }
    const c = crowns(S);
    if (card === "fortify") {
      const t = front();
      if (t !== undefined) recruit(S, s, t, 0, S.castle[t] ? 4 : 3);
    }
    if (card === "siege") {
      const guns = mine().reduce((n, t) => n + S.army[t][3], 0);
      if (!guns) {
        const t = top(mine(), (x) => power(S.army[x]));
        if (t !== undefined) recruit(S, s, t, 3, 1);
      } else {
        const shots = mine().flatMap((from) => ADJ[from].filter(enemy).map((to) => [from, to, Math.max(4 * S.army[from][3], S.army[from][1])])).filter((x) => x[2]);
        const go = top(shots, ([, to, n]) => 100 * (S.owner[to] < C ? 1 + c[S.owner[to]] : 0) * !!TAX[to] + 10 * n + power(S.army[to]));
        if (go) {
          const [from, to] = go, a = S.army[from];
          let hits = 0;
          if (4 * a[3] >= a[1]) for (let i = 0; i < 2 * a[3]; i++) hits += die() >= 3;
          else for (let i = 0; i < a[1]; i++) hits += die() >= 5;
          count.shots++, (count.kills += hits);
          S.army[to] = lose(S.army[to], hits);
          if (!size(S.army[to])) (S.owner[to] = -1), (S.army[to] = null);
        }
      }
    }
    for (let times = card === "split" ? 2 : 1; times > 0; times--) {
      const list = [];
      for (const from of mine()) {
        const spare = size(S.army[from]) - (TAX[from] ? K.leave : 1);
        if (spare < 1) continue;
        for (const to of ADJ[from]) {
          const own = S.owner[to];
          if (own === s || S.foe[to]) continue;
          const force = power(split(S.army[from], spare)[0]);
          const gate = ADJ[to].some((x) => TAX[x] && S.owner[x] !== s);
          let score = -1;
          if (own < 0) score = TAX[to] ? 9000 + 10 * CROWN[to] + TAX[to] : gate ? 1000 : -1;
          else {
            const wall = power(S.army[to]) + (S.castle[to] ? 2 : 0);
            if ((S.castle[to] && !S.army[from][3]) || force < wall + K.margin) continue;
            const held = own < C ? c[own] : 0;
            if (TAX[to]) score = 2000 + (K.first === "weak" ? 40 - wall : 50 * held) + 5 * CROWN[to] + TAX[to];
            else if (gate) score = 500;
          }
          if (score >= 0) list.push([score + force * 0.02, from, to, spare]);
        }
      }
      const go = top(list, (x) => x[0]);
      if (go) S = step(S, s, go[1], go[2], go[3], true) ?? S;
      else {
        const from = top(mine().filter((t) => size(S.army[t]) > (TAX[t] ? K.leave : 1) && !danger(t)), (t) => power(S.army[t]));
        if (from === undefined) return;
        const close = ADJ[from].filter((t) => S.owner[t] === s && !S.foe[t]);
        const to = top([...new Set([...close, ...close.flatMap((t) => ADJ[t].filter((x) => S.owner[x] === s && !S.foe[x]))])].filter((t) => t !== from && danger(t)), danger);
        if (to === undefined) return;
        const [move, stay] = split(S.army[from], size(S.army[from]) - (TAX[from] ? K.leave : 1));
        S = copy(S);
        S.army[from] = stay;
        S.army[to] = join(S.army[to], move);
      }
    }
  };

  const news = o.guards ? shuffle(GUARD) : [];
  const hands = Array.from({ length: 6 }, () => []);
  const out = Array(6).fill(false), grace = Array(6).fill(false);
  const boss = [0, 1, 2, 3, 4, 5];
  const seats = P === 2 && SEATS === 4 ? [0, 2, 1, 3] : [...Array(SEATS).keys()];
  const history = [], log = [], boards = [];
  const rank = () => {
    const c = crowns(S);
    const land = (s) => S.owner.filter((x) => x === s).length;
    return [...Array(C).keys()].filter((s) => !out[s]).sort((x, y) =>
      (o.coronation ? glory[y] - glory[x] : 0) || c[y] - c[x] || land(y) - land(x) || S.coins[y] + 10 * (y === first) - S.coins[x] - 10 * (x === first));
  };
  for (; ; round++) {
    const k = seats.indexOf(first);
    const order = [...seats.slice(k), ...seats.slice(0, k)];
    const cards = [];
    for (let s = 0; s < SEATS; s++) {
      if (out[s] || (s >= C && ["still", "none"].includes(o.mercenaries))) continue;
      if (hands[s].length <= (s < P || (rulers && s < C) ? o.spare : 0)) {
        hands[s] = s < P ? [...HAND] : shuffle(s < C && !rulers ? G.deck : HAND);
        if (o.harvest && s < P && round > 1) S = taxes(S, s)[0] ?? S;
      }
      if (s < P) cards[s] = plan(s, hands[s]);
      else {
        cards[s] = hands[s].slice(0, 2);
        if (s >= C && (o.mercenaries === "bid" || round % 4 === 1)) {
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
        if (cards[s][turn] === "king") first = s < P || (rulers && s < C) ? s : first;
        if (s >= P && s < C) {
          (rulers ? courtTurn : regentTurn)(s, cards[s][turn]);
          continue;
        }
        const had = S.buys[s];
        S = act(S, s, boss[s], cards[s][turn], true).R;
        if (S.buys[s] > had) (spentRound[s] = true), (bought[s] = cycle());
      }
    }
    if (o.guards) guardCard(news[(round - 1) % news.length]);
    won.clear();
    shot.clear();
    for (let t = 0; t < N; t++) if (S.foe[t]) fight(t);

    for (let s = 0; s < C; s++) {
      if (out[s] || S.owner.some((x, t) => x === s && TAX[t])) (grace[s] = false);
      else if (S.cards[s] && !grace[s]) grace[s] = true;
      else {
        out[s] = true;
        for (let t = 0; t < N; t++) if (S.owner[t] === s) (S.owner[t] = -1), (S.army[t] = null);
        if (first === s) first = [...Array(C).keys()].find((x) => !out[x]) ?? 0;
      }
    }
    // Nothing may leak.
    assert.equal(S.buys.reduce((x, y) => x + y), 8 - S.supply);
    assert.ok(S.buys.every((b, x) => b <= round && b - (lastBuys?.[x] ?? 0) <= 1)); // one crown card a round
    lastBuys = [...S.buys];
    for (let t = 0; t < N; t++) assert.equal(S.owner[t] >= 0, !!S.army[t] && size(S.army[t]) > 0);
    for (let s = 0; s < 6; s++) {
      assert.ok(S.coins[s] >= 0);
      for (let i = 0; i < 4; i++) assert.ok(stock(S, s, i) >= 0);
    }
    const c = crowns(S);
    if (isCount()) for (let s = 0; s < C; s++) glory[s] += c[s] * (round >= o.cap ? o.finale : 1);
    if (isCount()) { if (o.conqueror) for (let s = 0; s < C; s++) if (conquers(s)) glory[s] += o.conqueror * (round >= o.cap ? o.finale : 1); sacked.fill(0); }
    const r = rank();
    if (o.snap?.includes(round)) boards.push({
      after: round, first, crowns: c.slice(0, SEATS), score: glory.map((x) => x), coins: S.coins.slice(0, SEATS), cards: S.cards.slice(0, SEATS), supply: S.supply, hands: hands.slice(0, SEATS).map((h) => [...h].sort()), boss: boss.slice(0, SEATS),
      land: NAMES.flatMap((name, t) => (S.owner[t] < 0 ? [] : [{ name, seat: S.owner[t], army: S.army[t], castle: S.castle[t] }])), out: out.filter(Boolean).length,
    });
    history.push(r[0]);
    log.push({ bows: S.army.reduce((n, x, t) => n + (x && S.owner[t] < P ? x[1] : 0), 0), horse: S.army.reduce((n, x, t) => n + (x && S.owner[t] < P ? x[2] : 0), 0), income: Array.from({ length: P }, (_, s) => kingdoms(S, s).income), crowns: c.slice(0, C), sorted: c.slice(0, C).sort((x, y) => y - x), merc: c.slice(C).reduce((x, y) => x + y, 0), taken: count.taken, coins: S.coins.slice(0, P), sold: 8 - S.supply,
      free: S.owner.filter((x, t) => x < 0 && TAX[t]).length, orders: count.orders, bids: count.bids, battles: count.battles, throws: count.throws, siege: S.army.reduce((n, a) => n + (a ? a[3] : 0), 0) });
    const main = (s) => (o.coronation ? glory[s] : c[s]);
    const gap = r.length > 1 ? main(r[0]) - main(r[1]) : 99;
    const reached = !o.coronation && (c[r[0]] >= target() || (o.lead && round % o.lead[0] === 0 && gap >= o.lead[1]));
    if (reached || r.length < 2 || round >= o.cap) return { round, reached: !!reached || r.length < 2, winner: r[0], gap, struck: struck.slice(0, P), fought: fought.slice(0, P), history, log, boards, out: out.filter(Boolean).length, sold: 8 - S.supply, ...count };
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

// Regents fill the table up to `seats` kingdoms, under the two coronations.
export const LEVEL = { easy: 0, normal: 1, hard: 2 };
export const deck = (crowns) => [...Array(crowns).fill("crown"), ...Array(3 - crowns).fill("troops"), "march", "march", "roads", "roads", "storm"];
const regents = (games, players) => {
  const pct = (x) => `${Math.round(100 * x)}%`;
  const line = (name, opt) => {
    const g = Array.from({ length: games }, (_, i) => play({ players, ...CORONATION, ...opt }, i + 1));
    console.log(`${players}P ${name}`.padEnd(34), [opt.regents ? pct(mean(g, (x) => x.winner >= players)) + ` (even ${pct(opt.regents / (players + opt.regents))})` : "-", mean(g, (x) => x.taken).toFixed(1), mean(g, (x) => x.battles).toFixed(1), pct(mean(g, (x) => x.gap === 0)), pct(mean(g, (x) => x.history[3] === x.winner))].join(" | "));
  };
  if (players === 1) console.log("a Regent wins | cities taken | battles | tied | leader after round 4 wins");
  if (players < 4) for (const [name, n] of Object.entries(LEVEL)) line(`+ Regents to 4, ${name}`, { regents: 4 - players, regent: { deck: deck(n) } });
  if (players < 4) line("+ Regents to 4, new players", { regents: 4 - players, novices: players });
  line("+ Regents to 5, normal", { regents: 5 - players });
  if (players === 1) return;
  const cycle = players === 3 ? { mercenaries: "cycle" } : {};
  line(players < 4 ? "with mercenaries" : "alone", cycle);
  line("with 3 neutral footmen per city", { ...cycle, garrison: 3 });
  line("with 2 neutral footmen per city", { ...cycle, garrison: 2 });
};

// solo.typ: the free cities rules with Regents from COURT in the empty seats.
export const FREE = { mercenaries: "none", guards: true, coronation: 0, cap: 6, spare: 2, trophy: true, draft: "deal", start: "4/1/1/0", gift: "0/0/0/1", cover: "stay", absorb: true, backing: 1, front: "5/3", edge: 0.93, barrage: "either" };
export const LEVELS = { easy: { price: 99 }, normal: {}, hard: { price: 10 }, cruel: { price: 10, extra: 2 } };
const solo = (games, players, only) => {
  const pct = (x) => `${Math.round(100 * x)}%`;
  const line = (name, opt) => {
    const g = Array.from({ length: games }, (_, i) => play({ players, regents: 3 - players, target: 9, ...FREE, court: "random", ...opt }, i + 1));
    console.log(`${players}P ${name}`.padEnd(26), [pct(mean(g, (x) => x.winner < players)), mean(g, (x) => x.round).toFixed(1), mean(g, (x) => x.battles).toFixed(1), mean(g, (x) => x.rival).toFixed(1), pct(mean(g, (x) => x.gap === 0)), pct(mean(g, (x) => !x.reached)), mean(g, (x) => x.sold).toFixed(1)].join(" | "));
  };
  if (!only || only === "levels") for (const [name, courtly] of Object.entries(LEVELS)) line(name, { courtly });
  if (!only || only === "rulers") for (const name of Object.keys(RULERS)) line(`two of ${name}`, { court: name });
};

// Try any mix of RULES against the printed house rules:
const trial = (players, games, changes) => {
  const opt = Object.fromEntries(changes.map((x) => {
    const [k, v] = x.split("=");
    assert.ok(k in RULES, `unknown rule ${k}, pick from ${Object.keys(RULES).join(" ")}`);
    return [k, v === undefined ? true : Number.isNaN(Number(v)) ? (v === "true" ? true : v === "false" ? false : v) : Number(v)];
  }));
  const base = { players, ...CORONATION, ...(players === 3 ? { mercenaries: "cycle" } : {}) };
  const pct = (x) => `${Math.round(100 * x)}%`;
  console.log(`${players} players, ${games} games a row\nrounds | battles | rolls a battle | cities taken | attacker wins | rival cities taken | raids | tied | leader halfway wins | better player's share of wins (even is 1)`);
  for (const [name, o] of [["now", base], [changes.join(" ") || "same", { ...base, ...opt }]]) {
    const g = Array.from({ length: games }, (_, i) => play(o, i + 1));
    const skill = Array.from({ length: games }, (_, i) => play({ ...o, noise: [0.1, 1.5, 1.5, 1.5] }, i + 9001));
    const m = (f) => mean(g, f);
    console.log([m((x) => x.round).toFixed(1), m((x) => x.battles).toFixed(1), (m((x) => x.throws) / m((x) => x.battles)).toFixed(1), m((x) => x.taken).toFixed(1), pct(m((x) => x.attackWins) / m((x) => x.battles)), m((x) => x.rival).toFixed(1), m((x) => x.raids).toFixed(1), pct(m((x) => x.gap === 0)), pct(m((x) => x.history[Math.ceil(o.cap / 2) - 1] === x.winner)), (mean(skill, (x) => x.winner === 0) * players).toFixed(2)].join(" | "), " ", name);
  }
};

// The most ordinary board out of many games, for the test kit.
const CITY = { England: "London", France: "Paris", Leon: "Madrid", Saxony: "Berlin", Rome: "Rome", Sweden: "Stockholm", Rusland: "Kiev", Turkey: "Constantinople" };
const snapshots = (games = 300) => {
  const list = [];
  for (const players of [3, 4]) for (const after of [2, 6]) {
    const boards = Array.from({ length: games }, (_, i) => play({ players, ...CORONATION, ...(players === 3 ? { mercenaries: "cycle" } : {}), snap: [after] }, i + 1).boards[0]).filter((b) => b && !b.out);
    const shape = (b) => {
      const by = [...Array(players).keys()].sort((x, y) => b.score[y] + 2 * b.crowns[y] - b.score[x] - 2 * b.crowns[x]);
      const men = by.map((s) => b.land.filter((t) => t.seat === s).reduce((n, t) => n + size(t.army), 0));
      return [...by.map((s) => b.score[s] + 2 * b.crowns[s]), ...by.map((s) => b.coins[s] / 3), ...men.map((x) => x / 4), b.land.length / 3];
    };
    const all = boards.map(shape), avg = all[0].map((_, i) => mean(all, (x) => x[i]));
    const best = boards.map((b, i) => [all[i].reduce((n, x, k) => n + (x - avg[k]) ** 2, 0), b]).sort((a, b) => a[0] - b[0])[0][1];
    list.push({ players, start: after + 1, ...best });
  }
  return { places: NAMES.map((name) => ({ name, city: CITY[name] ?? null, tax: TAX[id[name]], links: [...MAP[name]].filter((x) => x > name) })), boards: list };
};

const isMain = process.argv[1] === fileURLToPath(import.meta.url);
if (isMain && process.argv[2] === "try") trial(+process.argv[3], +process.argv[4], process.argv.slice(5));
else if (isMain && process.argv[2] === "snapshots") console.log(JSON.stringify(snapshots(), null, 1));
else if (isMain && process.argv[3] === "solo") {
  console.log("people win | rounds | battles | cities taken from a kingdom | level on crowns | went to round 6 | crown cards sold");
  solo(+process.argv[2], +(process.argv[4] ?? 1), process.argv[5]);
} else if (isMain && process.argv[3] === "regents") {
  const [, me, games, , players] = process.argv;
  if (players) regents(+games, +players);
  else for (const n of [1, 2, 3, 4]) spawn(process.execPath, [me, games, "regents", n], { stdio: "inherit" });
} else if (isMain) {
  const [games = 100, players] = process.argv.slice(2).map(Number);
  if (players) report(players, games);
  else for (const n of [4, 3, 2]) spawn(process.execPath, [process.argv[1], games, n], { stdio: "inherit" });
}
