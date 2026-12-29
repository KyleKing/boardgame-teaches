#import "../../template/teach.typ": *

#show: teach-sheet.with(
  title: [Veiled Fate: practice the teach],
  meta: [rehearse alone, then use the same demo at the table · base game · no one has timed this yet],
  legend: false,
)

#section[The ladder]

Do the cheapest step that can still find a mistake.

#table(
  columns: (auto, 1.1fr, auto, 2fr),
  inset: 2.8pt,
  align: (center, left, center, left),
  [], [*Step*], [*Limit*], [*What it finds*],
  [1], [*The demo,* silently], [5 min], [rules you have wrong],
  [2],
  [*Out loud,* recorded],
  [10 min],
  [where you stall on the two front pages],

  [3], [*Two hands, one Age*], [25 min], [questions the sheet can't answer],
  [4], [*Rivals,* two Ages], [45 min], [what is worth doing, and why],
  [5],
  [*One listener*],
  [15 min],
  [what they didn't hear: ask the eight questions on the back],
)

After step 2, play it back once and mark every glance down and every "um, actually". Change at most three lines, then record again. Stop when a take needs no change.

#section[The demo: one Quest, two turns, every trap]

#do[Find Council of the Wise and put it in a region next to the City. Take these Fate cards from the deck: 2 Feathers, 1 Double Feather, 2 Scorpions. All Demis are in the City, on 0 Renown.]

#table(
  columns: (auto, 1.35fr, 2fr),
  inset: 2.8pt,
  [], [*Do*], [*Say*],
  [1],
  [*Pentha* to slot 1, vote Feather],
  ["I moved a Demi, so I vote. Face down. Does it mean Pentha is mine?"],

  [2],
  [*Naka* to slot 2, vote Scorpion],
  ["Same turn, second action. The arrow means the highest open slot. Pentha is locked now."],

  [3],
  [*Saghari* to the left of slot 3, vote Double Feather],
  ["Next player. Two slots share this icon: left is paid on Feathers, right on Scorpions."],

  [4],
  [*Klar* to the right of slot 3, vote Scorpion],
  ["Last slot, so it resolves now, before anyone else moves."],

  [5],
  [Add the last Feather, shuffle, reveal],
  ["The number is 1, so one other player I pick adds a card, then draws. Doubles count twice: Feathers, 4 to 2."],

  [6],
  [Pay the Feather side, top to bottom],
  ["Pentha can't go below 0, so goes to the back of the line. Naka gains 1. Saghari gains 1 and goes in front. Klar gets nothing."],

  [7],
  [Smite *Saghari*, for 2 cards],
  ["Saghari keeps the Renown, but drops behind Naka. Ties go to the front, so Naka now leads."],
)

Finish with: "Four Demis moved. Whose do you think is mine?" Then deal.

#text(
  size: 8pt,
  fill: muted,
)[Checked by `node scripts/veiled-fate-sim.mjs demo`. The slots are read from a review photo of the card. #gap[slot order on your copy of Council of the Wise]]

#new-sheet[Back · playing several hands alone]

#section[Two hands, one Age]

You can't bluff yourself, so don't try. Two open hands are for the rules.

#do[Set up for two players and play only Age III, with its Age card. Keep both hands face up, and both Demi cards too.]

- Each hand plays to win. Say every action out loud, as if to a new player
- Use each God Power once, even when it's a bad idea
- When you need a rule, start a timer. If the sheet takes more than ten seconds, write the question down
- Stop at the end of the Age. The next pass is worth more than the next Age

Three hands add the Quest vote where you pick who adds a card. More than three only adds bookkeeping.

#section[Eight questions for your listener]

Ask after the teach, before the first turn. Anyone may answer. A miss is a line to fix, not a slow player.

+ How do you win?
+ Whose Demi may you move?
+ What must you do when a Demi lands on a Quest?
+ Are Feathers good?
+ What are your cards for, and what happens when they run out?
+ A Quest just filled. What happens, and when?
+ Where does a smited Demi go, and what does it lose?
+ How does an Age end?

*Answers:* #h(2pt) (1) your secret Demi has the most Renown after three Ages, or when any Demi passes 12. (2) Anyone's. (3) Vote, one card, face down. (4) It depends on the slot. (5) Votes and God Powers. You Rest for the Age. (6) It resolves at once, and the player who filled it picks who adds cards. (7) The Abyss. No Renown, but its place in line. (8) Everyone Rests, or every Quest is done.

#section[How long will it take?]

#table(
  columns: (1fr, ..range(7).map(_ => auto)),
  align: (left, ..range(7).map(_ => center)),
  inset: 2.8pt,
  [*Players*], [2],
  [3], [4],
  [5], [6],
  [7], [8],
  [Turns each], [19],
  [18], [15],
  [14], [15],
  [13], [11],
  [Turns in all], [38],
  [54], [60],
  [70], [90],
  [91], [88],
)

At a minute a turn, four players need an hour after the teach. Two filmed two-player games ran 44 and 86 minutes. To cut it, play only Ages II and III: 10 turns each with four, instead of 15. #ontrial

#text(
  size: 8pt,
  fill: muted,
)[Simulated, 150 games a column. Bots don't talk, and this game is mostly talk.]
