// A coarse model of Set a Watch, to compare house rules before a playtest.
//   node scripts/set-a-watch-sim.mjs calibrate [games]        win rate and Horde by card strength and Summons
//   node scripts/set-a-watch-sim.mjs paths [games]            each path: gift alone, answer alone, and both
//   node scripts/set-a-watch-sim.mjs try [games] short momentum paths=slayer,adept summons=2
// Compare rows. Don't read a row as a forecast.
//
// Read from rulebook pictures: the Creatures, Unhallowed, and Creature counts below.
// Assumed: every other card resembles those, the dice in PARTY, one Creature in POWER steals the best unspent
// die, and an Ability card is worth `card` damage, give or take 3. `card` is tuned until experienced players'
// reports hold (sources.md), not measured. Items, coins, and Check Map are left out.
// All dice are pooled, so the Warlord's gift can't be judged here.
import assert from "node:assert/strict";
import { fileURLToPath } from "node:url";

const CREATURES = [[1, 4], [2, 11], [2, 7], [1, 8], [2, 8], [1, 9], [1, 8]]; // [damage, Health]
const ACOLYTE = [1, 7];
const UNHALLOWED = [[3, 14], [2, 6], [3, 11]];
const COUNTS = [6, 7, 7];
const FINAL_COUNT = 9;
const POWER = 4;
const PARTY = [[8, 6, 6], [6, 6, 6], [12, 8, 6], [6, 6, 4]];
export const PATHS = ["slayer", "guardian", "pathfinder", "warlord", "tinker", "adept"];
const RULES = { card: 10, summons: 2, short: false, deck: 0, horde: 1, momentum: false, paths: [], gifts: true, answers: true, rank: 1, clearline: false, extra: 0, borrow: 0 };

const rng = (seed) => () => {
  seed = (seed + 0x6d2b79f5) | 0;
  let t = Math.imul(seed ^ (seed >>> 15), 1 | seed);
  t = (t + Math.imul(t ^ (t >>> 7), 61 | t)) ^ t;
  return ((t ^ (t >>> 14)) >>> 0) / 4294967296;
};
const sum = (a) => a.reduce((x, y) => x + y, 0);

