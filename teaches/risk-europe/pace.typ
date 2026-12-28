#import "../../template/teach.typ": *

#show: teach-sheet.with(
  title: [Risk: Europe in two hours],
  meta: [pick one of two ways to end the game · our own rules marked °, on trial until we've played them · 2 to 4 players],
  legend: false,
)

#section[Say this either way]

#say[Ten coins buys a crown nobody can take back. You can buy one a round, and only three of your eight cards can Tax or Spend.]

Tables that miss this can play for hours. Tables that use it usually finish.

#section[A · The race (official, plus a stop)]

Play to the official target: 7 crowns with four players, 8 with three, 10 with two. Expect 5 or 6 rounds, and not much fighting.

#rule[Stop after round 8 °][if nobody has won. Most crowns wins, then most territories, then most coins, with the First Player Marker worth 10.]

#section[B · Two coronations (#housemade)]

Always eight rounds, with more fighting. There is no crown target.

#rule[1 · First coronation.][After the battles of round 4, everyone writes down their crowns. Then take back all eight cards.]

#rule[2 · Second coronation.][After the battles of round 8, write down your crowns again and double them.]

#rule[3 · Highest total wins.][Break ties by crowns held now, then territories, then coins, as above.]

#rule[4 · Three players: bid for the mercenaries twice.][Bid in rounds 1 and 5, after placing orders. The winner runs that army for four rounds. With two players, bid every round as normal.]

#table(
  columns: (1fr, auto, auto, auto),
  align: (left, center, center, center),
  [*Example*], [*Round 4*], [*Round 8, doubled*], [*Total*],
  [Ana], [6], [5 #sym.times 2], [16],
  [Ben], [4], [7 #sym.times 2], [*18*],
)

#section[Clock]

Teach done by 0:25, round 4 by 1:10, round 8 by 1:55. That is 11 minutes a round. If 1:35 passes, the next round to start is the last, and in B it is the second coronation. Use a one-minute timer for choosing cards.

*Faster dice, same odds:* in a footmen-only battle, while the attacker has 5 or more and the defender 4 or more, roll two general attacks side by side in separate groups of 5 dice.

#new-sheet[Why games run long · for the curious]

#section[Three players, simulated]

#table(
  columns: (1fr, auto, auto),
  align: (left, center, center),
  [*Rounds: quick tenth / typical / slow tenth*], [*All buy crown cards*], [*Nobody does*],
  [Official], [5 / 6 / 8], [18 / 25+ / 25+],
  [Official, no luck in battles], [4 / 6 / 8], [17 / 25+ / 25+],
  [A free Tax when cards return], [5 / 5 / 7], [18 / 25+ / 25+],
  [One crown card per four rounds], [5 / 7 / 9], [18 / 25+ / 25+],
  [Play to 7, mercenaries stand still, stop at 10], [3 / 4 / 5], [6 / 10 / 10],
  [*Two coronations*], [*8 / 8 / 8*], [*8 / 8 / 8*],
)

#section[What it means]

#exception[Crown cards decide the length][the board holds only 16 crowns. Without cards, three players trade the same cities and rarely reach 8]
#exception[It matches real tables][one family quit after two and a half hours at 5, 4, and 3 crowns, having bought no cards. The simulation without cards stands at about 5, 4, and 3 after round 8. Another group bought crowns and finished in about three rounds without a battle]
#exception[Bad dice hardly change the length][they can still decide who wins]
#exception[Lower targets backfire][they rescue a stalled table, but a table that buys cards is done by round 4]

#section[What two coronations buy you]

#table(
  columns: (1fr, auto, auto),
  align: (left, center, center),
  [*Three players who buy crown cards*], [*A · Race*], [*B · Coronations*],
  [Cities taken in battle, per game], [2.5], [3.8],
  [Tied on the final count], [17%], [13%],
  [Leader after round 4 goes on to win], [70%], [64%],
)

#text(size: 8pt, fill: muted)[200 games a cell from `scripts/risk-europe-sim.mjs`, so small gaps between columns may be chance. The players are bots that look one round ahead. Nothing here measures minutes. Reports and limits are in `sources.md`.]

#new-sheet[Playtest log · fill in one a night]

#do[Write the clock time when each round ends, then everyone's crowns. M is the mercenaries.]

#let blank = (columns, rows) => table(
  columns: columns,
  stroke: hairline,
  inset: 5pt,
  ..rows.flatten()
)

#blank((auto, 1fr, 1fr, 1fr, 1fr, 1fr, 1.4fr), (
  ([*Round*], [*Time*], [*A*], [*B*], [*C*], [*D or M*], [*Cards sold*]),
  ..range(1, 9).map(n => ([#n], [], [], [], [], [], [])),
))

#v(4pt)
Players: #h(1fr) Teach ended: #h(1fr) Winner: #h(1fr)

#section[Then answer these]

+ Which version did you play, A or B, and did it feel finished or cut off?
+ Which round felt slowest: planning, turns, or battles?
+ In B, did the first coronation change what anyone did in rounds 5 to 8?
+ Score the teach with the eight questions in the `write-teach` skill. Fix anything below 4.
