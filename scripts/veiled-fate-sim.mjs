// Simulates whole games of Veiled Fate, with or without Hadria and the Servants.
//   node scripts/veiled-fate-sim.mjs [games]                     every player count, base game
//   node scripts/veiled-fate-sim.mjs try [players] [games] hadria servants costs=new
//   node scripts/veiled-fate-sim.mjs solo [games] [rivals]       the Rivals of rivals.typ, against other settings
//   node scripts/veiled-fate-sim.mjs celestials [games]          how often each role's goal comes true
//   node scripts/veiled-fate-sim.mjs demo                        replays the scripted demo in practice.typ
//   node scripts/veiled-fate-sim.mjs snapshots > teaches/veiled-fate/snapshots.json
// `try` compares any RULES below with the printed game. Compare rows. Don't read a
// row as a forecast: players here are bots that plan one turn, guess identities
// from what they see, and hide a little.
//
// Read from official pages: rules, power costs, and 5 quests. Read from review
// photos: 10 more quests, 8 of 10 City cards, 11 of 12 Age cards (sources.md).
// Assumed, because no source gives it: the mix of the 96 Fate cards (DECK), and the
// other 21 quests, which are stood in for by the known ones with sides swapped.
// Left out: Omniscience, the Vote of Favor and Prophecy cards, and table talk.
import assert from "node:assert/strict";
import { spawn } from "node:child_process";
import { fileURLToPath } from "node:url";

export const DEMIS = ["Belan", "Naka", "Isabel", "Pentha", "Agamar", "Klar", "Saghari", "Aponi", "Namari"];
export const COLORS = ["teal", "yellow", "pink", "red", "purple", "black", "orange", "blue", "green"];
const CLASS = ["owl", "owl", "owl", "bull", "bull", "bull", "jaguar", "jaguar", "jaguar"];
export const PLACES = ["Coast", "Forest", "Canyons", "Desert", "Volcano", "Mountains", "City", "Abyss", "Pools"];
const CITY = 6, ABYSS = 7, POOLS = 8;

// An effect is Renown, "S" for smite, or [feather, scorpion] for a coin flip.
const one = (f, s, req) => [{ f, s, req }];
const pair = (e, a, b) => [{ f: e, s: 0, req: a, side: "f" }, { f: 0, s: e, req: b, side: "s" }]; // two slots, one reward
const quest = (name, extra, arrows, ...rows) => ({ name, extra, arrows, slots: rows.flat() });
export const QUESTS = [
  quest("Close the Rift", 2, false, one(-1, 2, "owl"), one(2, -2, "bull"), one([1, "S"], 1, "jaguar")),
  quest("Treaty Negotiation", 0, true, one(-1, 2), one(1, -1), one("S", 1)),
  quest("Eruption", 1, false, one([1, -1], 1), one(["S", -1], 2, "green"), one(2, -1)),
  quest("Abomination", 0, false, one([1, -1], [1, -1]), pair(1), one(-1, 1), one(1, "S")), // slot limits hidden by pieces in the picture
  quest("Ghosts of the Past", 1, false, one(-1, 2, "owl"), one(1, 0, "bull"), one("S", 1)),
  quest("Council of the Wise", 1, true, one(-1, 1), one(1, "S"), pair(1)),
  quest("Chimera's Nest", 1, false, one(1, [1, "S"]), one(2, ["S", -1], "blue"), one(-1, 2)),
  quest("Debate the Aristocracy", 0, true, one(0, 1), one(2, -1), one(1, "S"), one(-1, 2)),
  quest("Death from Above", 1, false, pair([1, -1]), one([1, -1], [1, -1])),
  quest("Discover Old Magic", 1, false, one(1, 0), one(2, -1, "jaguar"), one(-1, 2, "bull"), one("S", 1)),
  quest("Vow of Silence", 2, false, pair(1), one(["S", -1], ["S", -1])),
  quest("Eradicate the Drakes", 2, true, one(1, "S"), one(2, -1), one(-1, 2), one(0, 1)),
  quest("Flames of the Abyss", 1, true, one(1, "S"), one(["S", -1], 1), pair([1, -1])),
  quest("Destroy the Daemon", 1, false, one(1, [1, -1]), one(0, 1, "jaguar"), one(2, -1)),
  quest("Fast of Ravens", 1, false, pair(1, "owl", "jaguar"), one(1, ["S", -1]), one(-1, 1)),
];
const swap = { f: "s", s: "f" };
const mirror = (q) => ({ ...q, name: q.name + " (swapped)", slots: q.slots.map((x) => ({ req: x.req, f: x.s, s: x.f, ...(x.side && { side: swap[x.side] }) })) });
const POOL = [...QUESTS, ...QUESTS.map(mirror)];

// City slots: "+" draws a card, a number is Renown, "S" smites, 0 is blank.
const CITIES = [
  { name: "Altar", altar: true, slots: [0, "+", [0, "S"], "+", 1, "+"] },
  { name: "Altar", altar: true, slots: [0, "+", "S", "+", [1, -1], "+"] },
  { name: "Altar", altar: true, slots: [0, "+", [0, "S"], "+", -1, "+"] },
  { name: "Prime Directive", slots: [0, "+", "S", "+", 0, "+"] },
  { name: "Upheaval", slots: [-1, "+", "S", "+", [1, -1], "+"] },
  { name: "Call for Heroes", slots: [0, "+", 0, "+", 0, "+"] },
  { name: "Hex", slots: [0, "+", 1, "+", 0, "+"] },
  { name: "Machinations", slots: [0, "+", 0, "+", [0, "S"], "+"] },
];
const AGES = [
  ["Chaos", "Natural Order", "Sleight of Hand", "Arbiter"],
  ["Revelation", "Census", "Cataclysm", "Decree"],
  ["Omnipotence", "Defend Borders", "Judgement"],
];
const THREE_UP = new Set(["Sleight of Hand", "Arbiter", "Decree", "Judgement"]);

// Fate cards: feather, scorpion, double feather, double scorpion, +2
const NET = [1, -1, 2, -2, 0];
export const DECK = [32, 32, 10, 10, 12];
const COSTS = { old: { portal: 3, swap: 3, smite: 2, influence: 1 }, new: { portal: 3, swap: 2, smite: 2, influence: 0 } };
const FAVORS = ["influence", "omniscience", "smite", "portal", "swap"];
const CORRUPTION = { influence: 0, omniscience: 1, smite: 2, portal: 3, swap: 2 };

export const RULES = {
  players: 4,
  ages: 3, // 1 or 2 for a short game: the last Ages of the three are played
  hadria: false,
  servants: false,
  costs: "old", // "new": the rebalanced God Powers that come with Tribunal
  deck: DECK,
  quests: null, // quests per Age, official: 3, 4, 4, 5, 6 for 2, 3, 4, 5, 6 or more
  draw: 5, // cards at the start of each Age
  head: 0, // Renown every player's Demi starts with
  early: true, // past 12 Renown ends the game (base game only)
  open: false, // identities known to all
  real: false, // only quests read from pictures, so a board can be laid out from the box
  noise: 0.12, // how badly players judge a move
  hide: 0.25, // how much players dislike showing their Demi
  rivals: 0, // card-driven opponents (rivals.typ). Player 0 is the person
  suspicion: 3, // turns in a row on your own Demi before a Rival smites it
  rivalEnd: 0, // Renown each Rival adds at the reveal: the difficulty
  rivalDraw: 5,
  rivalSmite: false, // "leader": strike the Demi in front. "suspicion": strike yours after `suspicion` turns.
  rivalStrike: 5, // a Rival needs this many cards to strike the leader
  naive: false, // the person ignores Suspicion
};

