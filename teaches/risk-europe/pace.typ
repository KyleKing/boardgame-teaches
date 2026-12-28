#import "../../template/teach.typ": *

#show: teach-sheet.with(
  title: [Risk: Europe in two hours],
  meta: [our own rules marked °, on trial until we've played them · use with the 2 or 3 player setup on the patch sheet],
  legend: false,
)

#section[Pick your column (#housemade)]

#table(
  columns: (1fr, auto, auto, auto),
  align: (left, center, center, center),
  [], [*2 players*], [*3 players*], [*4 players*],
  [Crowns to win, official], [10], [8], [7],
  [*Crowns to win tonight*], [*9*], [*7*], [*6*],
  [*Last round*], [*14*], [*10*], [*8*],
  [Mercenaries], [stand still], [stand still], [none],
)

#rule[1 · A fixed end.][Stop after the last round in your column. If the clock passes 1:35 first, the next round to start is the last. Say so before anyone places orders.]

#rule[2 · Most crowns wins at the end.][Break ties the official way: most territories, then most coins, with the First Player Marker worth 10.]

#rule[3 · Mercenaries stand still.][Set up their cities, footmen, and castle as normal. They get no coins and no order deck, take no turns, and nobody bids for them. They defend when attacked, and still can't win.]

#rule[4 · One minute to plan.][Everyone picks both cards at once. When the timer ends, place two cards and go.]

#section[Say this before round one]

#say[Ten coins buys a crown nobody can take back. Only three of your eight cards can Tax or Spend, so plan for it.]

#section[Clock for three players]

#table(
  columns: (auto, 1fr),
  [*By*], [*You should have finished*],
  [0:25], [Teach, bid, and the two-city draft],
  [1:00], [Round 4. Everyone takes back all eight cards],
  [1:25], [Round 7],
  [1:50], [Round 10, then count crowns],
)

#section[Roll big battles faster, same odds]

Footmen against footmen only: while the attacker has 5 or more and the defender 4 or more, roll two general attacks side by side, in two separate groups of 5 dice. Ten against ten drops from about 8 throws to 5.

#new-sheet[Why games run long · for the curious]

#section[Three players, simulated]

#table(
  columns: (1fr, auto, auto, auto),
  align: (left, center, center, center),
  [*Rules*], [*Typical round it ends*], [*Slowest tenth*], [*Under 2 hours*],
  [Official], [15], [25 or more], [16%],
  [Nobody buys crown cards], [usually none by 40], [none by 40], [0%],
  [Everyone hits the leader], [15], [29 or more], [14%],
  [No luck in battles], [16], [29 or more], [16%],
  [One extra Tax or Spend card], [10], [20 or more], [42%],
  [Play to 7], [10], [17 or more], [44%],
  [Mercenaries stand still], [11], [21 or more], [61%],
  [*All of tonight's rules*], [*8*], [*10, the last*], [*100%*],
)

#section[What it means]

#exception[Crown cards are the engine][the board holds 16 crowns, so three even players get about 5 each. Without cards, cities just change hands]
#exception[Your deck rations the economy][three Tax or Spend cards in every four rounds. Waste one and a crown slips a whole cycle]
#exception[Mercenaries cost time twice][two extra turns and an auction each round, and they undo progress. Standing still saves about 3 minutes a round]
#exception[Bad dice hardly matter][one battle hurts, but luck doesn't make the game longer]
#exception[A stop alone isn't enough][at 8 crowns, only 6% of games are won by round 8. Lowering the target is what lets someone win outright]

#section[Limits]

With tonight's rules, 84% of simulated three-player games reach 7 crowns by the end of round 10. That falls to 57% if people rarely buy crown cards.

#text(size: 8pt, fill: muted)[300 games a row from `scripts/risk-europe-sim.mjs`. The players are simple bots and the minutes are guesses, so trust the order of the rows more than the numbers. Real play reports are in `sources.md`.]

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
  ..range(1, 15).map(n => ([#n], [], [], [], [], [], [])),
))

#v(4pt)
Players: #h(1fr) Teach ended: #h(1fr) Won by: target / last round #h(1fr)

#section[Then answer these]

+ Which round felt slowest, and was it planning, turns, or battles?
+ Did the last round feel like a finish or a cutoff?
+ Did anyone miss bidding for the mercenaries?
+ Score the teach with the eight questions in the `write-teach` skill. Fix anything below 4.

If two games in a row hit the last round, lower the target by 1. If one ends by round 5, raise it by 1.
