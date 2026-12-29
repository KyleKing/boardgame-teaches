// node scripts/risk-europe-tune.mjs [seconds] [seed] improves WEIGHTS by self-play:
// one challenger with changed weights sits with champions and must beat an even
// share twice, on fresh games, to take over. Prints the final weights.
import { play, WEIGHTS } from "./risk-europe-sim.mjs";

const [seconds = 60, seed = 1] = process.argv.slice(2).map(Number);
let state = seed * 7919;
const rnd = () => ((state = (state * 48271) % 2147483647) / 2147483647);
const share = (challenger, champion, games, from) => {
  let score = 0;
  for (let i = 0; i < games; i++) {
    const players = 3 + (i % 2);
    const seat = Math.floor(i / 2) % players;
    const minds = Array.from({ length: players }, (_, s) => (s === seat ? challenger : champion));
    score += ((play({ players }, from + i, minds).winner === seat) * players) / games;
  }
  return score; // 1 is an even share
};
let champion = { ...WEIGHTS }, tried = 0, won = 0;
const end = Date.now() + seconds * 1000;
while (Date.now() < end) {
  const next = { ...champion };
  for (const k of Object.keys(next)) if (rnd() < 0.3) next[k] = +(next[k] * Math.exp((rnd() + rnd() - 1) * 1.2)).toFixed(3);
  tried++;
  if (share(next, champion, 80, tried * 1000 + seed * 1e6) > 1.15 && share(next, champion, 160, tried * 1000 + 500 + seed * 1e6) > 1.1) (champion = next), won++;
}
console.log(JSON.stringify({ tried, won, against: +share(champion, WEIGHTS, 200, 9e8).toFixed(2), champion }));