const rngFrom = (seed) => () => {
  seed = (seed + 0x6d2b79f5) | 0;
  let t = Math.imul(seed ^ (seed >>> 15), 1 | seed);
  t = (t + Math.imul(t ^ (t >>> 7), 61 | t)) ^ t;
  return ((t ^ (t >>> 14)) >>> 0) / 4294967296;
};
const sum = (a) => a.reduce((x, y) => x + y, 0);
const SMITE = -0.6;
const ev = (e) => (e === "S" ? SMITE : Array.isArray(e) ? (ev(e[0]) + ev(e[1])) / 2 : typeof e === "number" ? e : 0);
for (const q of POOL) for (const x of q.slots) (x.ef = ev(x.f)), (x.es = ev(x.s));
const near = (r, gone) => (r === CITY ? [0, 1, 2, 3, 4, 5].filter((x) => x !== gone) : r === ABYSS ? [POOLS] : r === POOLS ? [CITY] : [CITY, (r + 1) % 6, (r + 5) % 6].filter((x) => x !== gone));
const fits = (slot, d) => !slot.req || slot.req === CLASS[d] || slot.req === COLORS[d];
// The slots a Demi may take on a quest by moving.
export const legalSlots = (q, d) => {
  const open = q.card.slots.map((_, i) => i).filter((i) => q.fill[i] < 0);
  if (!open.length) return [];
  if (q.card.arrows) return fits(q.card.slots[open[0]], d) ? [open[0]] : [];
  const own = open.find((i) => q.card.slots[i].req === COLORS[d]);
  return own !== undefined ? [own] : open.filter((i) => fits(q.card.slots[i], d));
};
const copyQ = (q) => q && { ...q, fill: [...q.fill], votes: q.votes };
const copy = (S) => ({ ...S, loc: [...S.loc], on: [...S.on], Q: S.Q.map(copyQ), hands: S.hands, servants: S.servants });
const chance = (net, unknown) => 1 / (1 + Math.exp((-1.7 * net) / Math.sqrt(1.7 * unknown + 0.05)));