export function play(options = {}, seed = 1) {
  const r = { ...RULES, ...options };
  const rand = rng(seed);
  const pick = (a) => a[Math.floor(rand() * a.length)];
  const shuffle = (a) => {
    for (let i = a.length - 1; i > 0; i--) {
      const j = Math.floor(rand() * (i + 1));
      [a[i], a[j]] = [a[j], a[i]];
    }
    return a;
  };
  const nights = r.short ? 4 : 8;
  const size = r.deck || (r.short ? 20 : 30);
  const creatures = shuffle([ACOLYTE, ACOLYTE, ...Array.from({ length: size - 2 }, () => pick(CREATURES))]);
  const piles = Array.from({ length: r.summons }, (_, i) => shuffle(["summon", ...creatures.filter((_, k) => k % r.summons === i)]));
  let deck = piles.flat();
  let graveyard = [];
  const horde = Array.from({ length: r.horde }, () => pick(UNHALLOWED));
  const heroes = PARTY.map((dice, i) => ({ i, dice, ready: 2, rests: 0, path: null }));
  let fire = 7, clear = 0, watches = 0;
  const taken = [];
  const captives = [];
  const queue = shuffle([...r.paths]);
  const answer = (p) => r.answers && taken.includes(p);
  const draw = () => {
    if (!deck.length) [deck, graveyard] = [shuffle(graveyard), []];
    return deck.pop();
  };
  const exhaust = (who, n) => {
    for (; n > 0; n--) {
      const h = who.filter((x) => x.ready > 0).sort((a, b) => b.ready - a.ready)[0];
      if (!h) return false;
      h.ready--;
    }
    return who.some((x) => x.ready > 0);
  };

  const strength = () => r.card + pick([-3, 0, 3]);

  // Returns false when the party loses.
  const watch = (who, rolls, count, last) => {
    const has = (p) => r.gifts && who.some((h) => h.path === p && h.ready > 0);
    let line = Array.from({ length: count + r.extra }, draw).filter(Boolean);
    if (last) line.push(...horde.splice(0).reverse());
    const end = line.length - 1;
    line = line.map((c, k) => ({ c, first: k === 0, last: k === end }));
    if (has("pathfinder"))
      for (let k = 0; k < r.rank; k++) {
        const [a, b] = [1 + 2 * k, 2 + 2 * k];
        if (line[b] && line[a].c[1] > line[b].c[1]) [line[a], line[b]] = [line[b], line[a]];
      }
    // A die may go on a ready card once a round, which makes it worth CARD.
    let dice = who.filter((h) => h.ready > 0).flatMap((h) => {
      const mine = rolls[h.i].map((v, k) => ({ v, max: h.dice[k] })).sort((a, b) => a.v - b.v);
      if (has("tinker") && h.path === "tinker") mine[0].v = Math.min(mine[0].max, mine[0].v + (r.rank > 1 ? 20 : 2));
      return mine.map((d, k) => (k < h.ready && d.v < r.card ? strength() : answer("tinker") && d.v === 1 ? 0 : d.v));
    });
    if (has("adept")) dice.push(...Array(r.rank).fill(r.card));
    let momentum = 0, carry = 0, surged = false;
    const caught = [];
    const survivors = [];
    while (line.length) {
      const { c, first, last: tail } = line[0];
      let [damage, health] = c;
      if (c === "summon") {
        graveyard.push(c);
        [damage, health] = pick(UNHALLOWED);
        if (!exhaust(who, 1)) return false;
      }
      if (rand() * POWER < 1) dice.splice(dice.indexOf(Math.max(...dice)), 1);
      const base = [damage, health];
      if (answer("slayer")) health += 1;
      if (first && answer("adept")) health += 4;
      if (tail && answer("guardian")) damage += 1;
      let need = health - carry;
      carry = 0;
      dice.sort((a, b) => a - b);
      if (r.momentum && momentum >= 1 && need - sum(dice) === 1) { need--; momentum--; }
      let best = null;
      for (let m = 0; m < 1 << dice.length && need > 0; m++) {
        let s = 0;
        for (let k = 0; k < dice.length; k++) if (m & (1 << k)) s += dice[k];
        if (s >= need && (!best || s < best.s)) best = { m, s };
      }
      if (need > 0 && !best) {
        // Exhaust cards while that costs no more than letting the rest of the Line through.
        let gap = need - sum(dice);
        // Captives fight once, for their Health, then join the Horde.
        const lent = [];
        captives.sort((a, b) => a[1] - b[1]);
        while (gap > 0 && captives.length && sum(captives.map((x) => x[1])) + r.card * (sum(who.map((h) => h.ready)) - 1) >= gap) {
          const x = captives.find((y) => y[1] >= gap) ?? captives.at(-1);
          captives.splice(captives.indexOf(x), 1);
          lent.push(x);
          gap -= x[1];
        }
        if (!last) horde.push(...lent);
        else graveyard.push(...lent);
        const cards = Math.max(0, Math.ceil(gap / r.card));
        const spare = sum(who.map((h) => h.ready)) - 1;
        if (cards > spare || cards > sum(line.map((x) => (x.c === "summon" ? 2 : x.c[0])))) break;
        exhaust(who, cards);
        dice = [];
      } else if (best) {
        const used = dice.filter((_, k) => best.m & (1 << k));
        dice = dice.filter((_, k) => !(best.m & (1 << k)));
        if (has("slayer")) carry = best.s - need;
        if (r.momentum && !surged && momentum + 1 >= 3 && (last || r.momentum !== "finale")) {
          surged = true;
          dice.push(Math.max(...used));
          momentum = -1;
          if (!last) horde.push(...[draw()].filter(Boolean));
        }
      }
      if (r.borrow && c !== "summon" && captives.length + caught.length < r.borrow) caught.push(base);
      else if (c !== "summon") graveyard.push(base);
      momentum++;
      line.shift();
    }
    captives.push(...caught);
    let hits = line.map(({ c, first, last: tail }) => (c === "summon" ? 2 : c[0]) + (tail && answer("guardian") ? 1 : 0));
    if (has("guardian") && hits.length) {
      const k = hits.indexOf(Math.max(...hits));
      hits[k] = r.rank > 1 ? 0 : Math.max(0, hits[k] - 2);
    }
    survivors.push(...line.map((x) => x.c));
    if (!last) { horde.push(...survivors); watches++; clear += survivors.length ? 0 : 1; }
    if (!last && r.clearline && !survivors.length) horde.push(...[draw()].filter(Boolean));
    return hits.length ? exhaust(who, sum(hits)) : true;
  };

  for (let n = 1; n <= nights; n++) {
    if (n > 1) fire += -1 - (answer("pathfinder") ? 1 : 0);
    const rolls = heroes.map((h) => h.dice.map((d) => 1 + Math.floor(rand() * d)));
    const visits = r.short ? 1 : 2;
    const camper = heroes.filter((h) => h.rests < visits).sort((a, b) => sum(rolls[a.i]) + 6 * a.ready - sum(rolls[b.i]) - 6 * b.ready)[0];
    const who = heroes.filter((h) => h !== camper);
    camper.rests++;
    camper.ready = Math.min(3, camper.ready + 1);
    const mine = rolls[camper.i];
    const hurt = () => heroes.filter((h) => h.ready < 3).sort((a, b) => a.ready - b.ready)[0];
    let left = 3;
    if (mine.includes(6) && hurt()) { hurt().ready++; left--; }
    if (new Set(mine).size < 3 && left >= 2) {
      horde.pop();
      for (const h of who) rolls[h.i] = rolls[h.i].map((v, k) => (v * 2 <= h.dice[k] ? 1 + Math.floor(rand() * h.dice[k]) : v));
      left -= 2;
    }
    fire = Math.min(15, fire + 2 * left);
    if (camper.path === null && queue.length) {
      taken.push((camper.path = queue.pop()));
      if (camper.path === "warlord" && r.answers) horde.push(...[draw(), draw()].filter(Boolean));
    }
    if (fire <= 0) { fire = 2; if (!exhaust(who, 1)) return { win: false, round: n, horde: horde.length, cards: 0, clear, watches }; }
    if (!who.some((h) => h.ready > 0) || !watch(who, rolls, pick(COUNTS), false)) return { win: false, round: n, horde: horde.length, cards: 0, clear, watches };
  }
  const size9 = horde.length;
  const rolls = heroes.map((h) => h.dice.map((d) => 1 + Math.floor(rand() * d)));
  const win = watch(heroes, rolls, FINAL_COUNT, true);
  return { win, round: nights + 1, horde: size9, cards: win ? sum(heroes.map((h) => h.ready)) : 0, clear, watches };
}

