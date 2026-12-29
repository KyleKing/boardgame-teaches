// node scripts/odds.mjs prints the figures quoted in the Risk: Europe and
// Forest Shuffle sheets. Exact probabilities, no sampling.
import assert from "node:assert/strict";
import { fileURLToPath } from "node:url";

const choose = (n, k) => {
  let r = 1;
  for (let i = 0; i < k; i++) r = (r * (n - i)) / (i + 1);
  return r;
};

// Risk: Europe. An army is [footmen, archers, cavalry, siege]. Casualties are
// taken cheapest first, which is an assumption, since the owner may choose.
// Castles are not modelled.
const size = (a) => a[0] + a[1] + a[2] + a[3];
const lose = (army, hits) => {
  const a = [...army];
  for (let i = 0; i < 4 && hits > 0; i++) {
    const n = Math.min(a[i], hits);
    a[i] -= n;
    hits -= n;
  }
  return a;
};
const binomial = (n, p) =>
  Array.from({ length: n + 1 }, (_, k) => choose(n, k) * p ** k * (1 - p) ** (n - k));

const generalCache = {};
export const generalAttack = (attackDice, defendDice) => {
  const key = `${attackDice}${defendDice}`;
  if (generalCache[key]) return generalCache[key];
  const out = {};
  const dice = attackDice + defendDice;
  for (let roll = 0; roll < 6 ** dice; roll++) {
    const faces = Array.from({ length: dice }, (_, i) => Math.floor(roll / 6 ** i) % 6);
    const a = faces.slice(0, attackDice).sort((x, y) => y - x);
    const d = faces.slice(attackDice).sort((x, y) => y - x);
    let hits = 0, taken = 0;
    for (let i = 0; i < Math.min(a.length, d.length); i++) a[i] > d[i] ? hits++ : taken++;
    out[`${hits},${taken}`] = (out[`${hits},${taken}`] || 0) + 1 / 6 ** dice;
  }
  return (generalCache[key] = Object.entries(out).map(([k, p]) => [...k.split(",").map(Number), p]));
};

const RANKS = [[3, 2, 2 / 3], [1, 1, 1 / 3], [2, 1, 2 / 3]]; // unit index, dice each, hit chance
const battleCache = new Map();
export function battle(attacker, defender) {
  const key = `${attacker}|${defender}`;
  if (battleCache.has(key)) return battleCache.get(key);
  let live = new Map([[key, [attacker, defender, 1]]]);
  const total = { attacker: 0, defender: 0, nobody: 0 };
  const add = (map, a, d, p) => {
    if (!size(a) || !size(d)) {
      total[size(a) ? "attacker" : size(d) ? "defender" : "nobody"] += p;
      return;
    }
    const k = `${a}|${d}`;
    const old = map.get(k);
    old ? (old[2] += p) : map.set(k, [a, d, p]);
  };
  const step = (outcomes) => {
    const next = new Map();
    for (const [a, d, p] of live.values()) {
      for (const [hits, taken, q] of outcomes(a, d)) add(next, lose(a, taken), lose(d, hits), p * q);
    }
    live = next;
  };
  for (const [unit, dice, chance] of RANKS) {
    step((a, d) =>
      binomial(a[unit] * dice, chance).flatMap((p, hits) =>
        binomial(d[unit] * dice, chance).map((q, taken) => [hits, taken, p * q]),
      ),
    );
  }
  step((a, d) => generalAttack(Math.min(3, size(a)), Math.min(2, size(d))));
  for (const [a, d, p] of live.values()) {
    const rest = battle(a, d); // a general attack always removes a unit, so this ends
    for (const k in total) total[k] += p * rest[k];
  }
  battleCache.set(key, total);
  return total;
}

// Average number of general attacks in a footmen-only battle. Rolling two at once
// is the same battle while the attacker has 5+ and the defender 4+, because the
// second roll still uses full dice whatever the first one does.
const rollsCache = new Map();
export function throws(attack, defend, paired = false) {
  if (!attack || !defend) return 0;
  const key = `${attack}|${defend}|${paired}`;
  if (rollsCache.has(key)) return rollsCache.get(key);
  const once = generalAttack(Math.min(3, attack), Math.min(2, defend));
  let sum = 1;
  for (const [h, t, p] of once) {
    if (paired && attack >= 5 && defend >= 4) {
      for (const [h2, t2, q] of once) sum += p * q * throws(attack - t - t2, defend - h - h2, paired);
    } else sum += p * throws(attack - t, defend - h, paired);
  }
  rollsCache.set(key, sum);
  return sum;
}

// Risk: Europe crown supply with 3 players: 15 cities, Rome counts double, 8 cards.
export const crownShare = (players, cards, mercenaries) => (15 + 1 + cards - mercenaries) / players;