export function play(options = {}, seed = 1, script = null) {
  const o = { ...RULES, ...options };
  const rnd = rngFrom(seed);
  const pick = (list) => list[Math.floor(rnd() * list.length)];
  const shuffle = (list) => {
    const a = [...list];
    for (let i = a.length - 1; i > 0; i--) {
      const j = Math.floor(rnd() * (i + 1));
      [a[i], a[j]] = [a[j], a[i]];
    }
    return a;
  };
  const expansion = o.hadria || o.servants;
  const N = o.rivals ? 1 + o.rivals : o.players;
  const cost = COSTS[expansion ? "new" : o.costs];
  const isRival = (p) => o.rivals > 0 && p > 0;
  const boardSize = o.quests ?? (N === 2 ? 3 : N <= 4 ? 4 : N === 5 ? 5 : 6);
  const stats = { turns: 0, actions: 0, moves: 0, powers: 0, portal: 0, smite: 0, swap: 0, influence: 0, command: 0, favor: 0, done: 0, dealt: 0, tie: 0, flips: 0, restTurn: [], leaders: [], smitten: 0, renown: [] };

  // Fate deck
  let pile = shuffle(o.deck.flatMap((n, i) => Array(n).fill(i))), trash = [];
  const total = pile.length;
  const draw = () => {
    if (!pile.length) (pile = shuffle(trash)), (trash = []);
    return pile.pop();
  };

  // Identities. With teams, two players share a Demi.
  const demis = shuffle([0, 1, 2, 3, 4, 5, 6, 7, 8]);
  let owner;
  if (N >= 6 && !o.rivals) {
    const pairs = demis.slice(0, N === 8 ? 4 : 3);
    owner = shuffle([...pairs, ...pairs, ...(N === 7 ? [demis[3]] : [])]);
  } else owner = demis.slice(0, N);
  const loner = N === 7 && !o.rivals ? owner.findIndex((d, i) => owner.indexOf(d) === i && owner.lastIndexOf(d) === i) : -1;
  // A Rival's pile: its own Demi twice, and decoys once each.
  const decoys = shuffle(demis.slice(N));
  const rivalPile = owner.map((d, p) => (isRival(p) ? [d, d, ...(o.rivals <= 2 ? decoys.slice((p - 1) * 3, p * 3) : p === 3 ? decoys.slice(4).concat(decoys[0]).slice(0, 2) : decoys.slice((p - 1) * 2, p * 2))] : null));
  let whisper = rivalPile.map((x) => x && shuffle(x));
  const seen = rivalPile.map((x) => x && []); // flips, one list per Age
  let suspicion = 0;

  const renown = Array(9).fill(0), stamp = shuffle([0, 1, 2, 3, 4, 5, 6, 7, 8]);
  let hi = 100, lo = -100, over = false;
  for (const [p, d] of owner.entries()) renown[d] = isRival(p) ? 0 : o.head;
  const ahead = (a, b) => renown[b] - renown[a] || stamp[b] - stamp[a];
  const S = { loc: Array(9).fill(CITY), on: Array(9).fill(-1), Q: Array(6).fill(null), hands: Array.from({ length: N }, () => [0, 0, 0, 0, 0]), servants: o.servants ? { invictus: 0, vesper: 2, penance: 4 } : null, gone: -1 };
  const H = { loc: ABYSS, renown: 1 };
  let favorDeck = o.hadria ? shuffle(FAVORS.flatMap((f) => Array(N >= 6 ? 3 : 2).fill(f))) : [];
  let display = favorDeck.splice(0, 2);
  const favors = Array.from({ length: N }, () => []), corruption = Array(N).fill(0);
  let city = null, token = 0, cityDeck = [], age = 0, ageCard = null, first = Math.floor(rnd() * N), omni = [];
  const rested = Array(N).fill(false);
  const score = Array.from({ length: N }, () => Array(9).fill(0)); // public evidence: who has been helping whom

  const count = (p) => sum(S.hands[p]);
  const gain = (p, n = 1) => {
    for (; n > 0 && count(p) < 8; n--) S.hands[p][draw()]++;
  };
  const shift = (d, n) => {
    if (!n || over) return;
    if (n < 0 && renown[d] === 0) return void (stamp[d] = lo--);
    renown[d] = Math.max(0, renown[d] + n);
    if (renown[d] > 12) {
      if (o.early && !expansion) over = true;
      else renown[d] = 12;
    }
    stamp[d] = hi++;
  };
  const follow = (from, to) => { if (o.hadria && H.loc === from && from !== to) H.loc = to; };
  const smite = (d, times = 1) => {
    const from = S.loc[d];
    if (S.on[d] >= 0) (S.Q[from].fill[S.on[d]] = -1), (S.on[d] = -1);
    S.loc[d] = ABYSS;
    stamp[d] = lo--;
    stats.smitten++;
    if (o.hadria) H.renown = Math.min(12, H.renown + times);
    follow(from, ABYSS);
  };
  const flip = () => (stats.flips++, rnd() < 0.5);
  const apply = (d, e, times = 1) => {
    if (Array.isArray(e)) e = flip() ? e[0] : e[1];
    if (e === "S") smite(d, times);
    else if (e) shift(d, e * times);
  };

  // What each Demi can expect, seen by player p, or by a bystander for p = -1.
  const outlook = (T, p) => {
    const R = renown.map((x, d) => x + (T.loc[d] === ABYSS ? SMITE : T.loc[d] === POOLS ? -0.25 : T.on[d] >= 0 ? 0 : T.loc[d] === CITY ? 0.12 : 0.05));
    for (let r = 0; r < 6; r++) {
      const q = T.Q[r];
      if (!q) continue;
      let filled = 0, net = 0, unknown = q.card.extra;
      for (const d of q.fill) d >= 0 ? filled++ : unknown++;
      if (!filled) continue;
      for (const v of q.votes) v.by === p || v.open ? (net += v.side ? v.side * Math.max(1, Math.abs(NET[v.card])) : NET[v.card]) : unknown++;
      if (T.servants) net += (T.servants.vesper === r ? 2 : 0) - (T.servants.penance === r ? 2 : 0);
      const c = p < 0 ? 0.5 : chance(net, unknown);
      const likely = filled === q.fill.length ? 1 : 0.45 + (0.4 * filled) / q.fill.length;
      const twice = T.servants?.invictus === r ? 2 : 1;
      for (let i = 0; i < q.fill.length; i++) {
        const d = q.fill[i];
        if (d >= 0) R[d] += likely * twice * (c * q.card.slots[i].ef + (1 - c) * q.card.slots[i].es);
      }
    }
    // Where a Demi stands when the Age card resolves.
    if (ageCard === "Defend Borders") for (let d = 0; d < 9; d++) R[d] += T.loc[d] < 6 ? 0.8 : 0.25;
    if (ageCard === "Omnipotence") for (let d = 0; d < 9; d++) R[d] += T.loc[d] === ABYSS || T.loc[d] === CITY ? 0.8 : T.loc[d] === POOLS ? 0.4 : 0;
    return R;
  };
  // How likely player q owns each Demi, from public evidence.
  const belief = (q, me) => {
    if (o.open) return DEMIS.map((_, d) => (d === owner[q] ? 1 : 0));
    let w;
    if (isRival(q)) {
      w = DEMIS.map((_, c) => {
        if (c === owner[0]) return 0;
        const size = rivalPile[q].length - 2, others = new Set();
        let ways = 1;
        for (const flips of seen[q]) {
          for (const d of new Set(flips)) {
            const k = flips.filter((x) => x === d).length;
            if (d === c) ways *= k === 2 ? 2 : 2;
            else if (k > 1) return 0;
            else others.add(d);
          }
        }
        for (let i = 0; i < others.size; i++) ways *= Math.max(0, size - i) / (7 - i);
        return ways;
      });
    } else w = score[q].map((x, d) => (me >= 0 && d === owner[me] && N < 6 ? 0 : Math.exp(1.1 * Math.max(-3, Math.min(6, x)))));
    const t = sum(w) || 1;
    return w.map((x) => x / t);
  };
  const threats = (p) => {
    const safe = Array(9).fill(1);
    for (let q = 0; q < N; q++) if (q !== p) belief(q, p).forEach((x, d) => (safe[d] *= 1 - x));
    return safe.map((x, d) => (d === owner[p] ? 0 : 1 - x));
  };
  // Being just behind Hadria is worth the most, and more so as the end nears.
  const bend = (x) => (o.hadria && x > H.renown + 0.5 ? H.renown + 0.5 - (x - H.renown - 0.5) * [0.1, 0.6, 1.6][age - 1] : x);
  const value = (T, p, threat, cards, R = outlook(T, p)) => {
    const m = owner[p];
    let rival = 0.05;
    for (let d = 0; d < 9; d++) if (threat[d]) rival += threat[d] * Math.exp(0.9 * bend(R[d] + (p === 0 ? o.rivalEnd : 0)));
    const keep = age === 3 ? 0.1 : 0.16;
    return bend(R[m]) - Math.log(rival) / 0.9 + (keep * cards + (cards > 0 ? 0.25 : 0));
  };

  const place = (T, d, to, slot = -1) => {
    const from = T.loc[d];
    if (T.on[d] >= 0) T.Q[from].fill[T.on[d]] = -1;
    T.loc[d] = to;
    T.on[d] = slot;
    if (slot >= 0) T.Q[to].fill[slot] = d;
    return from;
  };
  const cityBonus = () => (city && token < 6 ? city.slots[token] : 0);

  // Every action worth a look: {kind, d, to, slot, card, cost, gain}
  const options1 = (T, p, hand, last, threat) => {
    const out = [], n = sum(hand), m = owner[p];
    const kinds = [0, 1, 2, 3, 4].filter((c) => hand[c]);
    const noMarch = city?.name === "Upheaval", hex = city?.name === "Hex";
    const ontoQuests = (d, r, kind, price) => {
      const q = T.Q[r];
      if (!q || r === T.gone) return;
      const slots = kind === "portal" ? q.fill.map((x, i) => (x < 0 ? i : -1)).filter((i) => i >= 0) : legalSlots(q, d);
      for (const slot of slots) for (const card of kind === "portal" && n === price ? [-1] : kinds) out.push({ kind, d, to: r, slot, card, cost: price + (card >= 0 ? 1 : 0), gain: 0 });
    };
    for (let d = 0; d < 9; d++) {
      if (T.on[d] >= 0) continue;
      const at = T.loc[d];
      for (const to of near(at, T.gone)) {
        if (noMarch && at < 6 && to < 6) continue;
        const bonus = to === CITY && cityBonus() === "+" ? 1 : 0;
        out.push({ kind: "move", d, to, slot: -1, card: -1, cost: 0, gain: at === ABYSS && !display.length ? 1 : bonus, favor: at === ABYSS && display.length > 0, refresh: at === POOLS && n > 0 });
        if (to < 6 && at < ABYSS) ontoQuests(d, to, "move", 0);
      }
      if (at < 6) ontoQuests(d, at, "move", 0);
    }
    const power = (name, price, favor) => {
      if (!favor && (hex || n < price)) return;
      if (hex) return; // most players read Hex as stopping Favors too
      if (name === "smite") {
        for (let d = 0; d < 9; d++) if (T.loc[d] !== ABYSS && (threat[d] > 0.3 || (o.hadria && d !== m && T.loc[d] !== CITY))) out.push({ kind: "smite", d, to: ABYSS, slot: -1, card: -1, cost: price, gain: 0, favor });
      } else if (name === "portal") {
        for (let r = 0; r < 6; r++) if (favor ? n > 0 : true) {
          const before = out.length;
          ontoQuests(m, r, "portal", price);
          for (let i = before; i < out.length; i++) out[i].favor = favor;
        }
      } else if (name === "swap") {
        for (let r = 0; r < 6; r++) {
          const q = T.Q[r];
          if (!q || !q.fill.includes(-1)) continue;
          for (let a = 0; a < q.fill.length; a++) for (let b = a + 1; b < q.fill.length; b++) if (q.fill[a] >= 0 && q.fill[b] >= 0) out.push({ kind: "swap", r, a, b, d: q.fill[a], cost: price, gain: 0, card: -1, favor });
        }
      }
    };
    for (const name of ["smite", "portal", "swap"]) power(name, cost[name], false);
    if (last?.voted >= 0 && !hex && n >= 1 + cost.influence) for (const card of kinds) out.push({ kind: "influence", r: last.voted, card, cost: cost.influence + 1, gain: 0 });
    if (T.servants) for (const s of ["invictus", "vesper", "penance"]) for (const step of [1, 5]) {
      let r = (T.servants[s] + step) % 6;
      while (Object.values(T.servants).includes(r) && r !== T.servants[s]) r = (r + step) % 6;
      if (r !== T.gone) out.push({ kind: "command", s, r, cost: 0, gain: 0, card: -1 });
    }
    return { out, power };
  };
  const imagine = (T, a, p) => {
    const X = copy(T);
    if (a.kind === "influence") X.Q[a.r].votes = [...X.Q[a.r].votes, { card: a.card, by: p }];
    else if (a.kind === "command") X.servants = { ...X.servants, [a.s]: a.r };
    else if (a.kind === "swap") {
      const f = X.Q[a.r].fill, [x, y] = [f[a.a], f[a.b]];
      (f[a.a] = y), (f[a.b] = x), (X.on[x] = a.b), (X.on[y] = a.a);
    } else {
      place(X, a.d, a.to, a.slot);
      if (a.card >= 0) X.Q[a.to].votes = [...X.Q[a.to].votes, { card: a.card, by: p }];
    }
    return X;
  };
  const minus = (hand, a) => {
    const h = [...hand];
    if (a.card >= 0) h[a.card]--;
    return h;
  };
  // Pay with the cards that match the player's needs least: here, just the commonest.
  const pay = (hand, n) => {
    const gone = [];
    for (; n > 0; n--) {
      const c = [4, 0, 1, 2, 3].reduce((b, x) => (hand[x] > hand[b] ? x : b), hand.findIndex((x) => x > 0));
      hand[c]--;
      gone.push(c);
    }
    return gone;
  };

  // Pick a turn: up to two actions, or null to Rest.
  const plan = (p, used, last) => {
    const threat = threats(p), hand = S.hands[p], n = count(p);
    const eye = outlook(S, -1), mean = (R) => sum(R) / 9;
    const judge = (X, cards, a) => {
      let v = value(X, p, threat, cards);
      if (o.hide && !o.open && a.kind !== "command") {
        const after = outlook(X, -1);
        v -= o.hide * Math.max(0, after[owner[p]] - eye[owner[p]] - (mean(after) - mean(eye)));
      }
      if (o.rivals && !o.naive && o.rivalSmite === "suspicion" && a.d === owner[p] && suspicion >= o.suspicion - 1) v -= 0.6;
      if (a.favor && a.kind !== "move") v -= 0.12 * CORRUPTION[a.kind];
      else if (a.favor) v += 0.3;
      if (a.to === CITY && a.kind === "move") {
        const e = cityBonus();
        if (e !== "+" && e) v += (a.d === owner[p] ? 1 : -threat[a.d] * 0.7) * ev(e);
      }
      return v;
    };
    const base = value(S, p, threat, n);
    const tell = (x) => x + o.noise * (rnd() + rnd() + rnd() - 1.5);
    const { out } = options1(S, p, hand, last, threat);
    const scored = [];
    for (const a of out) {
      const cards = n - a.cost + a.gain;
      if (cards < 0) continue;
      scored.push({ a, v: judge(imagine(S, a, p), Math.min(8, cards), a), cards });
    }
    scored.sort((x, y) => y.v - x.v);
    let best = { v: tell(base - (used ? 0 : rested.some(Boolean) ? 0.12 : 0)), plan: [] };
    for (const { a, v, cards } of scored.slice(0, 40)) {
      const keepsPlaying = a.cost || a.gain || a.favor || a.refresh;
      const x = tell(v - (keepsPlaying || used ? 0 : 0.25));
      if (x > best.v) best = { v: x, plan: [a] };
    }
    if (!used) {
      for (const { a, cards } of scored.slice(0, 7)) {
        if (cards <= 0) continue;
        const X = imagine(S, a, p), h = minus(hand, a);
        if (a.cost > (a.card >= 0 ? 1 : 0)) pay(h, a.cost - (a.card >= 0 ? 1 : 0));
        const lastVote = a.card >= 0 ? a.to : -1;
        const token0 = token;
        if (a.to === CITY) token++;
        const more = options1(X, p, h, { voted: lastVote }, threat).out;
        for (const b of more) {
          if (a.kind === "move" && b.kind === "move" && b.d === a.d && b.to === S.loc[a.d] && a.to !== CITY && b.to !== CITY) continue;
          const left = cards - b.cost + b.gain;
          if (left < 0) continue;
          let v = judge(imagine(X, b, p), Math.min(8, left), b);
          if (!(a.cost || a.gain || a.favor || a.refresh || b.cost || b.gain || b.favor || b.refresh)) v -= 0.25;
          v = v + o.noise * (rnd() + rnd() + rnd() - 1.5);
          if (v > best.v) best = { v, plan: [a, b] };
        }
        token = token0;
      }
    }
    return best.plan;
  };

  const vote = (p, r, card, side = 0) => {
    S.hands[p][card]--;
    S.Q[r].votes = [...S.Q[r].votes, { card, by: p, side }];
  };
  const wants = (p, T, r) => { // which side of a quest suits player p: more than 0 is feathers
    const threat = threats(p), q = T.Q[r];
    let w = 0;
    for (let i = 0; i < q.fill.length; i++) {
      const d = q.fill[i];
      if (d >= 0) w += (d === owner[p] ? 1 : -0.6 * threat[d]) * (q.card.slots[i].ef - q.card.slots[i].es);
    }
    return w;
  };
  const cardFor = (p, w) => {
    const order = w > 0.05 ? [2, 0, 4, 1, 3] : w < -0.05 ? [3, 1, 4, 0, 2] : [4, 0, 1, 2, 3];
    return order.find((c) => S.hands[p][c] > 0);
  };
  const tally = (votes) => {
    let net = 0;
    const open = [...votes];
    while (open.length) {
      const v = open.pop();
      if (v.card === 4) {
        const two = [draw(), draw()];
        for (const c of two) open.push({ card: c, side: v.side, drawn: true });
        trash.push(4);
        continue;
      }
      net += v.side ? v.side * Math.abs(NET[v.card]) : NET[v.card];
      trash.push(v.card);
    }
    return net;
  };
  const settle = (r) => {
    const q = S.Q[r];
    if (!q || q.fill.includes(-1)) return;
    // Hadria loses Renown as soon as the last slot fills.
    if (o.hadria && H.loc === r) H.renown = Math.max(0, H.renown - (S.servants?.invictus === r ? 2 : 1));
    const active = q.by;
    const helpers = shuffle(Array.from({ length: N }, (_, i) => i).filter((i) => i !== active)).slice(0, q.card.extra);
    if (N === 2 || o.rivals) for (let i = 0; i < q.card.extra; i++) q.votes = [...q.votes, { card: draw(), by: -1 }];
    else for (const h of helpers) {
      if (!count(h)) S.hands[h][draw()]++, vote(h, r, cardFor(h, wants(h, S, r)));
      else vote(h, r, cardFor(h, wants(h, S, r))), gain(h);
    }
    let net = tally(q.votes);
    if (S.servants) net += (S.servants.vesper === r ? 2 : 0) - (S.servants.penance === r ? 2 : 0);
    if (!net) (stats.tie++), (net = flip() ? 1 : -1);
    const twice = S.servants?.invictus === r ? 2 : 1;
    const riders = [...q.fill];
    S.Q[r] = null;
    for (const d of riders) S.on[d] = -1;
    riders.forEach((d, i) => { if (!over) apply(d, net > 0 ? q.card.slots[i].f : q.card.slots[i].s, twice); });
    stats.done++;
    return net;
  };
  const enterCity = (d, p) => {
    if (!city || token >= 6) return;
    const e = city.slots[token++];
    if (e === "+") gain(p);
    else apply(d, e);
    if (city.name === "Call for Heroes" && !city.paid) {
      for (const c of ["owl", "bull", "jaguar"]) {
        const set = [0, 1, 2, 3, 4, 5, 6, 7, 8].filter((x) => CLASS[x] === c);
        if (CLASS[d] === c && !city.paid && set.every((x) => S.loc[x] === CITY)) (city.paid = true), set.sort(ahead).forEach((x) => shift(x, 1));
      }
    }
    if (city.name === "Machinations" && count(p) > 1) {
      const r = S.Q.findIndex((q) => q && q.fill.some((x) => x >= 0));
      if (r >= 0 && Math.abs(wants(p, S, r)) > 0.8 && !isRival(p)) vote(p, r, cardFor(p, wants(p, S, r)));
    }
    if (token === 6) {
      if (city.name === "Prime Directive") for (const x of [owner[p]]) if (S.loc[x] === ABYSS) place(S, x, CITY);
      city = null;
    }
  };
  // Do one action for real. Returns what it did to the player's hand.
  const act = (p, a, side = 0) => {
    const before = outlook(S, -1);
    let changed = a.cost > 0 || a.gain > 0 || !!a.favor || (a.refresh && count(p) > 0);
    stats.actions++;
    if (a.kind !== "move") stats[a.kind]++, a.kind !== "command" && stats.powers++;
    else stats.moves++;
    if (a.favor && a.kind !== "move") {
      favors[p].splice(favors[p].indexOf(a.kind), 1);
      corruption[p] += CORRUPTION[a.kind];
      stats.favor++;
    }
    const fee = a.favor && a.kind !== "move" ? 0 : a.cost - (a.card >= 0 ? 1 : 0);
    if (fee > 0) {
      if (a.card >= 0) S.hands[p][a.card]--; // hold back the voting card while paying
      const paid = pay(S.hands[p], fee);
      if (a.card >= 0) S.hands[p][a.card]++;
      if (ageCard === "Omnipotence") omni.push(...paid);
      else trash.push(...paid);
    }
    let done = -1;
    if (a.kind === "influence") vote(p, a.r, a.card, side);
    else if (a.kind === "command") S.servants = { ...S.servants, [a.s]: a.r };
    else if (a.kind === "swap") {
      const f = S.Q[a.r].fill, [x, y] = [f[a.a], f[a.b]];
      (f[a.a] = y), (f[a.b] = x), (S.on[x] = a.b), (S.on[y] = a.a);
    } else if (a.kind === "smite") smite(a.d);
    else {
      const from = place(S, a.d, a.to, a.slot);
      follow(from, a.to);
      if (a.slot >= 0) {
        S.Q[a.to].by = p;
        if (a.card >= 0) vote(p, a.to, a.card, side);
        done = a.to;
      }
      if (a.kind === "move" && from === ABYSS) {
        if (display.length && !isRival(p)) {
          favors[p].push(display.shift());
          if (favorDeck.length) display.push(favorDeck.pop());
        } else gain(p);
      }
      if (a.kind === "move" && from === POOLS && count(p) > 0) {
        const c = isRival(p) ? S.hands[p].findIndex((x) => x > 0) : [0, 1, 4, 2, 3].reduce((b, x) => (S.hands[p][x] > S.hands[p][b] ? x : b), S.hands[p].findIndex((x) => x > 0));
        S.hands[p][c]--;
        trash.push(c);
        gain(p);
        changed = true;
      }
      if (a.to === CITY) enterCity(a.d, p);
    }
    const after = outlook(S, -1), mean = (sum(after) - sum(before)) / 9;
    if (!isRival(p)) for (let d = 0; d < 9; d++) score[p][d] += after[d] - before[d] - mean;
    return { changed, voted: a.card >= 0 ? done : -1, full: done };
  };
  const rest = (p) => {
    if (rested[p]) return;
    if (!rested.some(Boolean)) first = p;
    rested[p] = true;
  };
  const finish = (r, p) => {
    const q = S.Q[r];
    if (r < 0 || !q || q.fill.includes(-1)) return false;
    q.by = p;
    settle(r);
    return true;
  };
  const allDone = () => S.Q.every((q) => !q);

  const personTurn = (p) => {
    let changed = false, acts = plan(p, 0, null);
    const mine = owner[p];
    let touched = false;
    // A Favor is a free extra action, taken before the others when it helps.
    if (o.hadria && favors[p].length && city?.name !== "Hex") {
      const threat = threats(p), base = value(S, p, threat, count(p));
      const { out, power } = options1(S, p, S.hands[p], null, threat);
      const from = out.length;
      for (const f of new Set(favors[p])) power(f, 0, true);
      let best = null, bv = base + 0.35;
      for (const a of out.slice(from)) {
        const X = imagine(S, a, p);
        const saved = H.renown;
        if (a.kind === "smite") H.renown++;
        const v = value(X, p, threat, count(p) - a.cost) - 0.12 * CORRUPTION[a.kind];
        H.renown = saved;
        if (v > bv) (bv = v), (best = a);
      }
      if (best && count(p) - best.cost > 0) {
        const res = act(p, best);
        finish(res.full, p);
        changed = true;
        if (over || allDone()) return;
        acts = plan(p, 0, null);
      }
    }
    if (!acts.length) return rest(p);
    let last = null;
    for (let i = 0; i < 2; i++) {
      const a = acts[i];
      if (!a) break;
      if (a.cost > count(p)) break;
      if (i === 1) { // the first action may have changed more than planned: a City smite, a new card
        const same = (b) => ["kind", "d", "to", "slot", "r", "a", "b", "s"].every((k) => a[k] === b[k]);
        const still = options1(S, p, S.hands[p], last, threats(p)).out.filter(same);
        if (!still.length) break;
        if (a.card >= 0 && !S.hands[p][a.card]) a.card = still[0].card;
        a.gain = still[0].gain;
      }
      const res = act(p, a);
      last = res;
      if (a.d === mine) touched = true;
      changed ||= res.changed;
      const next = acts[i + 1];
      const holds = next?.kind === "influence" && i === 0; // Influence comes before the quest resolves
      if (res.full >= 0 && !holds && finish(res.full, p) && i === 0 && !over && !allDone() && count(p)) acts = [a, ...plan(p, 1, null)].slice(0, 2);
      if (a.kind === "influence") finish(a.r, p);
      if (over || allDone()) break;
      if (!count(p)) break;
    }
    if (o.rivals && p === 0) suspicion = touched ? suspicion + 1 : Math.max(0, suspicion - 1);
    if (over) return;
    if (!changed || !count(p)) rest(p);
  };

  // The Rival of rivals.typ. It never looks at its hand: strength is luck, side is its ward's.
  const rivalTurn = (p) => {
    if (!whisper[p].length) return rest(p);
    const ward = whisper[p].pop();
    seen[p][seen[p].length - 1].push(ward);
    const you = owner[0];
    const blind = () => { // the top card of a hand nobody has looked at
      const cards = S.hands[p].flatMap((k, c) => Array(k).fill(c));
      return pick(cards);
    };
    let left = 2, changed = false;
    if (o.rivalSmite === "suspicion" && suspicion >= o.suspicion && count(p) >= 3 && S.loc[you] !== ABYSS) {
      act(p, { kind: "smite", d: you, to: ABYSS, slot: -1, card: -1, cost: 2, gain: 0 });
      suspicion = 0;
      left--;
      changed = true;
    }
    const front = DEMIS.map((_, d) => d).sort(ahead)[0];
    if (o.rivalSmite === "leader" && front !== ward && renown[front] > 0 && S.loc[front] !== ABYSS && count(p) >= o.rivalStrike) {
      act(p, { kind: "smite", d: front, to: ABYSS, slot: -1, card: -1, cost: 2, gain: 0 });
      left--;
      changed = true;
    }
    while (left-- > 0 && !over && !allDone()) {
      if (!count(p)) break;
      const at = S.loc[ward];
      if (S.on[ward] >= 0) break; // its ward is locked: the turn is over
      if (at === ABYSS || at === POOLS) {
        const res = act(p, { kind: "move", d: ward, to: at === ABYSS ? POOLS : CITY, slot: -1, card: -1, cost: 0, gain: at === ABYSS ? 1 : 0, refresh: at === POOLS });
        changed ||= res.changed;
        continue;
      }
      // The slot with the biggest printed reward, then the quest closest to full.
      let best = null;
      for (const r of [at, ...near(at, S.gone)]) {
        if (r > 5 || !S.Q[r] || (city?.name === "Upheaval" && at < 6 && r !== at)) continue;
        const q = S.Q[r];
        for (const slot of legalSlots(q, ward)) {
          const x = q.card.slots[slot], top = (e) => (Array.isArray(e) ? Math.max(...e.map((y) => (y === "S" ? -1 : y))) - 0.5 : e === "S" ? -1 : e);
          const f = top(x.f), s = top(x.s), v = 10 * Math.max(f, s) + q.fill.filter((y) => y >= 0).length / q.fill.length + rnd() * 0.01;
          if (!best || v > best.v) best = { v, r, slot, side: f >= s ? 1 : -1 };
        }
      }
      if (best) {
        const res = act(p, { kind: "move", d: ward, to: best.r, slot: best.slot, card: blind(), cost: 1, gain: 0 }, best.side);
        finish(res.full, p);
        changed = true;
        break; // placing its ward ends the turn
      }
      if (at === CITY) break;
      const res = act(p, { kind: "move", d: ward, to: CITY, slot: -1, card: -1, cost: 0, gain: cityBonus() === "+" ? 1 : 0 });
      changed ||= res.changed;
    }
    if (over) return;
    // A Rival never Rests for a dull turn. It Rests when one card is left.
    if (count(p) <= 1) rest(p);
  };

  // End of an Age: everyone may add cards to the global vote.
  const ageEffect = (name, side, chosen) => {
    const at = (list, e) => [...list].sort(ahead).forEach((d) => { if (!over) apply(d, e); });
    const all = [0, 1, 2, 3, 4, 5, 6, 7, 8], where = (...r) => all.filter((d) => r.includes(S.loc[d]));
    if (name === "Chaos") {
      if (!side) return at(all.filter((d) => renown[d] === 0), 3);
      const [a, b] = side > 0 ? [1, 3] : [2, 4], low = all.filter((d) => renown[d] === a), high = all.filter((d) => renown[d] === b);
      at(high, a - b), at(low, b - a);
    } else if (name === "Natural Order") side ? at(all.filter((d) => (side > 0 ? renown[d] === 1 || renown[d] === 2 : renown[d] >= 3)), side > 0 ? 1 : -1) : at(all.filter((d) => renown[d] === 0), 3);
    else if (name === "Sleight of Hand") side ? at(side > 0 ? where(0, 1, 2) : where(3, 4, 5), [1, "S"]) : at([owner[first]], 2);
    else if (name === "Arbiter") side ? at(chosen, side > 0 ? 2 : -1) : at(all.filter((d) => !chosen.includes(d)), 1);
    else if (name === "Decree") side ? at(where(...chosen), side > 0 ? 2 : -2) : at(all.filter((d) => !chosen.includes(S.loc[d])), 2);
    else if (name === "Cataclysm") {
      if (side > 0) at(where(chosen), 1);
      else if (side < 0) {
        at(where(chosen), "S");
        S.gone = chosen;
        if (H.loc === chosen) H.loc = CITY;
        if (S.servants) for (const s in S.servants) if (S.servants[s] === chosen) {
          let r = (chosen + 1) % 6;
          while (Object.values(S.servants).includes(r)) r = (r + 1) % 6;
          S.servants = { ...S.servants, [s]: r };
        }
      } else for (let p = 0; p < N; p++) if (count(p)) trash.push(...pay(S.hands[p], 1));
    } else if (name === "Omnipotence") at(side > 0 ? where(ABYSS) : side < 0 ? where(CITY) : where(POOLS), side ? 2 : 3);
    else if (name === "Defend Borders") at(side > 0 ? where(0, 1, 2) : side < 0 ? where(3, 4, 5) : where(CITY, POOLS, ABYSS), 2);
  };
  const guess = (name, side, chosen, d) => { // Renown Demi d would get
    const l = S.loc[d], r = renown[d];
    const X = { Chaos: side ? { [side > 0 ? 1 : 2]: 2, [side > 0 ? 3 : 4]: -2 }[r] : r === 0 && 3, "Natural Order": side ? (side > 0 ? (r === 1 || r === 2) && 1 : r >= 3 && -1) : r === 0 && 3, "Sleight of Hand": side && (side > 0 ? l < 3 : l > 2 && l < 6) && 0.2, Arbiter: side ? chosen?.includes?.(d) && (side > 0 ? 2 : -1) : !chosen?.includes?.(d) && 1, Decree: side ? chosen?.includes?.(l) && 2 * side : !chosen?.includes?.(l) && 2, Cataclysm: side && l === chosen && (side > 0 ? 1 : SMITE), Omnipotence: side ? l === (side > 0 ? ABYSS : CITY) && 2 : l === POOLS && 3, "Defend Borders": side ? l < 6 && l < 3 === side > 0 && 2 : l > 5 && 2 };
    return +X[name] || 0;
  };
  const globalVote = (name, chosen, skip = -1) => {
    const votes = [];
    for (let i = 1; i <= N; i++) {
      const p = (first + i) % N;
      if (p === skip || !count(p)) continue;
      if (isRival(p)) {
        const c = S.hands[p].flatMap((k, x) => Array(k).fill(x))[0];
        S.hands[p][c]--;
        votes.push({ card: c });
        continue;
      }
      const threat = threats(p);
      const util = (side) => sum(DEMIS.map((_, d) => (d === owner[p] ? 1 : -0.35 * threat[d]) * guess(name, side, chosen, d)));
      const want = util(1) - util(-1);
      let spare = age === 3 ? 9 : Math.max(0, count(p) - 3) + (Math.abs(want) > 1.2 ? 1 : 0);
      if (Math.abs(want) < 0.3) continue;
      for (const c of want > 0 ? [2, 0] : [3, 1]) while (spare > 0 && S.hands[p][c]) S.hands[p][c]--, spare--, votes.push({ card: c });
    }
    return tally(votes);
  };
  const endAge = () => {
    const name = ageCard;
    let chosen = null, skip = -1;
    const fp = first, mine = owner[fp];
    if (name === "Arbiter") (skip = fp), (chosen = [mine, ...shuffle(DEMIS.map((_, d) => d).filter((d) => d !== mine)).slice(0, 2)]);
    if (name === "Decree") (skip = fp), (chosen = [S.loc[mine], ...shuffle([0, 1, 2, 3, 4, 5, 6, 7, 8].filter((r) => r !== S.loc[mine] && !DEMIS.some((_, d) => S.loc[d] === r))).slice(0, 2)]);
    if (name === "Cataclysm") chosen = S.loc[mine] < 6 ? S.loc[mine] : Math.floor(rnd() * 6);
    if (name === "Revelation") return void trash.push(...omni.splice(0)); // changes what people know, not Renown
    if (name === "Census") {
      for (let r = 0; r < 6; r++) {
        const votes = [], here = DEMIS.map((_, d) => d).filter((d) => S.loc[d] === r);
        if (!here.length) continue;
        for (let i = 0; i < N; i++) {
          const p = (first + i) % N, spare = count(p) - (age === 3 ? 0 : 2);
          if (spare <= 0) continue;
          if (isRival(p)) continue;
          const threat = threats(p), w = sum(here.map((d) => (d === owner[p] ? 1 : -0.35 * threat[d])));
          if (Math.abs(w) < 0.3) continue;
          const c = (w > 0 ? [2, 0] : [3, 1]).find((x) => S.hands[p][x]);
          if (c !== undefined) S.hands[p][c]--, votes.push({ card: c });
        }
        if (!votes.length) { here.forEach((d) => smite(d)); continue; }
        const net = tally(votes);
        here.sort(ahead).forEach((d) => (net ? shift(d, Math.sign(net)) : smite(d)));
      }
      return;
    }
    if (name === "Judgement") {
      const q = pick(POOL), used = [];
      const slots = q.slots.map((x, i) => i);
      for (let i = 0; i < N && slots.length; i++) {
        const p = (first + i) % N, d = used.some((u) => u.d === owner[p]) ? pick(DEMIS.map((_, x) => x).filter((x) => !used.some((u) => u.d === x))) : owner[p];
        const s = slots.sort((a, b) => Math.max(q.slots[b].ef, q.slots[b].es) - Math.max(q.slots[a].ef, q.slots[a].es)).shift();
        used.push({ d, s });
      }
      const votes = [];
      for (let p = 0; p < N; p++) {
        const u = used.find((x) => x.d === owner[p]);
        if (!u) continue;
        const w = q.slots[u.s].ef - q.slots[u.s].es;
        for (const c of w > 0 ? [2, 0] : [3, 1]) while (S.hands[p][c]) S.hands[p][c]--, votes.push({ card: c });
      }
      const net = tally(votes);
      if (net) used.sort((a, b) => a.s - b.s).forEach(({ d, s }) => { if (!over) apply(d, net > 0 ? q.slots[s].f : q.slots[s].s); });
      else DEMIS.map((_, d) => d).filter((d) => !used.some((u) => u.d === d)).sort(ahead).forEach((d) => { if (!over) shift(d, 2); });
      return;
    }
    let net;
    if (name === "Omnipotence") net = tally(omni.splice(0).map((card) => ({ card })));
    else net = globalVote(name, chosen, skip);
    if (net > 0) stats.ageVote = [...(stats.ageVote ?? []), 1];
    else stats.ageVote = [...(stats.ageVote ?? []), net < 0 ? -1 : 0];
    ageEffect(name, Math.sign(net), chosen);
  };

  const check = () => {
    const held = sum(S.hands.map(sum)) + sum(S.Q.map((q) => (q ? q.votes.length : 0))) + pile.length + trash.length + omni.length;
    assert.equal(held, total, "every Fate card is somewhere");
    for (let d = 0; d < 9; d++) {
      assert.ok(renown[d] >= 0);
      if (S.on[d] >= 0) assert.equal(S.Q[S.loc[d]].fill[S.on[d]], d);
    }
    for (const q of S.Q) if (q) for (const [i, d] of q.fill.entries()) if (d >= 0) assert.equal(S.on[d], i);
    for (let p = 0; p < N; p++) assert.ok(S.hands[p].every((x) => x >= 0) && count(p) <= 8);
    if (S.servants) assert.equal(new Set(Object.values(S.servants)).size, 3);
  };

  if (script) return script({ S, H, place, vote, tally, settle, smite, shift, renown, stamp, trash, pile, setCity: (c) => ((city = c), (token = 0)), quest: (r, name) => (S.Q[r] = { card: QUESTS.find((q) => q.name === name), fill: QUESTS.find((q) => q.name === name).slots.map(() => -1), votes: [] }) });

  // The game
  const questDeck = shuffle((o.real ? QUESTS.filter((q) => q.name !== "Abomination") : POOL).map((q) => POOL.indexOf(q)));
  const names = new Set();
  const nextQuest = () => {
    for (;;) {
      const q = POOL[questDeck.pop()], plain = q.name.replace(" (swapped)", "");
      if (names.has(plain) && questDeck.length > 6) continue; // no card and its stand-in in one game
      names.add(plain);
      return q;
    }
  };
  const ageCards = AGES.map((list) => pick(list.filter((c) => N > 2 && !o.rivals ? true : !THREE_UP.has(c) && !(o.rivals && (c === "Revelation" || c === "Cataclysm")))));
  const altars = CITIES.filter((c) => c.altar);
  city = { ...pick(altars) };
  cityDeck = shuffle(CITIES.filter((c) => c.name !== "Altar" || c.slots !== city.slots));
  if (o.rivals) cityDeck = cityDeck.filter((c) => c.altar || c.name === "Call for Heroes");
  const snaps = [];
  for (age = 4 - o.ages; age <= 3 && !over; age++) {
    const opening = age === 4 - o.ages;
    if (!opening) {
      for (const q of S.Q) if (q) for (const v of q.votes) trash.push(v.card);
      S.Q = Array(6).fill(null);
      S.on.fill(-1);
      city = { ...cityDeck.pop() };
      token = 0;
    }
    for (let i = 0; i < N; i++) gain((first + i) % N, isRival((first + i) % N) ? o.rivalDraw : o.draw);
    const spots = shuffle([0, 1, 2, 3, 4, 5].filter((r) => r !== S.gone)).slice(0, boardSize);
    for (const r of spots) {
      const card = nextQuest();
      S.Q[r] = { card, fill: card.slots.map(() => -1), votes: [], by: -1 };
    }
    stats.dealt += spots.length;
    ageCard = ageCards[age - 1];
    rested.fill(false);
    whisper = rivalPile.map((x) => x && shuffle(x));
    for (const s of seen) s?.push([]);
    if (o.snap === age) {
      snaps.push({ age, ageCard, city: city.name, citySlots: city.slots, first, renown: [...renown], order: DEMIS.map((_, d) => d).sort(ahead), loc: [...S.loc], hands: S.hands.map((h) => [...h]), owner: [...owner], quests: S.Q.map((q) => q && q.card) });
      return { snap: snaps[0] };
    }
    let p = first, ageTurns = Array(N).fill(0);
    for (let guard = 0; guard < 400 && !over && !allDone() && !rested.every(Boolean); guard++) {
      if (!rested[p]) {
        ageTurns[p]++;
        stats.turns++;
        if (isRival(p)) rivalTurn(p);
        else if (ageTurns[p] > 14) rest(p);
        else personTurn(p);
        check();
      }
      p = (p + 1) % N;
    }
    if (o.hadria) stats.hadria = [...(stats.hadria ?? []), H.renown];
    if (over) break;
    for (const q of S.Q) if (q) for (const v of q.votes) trash.push(v.card);
    for (let r = 0; r < 6; r++) S.Q[r] = null;
    S.on.fill(-1);
    endAge();
    check();
    stats.leaders.push(owner.map((d, i) => i).sort((a, b) => ahead(owner[a], owner[b]))[0]);
    stats.renown.push([...renown]);
    if (o.rivals) stats.named = [...(stats.named ?? []), avg(owner.slice(1).map((d, i) => { const b = belief(i + 1, 0); return +(b.indexOf(Math.max(...b)) === d && b[d] > 0.9); }))];
  }
  // Reveal
  stats.ages = stats.renown.length;
  const line = DEMIS.map((_, d) => d).sort(ahead); // before Hadria
  const cut = new Set();
  if (o.hadria) {
    const byDemi = {};
    owner.forEach((d, p) => (byDemi[d] = (byDemi[d] ?? 0) + corruption[p]));
    const most = Math.max(...Object.values(byDemi));
    if (most > 0) for (const d in byDemi) if (byDemi[d] === most) shift(+d, -1);
    for (let d = 0; d < 9; d++) if (renown[d] > H.renown) cut.add(d);
  }
  if (loner >= 0 && !cut.has(owner[loner])) renown[owner[loner]]++, (stamp[owner[loner]] = hi++);
  if (o.rivals && o.rivalEnd) for (const d of owner.slice(1).sort(ahead).reverse()) (renown[d] += o.rivalEnd), (stamp[d] = hi++);
  const rank = DEMIS.map((_, d) => d).sort(ahead);
  const top = rank.find((d) => owner.includes(d) && !cut.has(d));
  const sorted = [...new Set(owner)].sort(ahead);
  const guesses = owner.map((d, p) => {
    const b = belief(p, -1);
    return b.indexOf(Math.max(...b)) === d;
  });
  return { winner: top === undefined ? -1 : owner.indexOf(top), top, renown, owner, over, stats, cut, rank, line, H, guesses, N, corruption, margin: sorted.length > 1 ? renown[sorted[0]] - renown[sorted[1]] : 0, turns: stats.turns, leaders: stats.leaders };
}