export function run(options, games) {
  const all = Array.from({ length: games }, (_, s) => play(options, s + 1));
  const finals = all.filter((g) => g.round === (options.short ? 5 : 9));
  const wins = all.filter((g) => g.win);
  const mean = (a, f) => (a.length ? sum(a.map(f)) / a.length : 0).toFixed(1);
  return { win: `${Math.round((100 * wins.length) / games)}%`, "reach finale": `${Math.round((100 * finals.length) / games)}%`, "Lines cleared": `${Math.round((100 * sum(all.map((g) => g.clear))) / sum(all.map((g) => g.watches)))}%`, Horde: mean(finals, (g) => g.horde), "cards left in wins": mean(wins, (g) => g.cards) };
}

function main([mode = "try", ...args]) {
  const number = args.find((a) => /^\d+$/.test(a));
  const games = Number(number ?? 1000);
  const options = {};
  for (const a of args.filter((x) => x !== number)) {
    const [k, v] = a.split("=");
    assert(k in RULES, `unknown rule: ${k}`);
    options[k] = v === undefined ? true : k === "paths" ? v.split(",").filter(Boolean) : /^\d+$/.test(v) ? Number(v) : v;
  }
  for (const p of options.paths ?? []) assert(PATHS.includes(p), `unknown path: ${p}`);
  const rows = {};
  if (mode === "calibrate") {
    for (const card of [7, 8, 9, 10, 11]) for (const summons of [1, 2, 4]) rows[`card ${card}, ${summons} Summons`] = run({ ...options, card, summons }, games);
  } else if (mode === "paths") {
    rows.none = run(options, games);
    for (const p of PATHS) {
      rows[`${p}: gift`] = run({ ...options, paths: [p], answers: false }, games);
      rows[`${p}: answer`] = run({ ...options, paths: [p], gifts: false }, games);
      rows[`${p}: both`] = run({ ...options, paths: [p] }, games);
    }
  } else {
    assert(mode === "try", `unknown mode: ${mode}`);
    rows.printed = run({ card: options.card ?? RULES.card, summons: options.summons ?? RULES.summons }, games);
    rows.changed = run(options, games);
  }
  console.table(rows);
}
if (process.argv[1] === fileURLToPath(import.meta.url)) main(process.argv.slice(2));
