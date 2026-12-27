# Proposals to try

What the research in chapters 8 to 11 suggests building, in the order worth
trying.
None of it has been used at a table yet.
`prototypes/teach-lab.html` is a working demo of the first four.

## The approach

A screen earns its place when it makes the table commit to an answer and then
shows the consequence.
Tapping to reveal more text does not.
Every idea below follows one loop:

1. Show a position
1. Everyone commits, by pointing
1. Reveal what happens and name the rule
1. Go back to the real components and play

## What to try

| #   | Idea                                                                                                                                    | Try it on                      | Keep it if                                                                 | Drop it if                                       |
| --- | --------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------ | -------------------------------------------------------------------------- | ------------------------------------------------ |
| 1   | **Staged positions.** Two-minute puzzles where players predict a result or choose a move, before the full rules                         | Pax Pamir's Dominance Check    | New players can say who would score right now, and why                     | Everyone picks the same answer, or nobody argues |
| 2   | **Scoring what-ifs.** Guess which option is worth more, then see it computed                                                            | Looot                          | Players can score a real Fjord without the tablet                          | People poke at the numbers without guessing      |
| 3   | **Optional goal cards.** A direction, a question to ask each turn, and when to drop it. No points, expires at the first check           | Pax Pamir                      | New players report a plan by turn two and say their choices were their own | They feel steered                                |
| 4   | **"You know X, here's Y."** One situation resolved under both rule sets, showing only what changed                                      | Fellowship to The Two Towers   | Veterans stop making old-game mistakes in the first three tricks           | The old habits persist anyway                    |
| 5   | **Refresher.** Built mostly from a play log: what we got wrong last time, rulings changed since, what differs at tonight's player count | Any game after its second play | Setup and round one need fewer lookups                                     | Nobody fills in the log                          |

Compare 1 and 2 against the printed sheet alone.
If the paper version does as well, keep the paper.

### Goal cards by number of new players

| New players | Deal                                                                                                 |
| ----------- | ---------------------------------------------------------------------------------------------------- |
| One         | Two cards from different kinds of plan, keep one or neither. Veterans get none, but may read the set |
| Two         | Two each with none in common. They can't both keep the same kind of plan                             |
| Three       | All six cards, two each. Kinds of plan may repeat, cards don't                                       |
| Everyone    | No secrecy. Lay all six out as a menu                                                                |

The useful part is probably the direction, not the secrecy, and no source tests
that.
Try them face up as well as hidden, and prefer face up if the two tie.

## What each game should record

Everything lives in the existing `<game>.toml`.
Chapter 10 has the fields and examples.

- **Rulings:** the question, our answer, who said it, the date, and the previous
  answer if it changed.
  A question nobody can settle tonight gets a table answer marked as ours
- **House rules:** ordinary modules with `provenance = "house"` and a status of
  trial, adopted, or retired, plus why we wanted it and what would make us drop
  it
- **Deltas:** what's gone, what flipped, and what's new, against one exact
  earlier game
- **Play log:** date, player count, how many were new, modules, what we got
  wrong
- **Positions:** each staged puzzle as data with its expected scores, so the
  same record is a teaching puzzle now and an engine test later

## Towards the app and simulation

Grow it from the scoring code the Teaches already need, and stop at any stage
with something useful:

1. Scoring functions and odds tables, shared by the tablet page and tests
1. One full engine. Long Shot is the best first candidate once its rulebook gaps
   are filled. Pax Pamir is the hardest strategy game in the collection to start
   with
1. Bots, then house-rule comparisons over paired random seeds

Read bot results as claims about the bots.
In one published 7 Wonders Duel study the first player won 66.8% of the bot's
own games and 55.7% of human games under the same rules.
Detecting a five-point change takes roughly 1,570 games per version.

## Working through a rulebook

1. Read the rulebook and list every number, trigger, and unclear case, each with
   its page
1. Ask what makes this game hard for a newcomer: an opaque payoff, too many
   options, odd scoring, icons, or habits from a similar game.
   That picks which idea to use, and a simple game may need none
1. Write the sheet, then two to four staged positions
1. Have a second reader check every rule against the rulebook.
   The first pass through Pax Pamir found nine errors in a sheet marked final
1. Teach it, fill in the log, and cut whatever went unused

## Before building further

- **Correct the Pax Pamir sheet.** Chapter 9 lists nine errors, each with the
  rulebook wording.
  The one that changes strategy: a failed check counts every cylinder off the
  player board, so spies and gifts count, not only tribes on the map
- **Fix provenance in `template/render.typ`.** Anything not marked `fan` prints
  as ◆ official, so a house rule would too
- **Fill the Long Shot gaps** from its rulebook: the odds column and bet cap
