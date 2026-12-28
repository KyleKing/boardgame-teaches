#import "../../template/teach.typ": *

#show: teach-sheet.with(
  title: [Risk: Europe, three players in two hours],
  meta: [use with the three-player setup on the patch sheet · house rules marked °, on trial until we've played them],
  legend: false,
)

#section[Say this before round one]

#say[Round eight is the last round. Most crowns wins, or eight crowns wins sooner.]

#say[Ten coins buys a crown nobody can ever take back. If you can't take a city this round, that's how you score.]

#section[Four changes (#housemade)]

#rule[1 · A fixed end.][Play stops after round 8, which is twice through your order cards. If the clock reaches 1:35 first, the next round to start is the last. Announce the last round before anyone places orders.]

#rule[2 · Most crowns wins.][Break ties the official way: most territories, then most coins, with the First Player Marker worth 10. The mercenaries still can't win.]

#rule[3 · One minute to plan.][Everyone picks both cards at once. When the timer ends, anyone not ready places two cards without more thought.]

#rule[4 · Bid on a count of three.][One bid each for the mercenaries, no table talk once hands are out. Ties roll off as normal.]

#section[Clock]

#table(
  columns: (auto, 1fr),
  [*By*], [*You should have finished*],
  [0:25], [Teach, bids, and the two-city draft],
  [0:45], [Round 2],
  [1:05], [Round 4. Everyone takes back all eight cards],
  [1:25], [Round 6],
  [1:45], [Round 8, then count crowns],
)

This allows ten minutes a round, and the 1:35 cutoff holds two hours if rounds stay under about 12. Behind at 1:05? Say so, and expect the clock to end it.

#section[Roll big battles faster, same odds]

Footmen against footmen only: while the attacker has 5 or more and the defender 4 or more, roll two general attacks side by side. Use 10 of the 12 dice in two separate groups. Ten against ten drops from about 8 throws to 5.

#new-sheet[Why three-player games run long]

#section[The crowns can run out before anyone wins]

The board holds 16 crowns: 15 cities, with Rome worth two. The eight crown cards are the only others.

#table(
  columns: (1fr, auto),
  align: (left, center),
  [*Three evenly matched players, target 8*], [*Crowns each*],
  [Nobody buys crown cards], [4.7],
  [All eight cards bought], [7.3],
  [All eight bought, mercenaries wiped out], [8.0],
)

The first two rows assume the mercenaries keep only the two cities they start with. Unless the mercenaries are wiped out, an even game leaves nobody at 8, so cities change hands until someone breaks away. One family stopped after two and a half hours at 5, 4, and 3 crowns, with 4 for the mercenaries. They had bought no crown cards.

#section[What stretches a game, and what answers it]

#exception[Even players][crowns move between you and the total doesn't grow. Buy crown cards, and stop at round 8]
#exception[Everyone hits the leader][expect it at 6 or 7 crowns. A purchased crown survives it, a city may not]
#exception[Mercenaries used as a wrecking ball][whoever pays can undo a round of someone else's work. The fixed end limits how often]
#exception[Slow planning][a first game is worst. Read the cards before round one, then use the timer]
#exception[Big footman stacks][more throws per battle. Roll in pairs, or mix in archers and cavalry]

#section[What this costs you]

A fixed end means the last round is a scramble, and more games are decided on crowns held than on reaching 8. If that keeps happening, try a target of 7 before adding rounds.

Leave Kingdom Missions out of a timed game. That variant removes the crown purchase, which is the steadiest way to finish.

#text(
  size: 8pt,
  fill: muted,
)[Play reports and links are in `sources.md`. Crown shares and throw counts come from `scripts/odds.mjs`. The minutes are a target, not measurements.]