const avg = (a) => (a.length ? sum(a) / a.length : 0);
const pc = (x) => Math.round(100 * x) + "%";
export function measure(options, games, seed0 = 1000) {
  const G = Array.from({ length: games }, (_, i) => play(options, seed0 + i));
  const N = G[0].N, won = G.filter((g) => g.winner >= 0);
  const t = G.map((g) => g.turns / N).sort((a, b) => a - b);
  const team = (g, a, b) => g.owner[a] === g.owner[b];
  return {
    players: N,
    "turns each": t[Math.floor(t.length / 2)].toFixed(0),
    "quests done": pc(sum(G.map((g) => g.stats.done)) / sum(G.map((g) => g.stats.dealt))),
    "winner's Renown": avg(won.map((g) => g.renown[g.top])).toFixed(1),
    margin: avg(G.map((g) => g.margin)).toFixed(1),
    "led after I": pc(avg(won.filter((g) => g.leaders.length > 1).map((g) => +team(g, g.leaders[0], g.winner)))),
    "led after II": pc(avg(won.filter((g) => g.leaders.length > 2).map((g) => +team(g, g.leaders[1], g.winner)))),
    "identity guessed": pc(avg(G.flatMap((g) => g.guesses.map(Number)))),
    "tied quests": pc(sum(G.map((g) => g.stats.tie)) / Math.max(1, sum(G.map((g) => g.stats.done)))),
    "coin flips": avg(G.map((g) => g.stats.flips)).toFixed(1),
    powers: avg(G.map((g) => g.stats.powers)).toFixed(1),
    smites: avg(G.map((g) => g.stats.smitten)).toFixed(1),
    "past 12": pc(avg(G.map((g) => +g.over))),
    ...(options.hadria && { "Hadria at end": avg(G.map((g) => g.H.renown)).toFixed(1), annihilated: pc(avg(G.flatMap((g) => g.owner.map((d) => +g.cut.has(d))))), "leader falls": pc(avg(G.map((g) => +g.cut.has(g.line.find((d) => g.owner.includes(d)))))), "nobody left": pc(avg(G.map((g) => +(g.winner < 0)))) }),
    ...(options.servants && { commands: avg(G.map((g) => g.stats.command)).toFixed(1) }),
  };
}
const show = (rows) => console.table(rows);
const parse = (words) => {
  const out = {};
  for (const w of words) {
    const [k, v] = w.split("=");
    assert.ok(k in RULES, `unknown rule ${k}, pick from ${Object.keys(RULES).join(" ")}`);
    out[k] = v === undefined ? true : k === "deck" ? v.split(",").map(Number) : v === "true" ? true : v === "false" ? false : isNaN(+v) ? v : +v;
  }
  return out;
};
export function solo(options, games, seed0 = 5000) {
  const G = Array.from({ length: games }, (_, i) => play(options, seed0 + i));
  return { win: pc(avg(G.map((g) => +(g.winner === 0)))), "sure after I": pc(avg(G.filter((g) => g.stats.named?.length).map((g) => g.stats.named[0]))), "sure after II": pc(avg(G.filter((g) => g.stats.named?.length > 1).map((g) => g.stats.named[1]))), "turns, all seats": avg(G.map((g) => g.turns)).toFixed(0), "you": avg(G.map((g) => g.renown[g.owner[0]])).toFixed(1), "best Rival": avg(G.map((g) => Math.max(...g.owner.slice(1).map((d) => g.renown[d])))).toFixed(1), "smites on anyone": avg(G.map((g) => g.stats.smitten)).toFixed(1), "quests done": pc(sum(G.map((g) => g.stats.done)) / sum(G.map((g) => g.stats.dealt))) };
}
// Run cells side by side, one process each, and print one table.
const parallel = (cells) => Promise.all(cells.map(([name, args]) => new Promise((done) => {
  const kid = spawn(process.execPath, [fileURLToPath(import.meta.url), "cell", ...args.map(String)], { stdio: ["ignore", "pipe", "inherit"] });
  let text = "";
  kid.stdout.on("data", (d) => (text += d));
  kid.on("close", () => done([name, JSON.parse(text)]));
}))).then((rows) => show(Object.fromEntries(rows)));

