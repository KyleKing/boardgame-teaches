// node prototypes/teach-lab.test.mjs: checks the rules embedded in teach-lab.html.
import { readFileSync } from "node:fs";
import assert from "node:assert/strict";

const html = readFileSync(new URL("teach-lab.html", import.meta.url), "utf8");
const src = html.match(/<script id="rules">([\s\S]*?)<\/script>/)[1];
const { pamirCheck, loootLine, dealGoals } = new Function(
  `${src}; return { pamirCheck, loootLine, dealGoals }`,
)();
const P = (side, inf, cyl) => ({ side, inf, cyl });
const B = (British, Russian, Afghan) => ({ British, Russian, Afghan });
const pts = (b, p, final) => pamirCheck(b, p, final).pts;
const abc = [P("British", 3, 2), P("British", 2, 5), P("Russian", 1, 4)];

// Rulebook p. 15: 8 against 4 and 4 dominates; ties split and round down.
assert.equal(pamirCheck(B(8, 4, 4), abc).winner, "British");
assert.deepEqual(pts(B(0, 0, 0), [P("British", 1, 3), P("British", 1, 3)]), [2, 2]);
// Rulebook p. 15 final-check example: 6 for first, tied second place gets 1 each.
assert.deepEqual(
  pts(B(0, 0, 0), [P("Russian", 1, 1), P("Russian", 1, 3), P("Afghan", 1, 1)], true),
  [1, 6, 1],
);
// The four positions on the page.
assert.deepEqual(pts(B(7, 4, 2), abc), [0, 3, 1]);
assert.deepEqual(pts(B(8, 4, 2), abc), [5, 3, 0]);
assert.deepEqual(pts(B(8, 4, 2), [abc[0], abc[1], P("British", 2, 4)]), [5, 2, 2]);
assert.deepEqual(pts(B(8, 5, 2), abc), [0, 3, 1]);
const cara = P("Russian", 4, 2), dev = P("Afghan", 1, 3);
const leave = pamirCheck(B(5, 9, 1), [cara, dev, P("British", 2, 3)]);
const stay = pamirCheck(B(5, 9, 1), [cara, dev, P("Russian", 2, 3)]);
assert.deepEqual([leave.pts, leave.endsFromLevel], [[5, 0, 0], true]);
assert.deepEqual([stay.pts, stay.endsFromLevel], [[5, 0, 3], false]);

// Looot sheet: three castles at +3 and +4 score 33.
assert.equal(loootLine("Castle", 3, 7), 33);
assert.equal(loootLine("Castle", 4, 7) - 33, 11);
assert.equal(loootLine("Castle", 3, 10) - 33, 9);
assert.equal(loootLine("Wood", 6, 2), 18);

// Goals: no repeats, and each pair spans two lanes.
const goals = [..."AABBCC"].map((lane) => ({ lane }));
for (let i = 0; i < 3000; i++) {
  const hands = dealGoals(1 + (i % 3), goals);
  const all = hands.flat();
  assert.equal(all.length, 2 * (1 + (i % 3)));
  assert.equal(new Set(all).size, all.length);
  for (const [a, b] of hands) assert.notEqual(goals[a].lane, goals[b].lane);
}
console.log("teach-lab rules: ok");
