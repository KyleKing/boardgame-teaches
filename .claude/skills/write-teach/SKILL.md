______________________________________________________________________

## name: write-teach description: Write or improve a board game Teach sheet (a Typst file under teaches/<slug>/) and score it. Use when asked to make, streamline, or evaluate a teach, after the sources are gathered with find-teach-sources.

# Write a teach

Read `docs/teach-format.md` (what a teach is) and `research/06-evaluation.md` (the 12-point rubric) first. Sources come from `find-teach-sources`, so run it before this.

## Steps

1. Extract the skeleton from the rulebook, not from a video: goal, end trigger, turn order with mandatory versus optional steps, scoring, and the one mechanism everything builds toward (the keystone)
1. Read two or three teach videos for order and examples only. Auto-captions garble numbers and often misstate timing, so check every number against the rulebook
1. When the order is unclear, spike two or three structures and ask the user to choose (turn-first, terrain-by-terrain, aid-first are the usual three). Skip this when one order is obvious
1. Draft `teaches/<slug>/<slug>.typ` in this order: goal and keystone, the loop, a coached first turn, strategy signposts, then the back (self-evident rules, then exceptions by trigger)
1. Add diagrams only where text cannot carry the rule. Start with zero, add the one that removes the most questions, stop when a new one repeats an old point
1. Mark everything unverified `#gap[...]`, house rules `°`, fan material `◇`, and expansion edits as keyed patches
1. Write `sources.md`, run `mise run format`, `mise run spell`, `mise run build`, then score the result below

## Patterns from comparing five Harmonies teaches

- Every video teaches scoring last. Players cannot weigh a placement until they have taken a turn, so teach the turn first, then give a one-line payoff for each scoring type while the tokens are in hand, and keep the formulas for the back
- Name which actions are mandatory and which are optional in one list, with the order they may happen. Watch It Played did this best, and Meeple University's "in any order" summary before the detail is the shortest form
- Show legal and illegal states as a table or diagram (stacking rules). Two of the five did, and it was the part most viewers would otherwise ask about
- One worked example per trap beats three per rule. Pick the example a first-time player will get wrong
- Defer variants, solo, and expansions to the end, and a keyed patch is the print version of that
- Do not teach timing from a video. One of the five said the board refills at the start of a turn, and the rulebook says the end

## Score it

Rate each item 1 (strongly disagree) to 5 (strongly agree). Have someone who has not played answer 1 to 4 after reading the sheet cold, and the teacher answer 5 to 8 after teaching it once. Any item below 4 is a fix. Record the scores in the `sources.md` of the game.

1. After the front page I could say how the game ends and what wins it
1. I could take my first turn without opening the back
1. I knew which steps of a turn are required and which are optional
1. I knew what to aim for and what to avoid, without being told a move
1. I looked at the table, not the sheet, for most of the teach
1. When a rules question came up, I found the answer on the back in under ten seconds
1. Nothing on the sheet was wrong against the rulebook, and every gap was marked
1. A player who joined late could be taught from the sheet alone

Also run the rubric's improvement loop after a real teach: what did I glance at, what did I say that is not written, what went unused.
