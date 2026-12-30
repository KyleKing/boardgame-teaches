#import "../../template/teach.typ": *

#show: teach-sheet.with(
  title: [Risk: Europe with Regents],
  meta: [#ontrial · a card-driven opponent · solo, or in place of the mercenaries with 2 or 3 players],
  legend: false,
)

A Regent rules a kingdom, buys crowns, and can win. Nobody bids for it. This version goes with the official setup for four kingdoms. For the free cities rules, use `solo.typ`.

#section[Set up]

#rule[Fill the table to four kingdoms.][Use the four-player setup, with no mercenaries. Sit Regents between people. Draw a color at random for who goes first.]

#rule[Give each Regent][its color's pieces, 5 coins, 1 crown, 1 castle, and eight Regent cards, shuffled face down.]

#table(
  columns: (1fr, auto, auto, auto, auto, auto),
  align: (left, center, center, center, center, center),
  inset: 3.5pt,
  [*Cards*], [*Crown*], [*Troops*], [*March*], [*Roads*], [*Storm*],
  [Easy, and your first game], [0], [3], [2], [2], [1],
  [Normal], [1], [2], [2], [2], [1],
  [Hard], [2], [1], [2], [2], [1],
)

#rule[A Regent places][on Rome if it's free, or else the free gold city with the highest tax value. Put 5 footmen there and 5 on adjacent land, next to an empty city if possible. It takes the tax value in coins as normal.]

#section[Each round]

On a Regent's turn, flip its top card and do it: two cards a round. Reshuffle all eight after round 4.

#section[When a Regent moves]

#rule[Who goes.][Everyone in the army except 2 units in a city, or 1 elsewhere. Footmen stay behind first. Armies in a dispute don't move.]

#rule[Where.][Take the first line it can do:]

+ An empty city. Rome first, then the highest tax value
+ An enemy city, if the movers outnumber the defenders by 2 or more. Pick on whoever has the most crowns, then Rome, then the highest tax value
+ Empty land next to a city it doesn't hold
+ Enemy land next to a city it doesn't hold, if the movers outnumber it by 2 or more
+ Nothing to take: move its biggest army that has no enemy beside it up to 2 territories through its own land, to join whichever of its territories faces the biggest enemy army

If several armies could go, send the bigger one. Roll any other tie. A castle still needs a Siege Weapon, and all other rules are normal.

- It ignores city bonuses and never takes the First Player Marker
- It loses its cheapest units first. With a castle, it re-rolls the first rank where fewer than half its dice hit

#new-sheet[Regent cards · cut apart, one sheet per Regent]

#let card(name, count, body) = block(
  width: 100%,
  height: 1.38in,
  inset: 7pt,
  stroke: (paint: luma(60%), thickness: 0.5pt, dash: "dashed"),
)[
  #text(weight: "bold", size: 11pt)[#name] #h(1fr) #text(
    size: 7pt,
    fill: muted,
  )[#count]
  #v(1pt)
  #set text(size: 8.5pt)
  #body
]
#let crown = n => card([Crown], [Regent · #n of 2])[
  *Tax.* Then it buys a crown card if it has 10 coins, or saves if it doesn't.

  If it already bought one this round, or none are left, do Troops instead of buying.
]
#let troops = n => card([Troops], [Regent · #n of 3])[
  *Tax.* Then spend everything in its city beside the biggest enemy army: 3 footmen and 1 cavalry for each 6 coins, then footmen.
]
#let march = n => card([March], [Regent · #n of 2])[
  *+3 footmen* in its city beside the biggest enemy army.

  *Move once.*
]
#let roads = n => card([Roads], [Regent · #n of 2])[
  *Move twice.* Choose the second move after finishing the first.
]
#let storm = card([Storm], [Regent · 1 of 1])[
  *+1 Siege Weapon* in its biggest army.

  *Move once.*
]

#grid(
  columns: (1fr, 1fr),
  crown(1), crown(2),
  troops(1), troops(2),
  troops(3), storm,
  march(1), march(2),
  roads(1), roads(2),
)

#new-sheet[Playing alone, and a second Risk box]

#section[Playing alone]

You against three Regents, with two coronations. Beat all three totals to win. Simulated players win about half their games on Easy, a quarter on Normal, and one in six on Hard. New players who skip crown cards almost never beat Normal, so start on Easy.

Flip each Regent's card only when its turn comes. For a shorter first try, stop at the first coronation.

#section[What a second Risk box adds]

A current Hasbro box has 5 armies of 40 infantry, 12 cavalry, and 8 artillery. A Regent never buys archers, so one classic army covers it: infantry are footmen, cavalry are cavalry, artillery are Siege Weapons. #gap[counts in your box, and that the pieces fit the map]

#rule[A fifth kingdom.][Seat a fifth person or Regent in a spare color. Everyone starts with one gold city and 10 footmen. Use coins as its crowns and any marker as its castle. Two coronations suits this best, because it needs no new target. A fifth person needs a set of order cards, so a Regent is easier. Expect about twice the battles of a four-player game.]

#rule[Neutral towns.][Put 2 footmen of a spare color in every city that is empty after setup. They only defend, and they never tax or move. This ends the free land grab, and makes about twice the battles too. Skip it on a two-hour night.]

#rule[A spare color for the mercenaries,][so they never look like a missing player.]

#section[Tuning a Regent]

Change one thing, play, then decide.

#exception[Too strong or weak][swap a Crown card for a Troops card, or back]
#exception[Too passive][let it attack when it outnumbers by 1]
#exception[Its cities fall too easily][leave 3 units behind]

#section[Simulated, 300 games a cell]

#table(
  columns: (1fr, auto, auto, auto, auto),
  align: (left, center, center, center, center),
  inset: 3.5pt,
  [*A Regent wins*], [*Fair share*], [*Easy*], [*Normal*], [*Hard*],
  [1 player, 3 Regents], [75%], [50%], [77%], [84%],
  [2 players, 2 Regents], [50%], [28%], [56%], [70%],
  [3 players, 1 Regent], [25%], [8%], [24%], [37%],
)

*Expect more fighting,* so allow extra time: about 11 battles with three players, 14 with two, and 17 alone. Mercenary games average 8 with three players and 5 with two.

#text(
  size: 8pt,
  fill: muted,
)[From `scripts/risk-europe-sim.mjs`. The people are bots that look one round ahead, and nobody has played this at a table. A person who learns a Regent's habits should do better.]