// Forest Shuffle. Copies come from the publisher's appendix (260518).
export const expected = (copies, deck, removed) => (copies * (deck - removed)) / deck;
export const allSpeciesPresent = (copies, deck, removed) => {
  // Chance that at least one copy of every species survives, by inclusion-exclusion.
  let p = 0;
  const gone = (n) => (n > removed ? 0 : choose(deck - n, removed - n) / choose(deck, removed));
  for (let mask = 0; mask < 2 ** copies.length; mask++) {
    const picked = copies.filter((_, i) => (mask >> i) & 1);
    p += (picked.length % 2 ? -1 : 1) * gone(picked.reduce((a, b) => a + b, 0));
  }
  return p;
};

const near = (a, b) => assert.ok(Math.abs(a - b) < 1e-3, `${a} is not ${b}`);
near(generalAttack(3, 2).find(([h]) => h === 2)[2], 0.3717);
near(battle([1, 0, 0, 0], [1, 0, 0, 0]).attacker, 15 / 36);
near(Object.values(battle([4, 1, 1, 1], [5, 2, 0, 0])).reduce((a, b) => a + b), 1);
near(throws(1, 1), 1);
near(throws(2, 2), 1 + generalAttack(2, 2).find(([h]) => h === 1)[2]);
assert.equal(crownShare(3, 0, 4), 4); // the reported 5-4-3 game with 4 mercenary crowns
near(expected(4, 158, 30), 3.2405);
near(allSpeciesPresent([1], 10, 5), 0.5);

if (process.argv[1] === fileURLToPath(import.meta.url)) {
  const pct = (x) => `${Math.round(100 * x)}%`;
  const F = (n) => [n, 0, 0, 0];
  const cols = [2, 3, 5, 8, 10];
  console.log("Risk: attacker wins, footmen only. Defenders:", cols.join(" "));
  for (const n of [3, 5, 8, 10, 12, 15]) console.log(n, cols.map((d) => pct(battle(F(n), F(d)).attacker)).join(" "));
  const buys = { "12 Footmen": F(12), "6 Archers": [0, 6, 0, 0], "4 Cavalry": [0, 0, 4, 0], "6 Footmen + 2 Cavalry": [6, 0, 2, 0], "6 Footmen + 3 Archers": [6, 3, 0, 0], "2 Footmen + 1 Siege": [2, 0, 0, 1] };
  console.log("\nRisk: 12 silver attacking a row of footmen", "8 10 12");
  for (const [k, a] of Object.entries(buys)) console.log(k, [8, 10, 12].map((d) => pct(battle(a, F(d)).attacker)).join(" "));
  console.log("\nRisk: 12 silver defending against 8 10 12 footmen (holds)");
  for (const [k, a] of Object.entries(buys)) console.log(k, [8, 10, 12].map((d) => pct(battle(F(d), a).defender)).join(" "));

  console.log("\nRisk: average throws in a footmen battle, one general attack at a time, then two at a time");
  for (const [a, d] of [[5, 5], [10, 5], [10, 10], [15, 10], [15, 15]]) console.log(`${a} v ${d}`, throws(a, d).toFixed(1), throws(a, d, true).toFixed(1));
  console.log("\nRisk: crowns each with 3 even players, target 8. No cards, all 8 cards (mercenaries keep 2), all 8 cards (mercenaries wiped out)");
  console.log(crownShare(3, 0, 2).toFixed(1), crownShare(3, 8, 2).toFixed(1), crownShare(3, 8, 0).toFixed(1));

  const decks = { "base": [158, [30, 20, 10, 0]], "one expansion": [194, [55, 40, 25, 10]], "both": [230, [90, 60, 45, 30]], "all + 15 new": [245, [105, 75, 60, 45]] };
  for (const [name, [deck, out]] of Object.entries(decks)) {
    console.log("\nForest:", name, "| deck", out.map((r) => deck - r).join(" "), "| wolves 4, deer 14, butterflies 20 24 28 29");
    const b = { "base": 20, "one expansion": 24, "both": 28, "all + 15 new": 29 }[name];
    for (const c of [4, 14, b]) console.log(c, out.map((r) => expected(c, deck, r).toFixed(1)).join(" "), `${pct(c / deck)} of cards`);
    const species = Array(Math.floor(b / 4)).fill(4).concat(b % 4 ? [1] : []);
    console.log("every butterfly species present", out.map((r) => pct(allSpeciesPresent(species, deck, r))).join(" "));
  }
  console.log("\nForest base 2P after setting aside 1 wolf and 3 deer:", expected(3, 154, 26).toFixed(1), expected(11, 154, 26).toFixed(1));
  console.log("Seven butterfly species present, all + 15 new:", [105, 75, 60, 45].map((r) => pct(allSpeciesPresent(Array(7).fill(4), 245, r))).join(" "));
}
