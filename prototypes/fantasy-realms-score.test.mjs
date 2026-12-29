// node prototypes/fantasy-realms-score.test.mjs: checks the rules embedded in fantasy-realms-score.html.
import { readFileSync } from "node:fs";
import assert from "node:assert/strict";

const html = readFileSync(new URL("fantasy-realms-score.html", import.meta.url), "utf8");
const src = html.match(/<script id="rules">([\s\S]*?)<\/script>/)[1];
const { CARDS, scoreHand, bestChoices, winner } = new Function(
  `${src}; return { CARDS, scoreHand, bestChoices, winner }`,
)();
const o = { tree: 50 };
const best = (ids) => scoreHand(ids, bestChoices(ids, o), o);
const active = (r) => r.cards.filter((c) => !c.off).map((c) => c.id).sort();

assert.equal(CARDS.length, 53);

// Rulebook p. 4: 260, with Mirage as the Rainstorm.
const p4 = ["Mountain", "Wildfire", "Smoke", "Great Flood", "Whirlwind", "Mirage", "Air Elemental"];
assert.equal(scoreHand(p4, { mir: "Weather|Rainstorm" }, o).total, 260);
assert.equal(best(p4).total, 260);

// Rulebook p. 5: 380. The Book must make a Wizard, and the Queen must stay a Leader.
const p5 = ["Candle", "Book of Changes", "Shield of Keth", "Gem of Order", "Queen", "Sword of Keth", "Bell Tower"];
assert.equal(best(p5).total, 380);
assert.equal(scoreHand(p5, { book: "Candle|Wizard" }, o).total, 380);
assert.ok(scoreHand(p5, { book: "Queen|Wizard" }, o).total < 380);

// Rulebook p. 6: Cavern still clears the Blizzard after the Flood blanks it.
const p6 = ["Blizzard", "Great Flood", "Wildfire", "Cavern"];
assert.deepEqual(active(scoreHand(p6, {}, o)), ["Blizzard", "Great Flood"]);
assert.deepEqual(active(scoreHand(p6.slice(0, 3), {}, o)), ["Blizzard", "Wildfire"]);
// Doppelgänger as Basilisk: both blanked, unless something clears them.
const two = { dop: "Basilisk" };
assert.equal(scoreHand(["Basilisk", "Doppelgänger"], two, o).total, 0);
assert.equal(scoreHand(["Basilisk", "Doppelgänger", "Protection Rune"], two, o).total, 71);
// Rangers do not save an Army from Wildfire, but do from the Great Flood.
assert.deepEqual(active(scoreHand(["Rangers", "Knights", "Wildfire"], {}, o)), ["Wildfire"]);
assert.equal(active(scoreHand(["Rangers", "Knights", "Great Flood"], {}, o)).length, 3);

// "For each Army" counts the card itself once the Book of Changes makes it an Army.
assert.equal(scoreHand(["King", "Book of Changes", "Knights"], { book: "King|Army" }, o).total, 8 + 10 + 3 + 12);
assert.equal(scoreHand(["Princess", "Book of Changes"], { book: "Princess|Army" }, o).total, 2 + 8 + 3);
assert.equal(scoreHand(["Princess", "Book of Changes"], {}, o).total, 2 + 3);

// Rulebook p. 2: lower base strength wins a tie.
assert.equal(winner({ total: 90, base: 60 }, { total: 90, base: 50 }), 1);
assert.equal(winner({ total: 90, base: 50 }, { total: 90, base: 50 }), -1);
console.log("fantasy-realms-score rules: ok");
