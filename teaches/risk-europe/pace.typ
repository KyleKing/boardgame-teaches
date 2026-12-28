#import "../../template/teach.typ": *

#show: teach-sheet.with(
  title: [Risk: Europe in two hours],
  meta: [two house rules on trial °? · 2 to 4 players · use one, and say so before you start],
  legend: false,
)

#section[Say this either way]

#say[Ten coins buys a crown nobody can take back. You can buy one a round, and only three of your eight cards can Tax or Spend.]

#section[°? Two coronations · try this one first]

There is no crown target. You always play eight rounds.

#rule[1 · First coronation.][After the battles of round 4, write down everyone's crowns. Then take back all eight cards.]

#rule[2 · Second coronation.][After the battles of round 8, write down crowns again and double them.]

#rule[3 · Highest total wins.][Break ties by crowns now, then territories, then coins, with the First Player Marker worth 10.]

#rule[4 · Three players: bid for the mercenaries in rounds 1 and 5 only.][Bid after placing orders. The winner runs that army for four rounds. With two players, bid every round as normal.]

#table(
  columns: (1fr, auto, auto, auto),
  align: (left, center, center, center),
  [*Example*], [*Round 4*], [*Round 8, doubled*], [*Total*],
  [Ana], [6], [5 #sym.times 2], [16],
  [Ben], [4], [7 #sym.times 2], [*18*],
)

*Why:* games can stall for hours or end before anyone fights. *Drop it if* round 8 feels decided at round 4, or you miss the race.

#section[°? The race, with a stop · closest to official]

Play to 7 crowns with four players, 8 with three, 10 with two. If nobody has won after round 8, stop. Most crowns wins, with the same tie-breakers. Expect 5 or 6 rounds and less fighting.

*Why:* some tables never reach the target. *Drop it if* the stop often lands on a tie.

#section[Keep it moving]

- One-minute timer for choosing cards
- If 1:35 passes, the next round to start is the last. With coronations, it is the second one
- In a footmen-only battle, while the attacker has 5 or more and the defender 4 or more, roll two general attacks side by side in separate groups of 5 dice. The odds are the same

#new-sheet[Timing log · one a night]

#do[Start a stopwatch as the teach begins. Each round, write the time when cards are down, and again when the last battle ends. Target is a guess at 11 minutes a round.]

#let blank = (columns, rows) => table(
  columns: columns,
  align: center,
  stroke: hairline,
  inset: 5pt,
  ..rows.flatten()
)

#blank(
  (auto, auto, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr),
  (
    (
      [*Round*],
      [*Target*],
      [*Cards down*],
      [*Round ends*],
      [*Battles*],
      [*A*],
      [*B*],
      [*C*],
      [*D*],
    ),
    ([Teach], [0:25], [], [], [], [], [], [], []),
    ..range(1, 9).map(n => {
      let m = 25 + 11 * n
      let time = (
        str(calc.quo(m, 60))
          + ":"
          + if calc.rem(m, 60) < 10 { "0" }
          + str(calc.rem(m, 60))
      )
      let label = if n in (4, 8) { [*#n* ♛] } else { [#n] }
      (label, [#time], [], [], [], [], [], [], [])
    }),
  ),
)

A to D are crowns, and a mercenary army or Regent takes a column too. Tally battles as you roll them.

#v(4pt)
Date: #h(1fr) Players: #h(1fr) New to it: #h(1fr) \
#v(4pt)
#sym.ballot Two coronations #h(1fr) #sym.ballot Race with a stop #h(1fr) #sym.ballot Regents: #h(1fr) \
#v(4pt)
Crown cards bought: #h(1fr) Winner: #h(1fr) Totals: #h(1fr)

#section[Then answer these]

+ What was slowest: choosing cards, taking turns, or battles?
+ Did it feel finished, or cut off?
+ Did the first coronation change what anyone did in rounds 5 to 8?
+ When did you know who would win?
+ Keep, change, or drop the rule? Change one thing at a time.

#new-sheet[Why games run long · for the curious]

#section[Three players, simulated]

#table(
  columns: (1fr, auto, auto),
  align: (left, center, center),
  [*Rounds: quick tenth / typical / slow tenth*],
  [*All buy crown cards*],
  [*Nobody does*],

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
  [*Three players who buy crown cards*], [*Race*], [*Coronations*],
  [Cities taken in battle, per game], [2.5], [3.8],
  [Tied on the final count], [17%], [13%],
  [Leader after round 4 goes on to win], [70%], [64%],
)

#text(
  size: 8pt,
  fill: muted,
)[200 games a cell from `scripts/risk-europe-sim.mjs`, so small gaps between columns may be chance. The players are bots that look one round ahead. Nothing here measures minutes. Reports and limits are in `sources.md`.]