// The scripted demo printed on demo.typ. The cards are fixed, so the result is too.
export function demo() {
  return play({ players: 3 }, 1, (g) => {
    const [Belan, Naka, Isabel, Pentha, Agamar, Klar, Saghari] = [0, 1, 2, 3, 4, 5, 6];
    const log = [];
    const say = (what) => log.push({ what, renown: Object.fromEntries(g.renown.map((r, d) => [DEMIS[d], r]).filter(([, r]) => r)), abyss: DEMIS.filter((_, d) => g.S.loc[d] === ABYSS) });
    g.quest(0, "Council of the Wise");
    const put = (d, card) => {
      const q = g.S.Q[0], slots = legalSlots(q, d);
      assert.ok(slots.length, `${DEMIS[d]} may enter`);
      g.place(g.S, d, 0, slots[0]);
      q.votes.push({ card });
      q.by = 0;
      return slots[0];
    };
    assert.equal(put(Pentha, 0), 0);
    assert.equal(put(Naka, 1), 1);
    assert.equal(put(Saghari, 2), 2);
    assert.equal(put(Klar, 1), 3);
    const q = g.S.Q[0];
    q.votes.push({ card: 0 }); // the added card
    q.card = { ...q.card, extra: 0 };
    const net = g.settle(0);
    assert.equal(net, 2); // 4 feathers to 2 scorpions
    say("Council of the Wise, feathers 4 to 2");
    assert.deepEqual([g.renown[Pentha], g.renown[Naka], g.renown[Saghari], g.renown[Klar]], [0, 1, 1, 0]);
    assert.ok(g.stamp[Saghari] > g.stamp[Naka], "the last to arrive leads the space");
    g.smite(Saghari);
    assert.ok(g.stamp[Saghari] < g.stamp[Naka], "a smite sends the marker to the back");
    say("Saghari smitten");
    return log;
  });
}

