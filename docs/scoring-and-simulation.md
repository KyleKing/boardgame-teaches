# Scoring helper and simulation player

Moved out of `HANDOFF.md` on 2026-12-27, otherwise unchanged from 2026-12-26.
`research/11-digitize-and-simulate.md` came later and covers the same ground
with sources, and `docs/proposals.md` has the staged order.

## State

The scoring half moved to `docs/scoring-app.md` on 2026-12-28, which supersedes the scoring parts below. The simulation half still stands.

Planning only. Kyle asked for a plan to build a scoring helper for any game, built with AI help, plus a simulation player. Nothing below is decided, and every design call is open for Kyle to confirm.

## Goal as I read it

Two tools that share one per-game scoring model:

1. A scoring helper for the table. At game end, the teacher enters each player's counts (Looot tiles per category, Forest Shuffle cards, 7 Wonders Duel points by color) and gets totals, tiebreaks, and a per-category breakdown. It runs on the iPad beside the teach.
1. A simulation player. A bot plays many games (or many random end states) so Kyle can compare a house rule or scoring variant before a playtest, such as the Looot ideas in `HANDOFF.md` (soften the -5 Longship penalty, value leftover Axes, add majority bonuses).

AI writes the per-game model from the rulebook at authoring time. The tools that run at the table and in simulation are deterministic code with no model calls. That keeps results reproducible and makes every number checkable against the rulebook's worked examples.

## Proposed design

Scoring as data, next to the teach data. `docs/interactive-delivery.md` already moves teach content into `teaches/<game>/<game>.toml` with a dumb predicate language (`players`, `modules_all`, `modules_none`). Scoring should follow the same rules: one `[scoring]` table per game in that file (or a sibling `scoring.toml`, see open questions), keyed to the same module ids so a Pantheon game scores with Pantheon rules.

A small set of scoring primitives should cover most games in the repo. Resist a general expression language for the same reason the predicate doc does:

- `count × value` (a flat value per item)
- `table` (a lookup from count to points, as in set collection)
- `per_set` (complete sets of distinct items, the Looot `(base + bonuses) × quantity` shape fits here or in `formula`)
- `majority` (most or second-most of something, with tie handling stated)
- `penalty` (per unfilled slot or leftover item)
- `formula` as the escape hatch, limited to arithmetic over named inputs, and flagged loudly in the UI whenever a game uses it
- `tiebreak` (an ordered list of inputs)
- `instant_win` for 7 Wonders Duel's military and science victories, which end the game before scoring

Each scoring block carries the same provenance markers the teaches use (`official`, `°` house rule, `⟨check rulebook⟩` gap), so a variant is a module like any other and the helper shows which rule produced each line.

AI authoring loop, one game at a time:

1. Feed the cached rulebook text from `research/cache/<game>/` and the game's `sources.md` to a model, and have it emit the scoring block plus a list of the rulebook's worked scoring examples as test cases (inputs and expected totals)
1. Run the evaluator on those cases. A mismatch means the model misread the rule or the rulebook example is wrong, and both get recorded in `sources.md`
1. Kyle reviews the block once, the same way Kyle reviews a teach. Anything the model inferred rather than read gets a `⟨check rulebook⟩` marker
1. Add this as a step in the `write-teach` skill (or a sibling `write-scoring` skill) so new teaches get a scoring block by default

Scoring helper UI. A static page built from the same toml, one input per scoring primitive, grouped by category, with the breakdown in a column per player. It belongs with the web renderer that `interactive-delivery.md` proposes, so config (player count, modules) is chosen once and drives both the teach and the score pad. Offline on the iPad, no server, no model calls.

Simulation player, in two tiers because their cost differs by an order of magnitude:

1. Score-only simulation. Sample plausible end states (counts per category drawn from distributions Kyle or a few logged games supply) and score them under each variant. This answers "does variant B flatten the spread" or "does one category dominate" for every game that has a scoring block, at almost no extra cost
1. Full rules simulation. A per-game rules engine plus a bot policy (random, greedy on immediate points, then a simple lookahead such as MCTS). This answers "does the -3 Longship penalty change what good players do", which tier 1 cannot. Each game needs its own engine, so build one only for a game where a tier 1 result is ambiguous and Kyle cares about the answer. Looot is the obvious first candidate given the open scoring ideas

An LLM as the bot policy is possible and would let a "player" read the teach and play from it, which doubles as a test of whether the teach explains enough to play. It is slow and costly per game and nondeterministic, so it fits a handful of narrated games, not thousands of simulated ones.

## Suggested order

1. Confirm the open questions below with Kyle
1. Write the scoring schema and a Python evaluator (or Typst, see questions) against two games with different shapes: Looot (set collection, penalties, majorities) and 7 Wonders Duel (category sums, instant wins, modules)
1. Draft both scoring blocks with the AI loop, check every rulebook example, record mismatches
1. Build the score pad page for those two games and use it at the table once
1. Add tier 1 simulation and run the Looot scoring variants in `HANDOFF.md`
1. Only then decide whether any game deserves a tier 2 engine

## Open questions for Kyle

- What does "simulation player" mean to you: score-only sampling of end states, a bot that plays full games to test rule changes, or an AI that plays from the teach to find holes in it? These are three projects of very different size
- "Any game" scope: every game in `teaches/`, or only games with arithmetic end scoring? Wavelength, Decrypto, and Deception score by simple tallies or win conditions and gain little from a helper
- Should scoring live inside `<game>.toml` (one file, but most games have not been migrated to the data format yet) or in a separate `scoring.toml` that does not wait on that migration?
- Evaluator language: Python with tests for the evaluator and simulation, plus a JS port for the page, or a single TypeScript implementation that runs in both the browser and a test runner? One implementation avoids two copies of the scoring rules drifting apart
- Should the score pad save game results, so logged games feed the tier 1 end-state distributions? That adds local storage and a little privacy surface (player names), which is worth a deliberate yes
- Which model and access path for authoring: Claude Code sessions with the skill, or a script calling the API? A script needs an API key in the environment, and the skill route needs none

## Ideas, not yet plans

- Derive the score pad inputs from the teach's scoring beat, so the teach and the pad cannot disagree. Probably the reverse is easier: render the teach's scoring summary from the scoring block
- Show a live running tally during play for games where public scores help, which `HANDOFF.md` suggests as a variant
- A "why did I lose" view that compares each player's category breakdown against the winner's
- Use tier 1 results to write the "what a choice pays off" signposts in each teach, grounded in numbers instead of intuition
- See inspiration from https://www.youtube.com/@PerfectPlaySim

## Constraints

- Do not stage, commit, or push. Kyle handles version control
- Keep the predicate and scoring languages dumb, per `docs/interactive-delivery.md`
- Mark every AI-derived rule that was not checked against a rulebook example as `⟨check rulebook⟩` until Kyle or a worked example confirms it