const isMain = process.argv[1] === fileURLToPath(import.meta.url);
if (isMain) {
  const [, , mode, ...rest] = process.argv;
  if (mode === "cell") {
    const [what, games, ...words] = rest;
    console.log(JSON.stringify((what === "solo" ? solo : measure)(parse(words), +games)));
  } else if (mode === "try") {
    const [players = 4, games = 200, ...words] = rest;
    await parallel([["printed", ["game", games, `players=${players}`]], [words.join(" ") || "same", ["game", games, `players=${players}`, ...words]]]);
  } else if (mode === "solo") {
    const [games = 200, rivals = 2, ...words] = rest;
    await parallel((words.length ? [[], words] : [[], ["rivalEnd=2"], ["rivalEnd=3"], ["rivalEnd=4"], ["rivalEnd=6"], ["rivalSmite=leader"], ["rivalSmite=suspicion"]]).map((w) => [w.join(" ") || "as printed", ["solo", games, `rivals=${rivals}`, ...w]]));
  } else if (mode === "demo") console.log(JSON.stringify(demo(), null, 1));
  else if (mode === "snapshots") {
    const list = [];
    for (const [players, age, seed] of [[3, 2, 170], [4, 3, 77]]) list.push({ players, ...play({ players, snap: age, real: true }, seed).snap });
    console.log(JSON.stringify({ demis: DEMIS, colors: COLORS, classes: CLASS, places: PLACES, boards: list }, null, 1));
  } else if (mode === "celestials") {
    const games = +(rest[0] ?? 200);
    const rows = {};
    for (const players of [2, 3, 4, 5]) {
      const G = Array.from({ length: games }, (_, i) => play({ players, costs: "new" }, 9000 + i));
      const need = players <= 3 ? 2 : 3;
      const spare = (g) => g.rank.filter((d) => !g.owner.includes(d));
      rows[players + " Demi players"] = {
        "Eredan, watching well": pc(avg(G.map((g) => +(g.guesses.filter(Boolean).length >= need)))),
        "Arbiter, doing nothing": pc(avg(G.flatMap((g) => spare(g).flatMap((a) => spare(g).filter((b) => b !== a).map((b) => +(g.rank.indexOf(a) < 3 && g.rank.indexOf(b) > 5) + +(g.rank.indexOf(b) < 3 && g.rank.indexOf(a) > 5)))))),
        "Tormentor, doing nothing": pc(avg(G.flatMap((g) => spare(g).map((d) => +(g.rank[8] === d && g.renown[d] < g.renown[g.rank[7]]))))),
        "Mother, doing nothing": pc(avg(G.map((g) => +(g.rank.slice(0, players).every((d) => g.owner.includes(d)))))),
      };
    }
    show(rows);
  } else {
    const games = mode ?? 150;
    await parallel([2, 3, 4, 5, 6, 7, 8].map((n) => [`${n} players`, ["game", games, `players=${n}`]]));
  }
}
