#import "../../template/teach.typ": *

#show: teach-sheet.with(
  title: [Forest Shuffle with everything],
  meta: [base, Alpine, Woodland Edge, and the 15 new and rare cards · how many cards leave the deck, and whether to choose which · source ids in `sources.md`],
  legend: true,
)

#section[Short answer]

Shuffle everything, remove the official number at random, and leave the deer alone. Mixing everything already thins them, by more than a quarter with 2 players and by about a fifth with 3 to 5. If something needs trimming in the full mix, it is butterflies, because each expansion adds more of them and makes the full set worth more.

#section[#official Cards to remove, all four sets]

#table(
  columns: (1fr, auto, auto, auto, auto),
  align: (left, center, center, center, center),
  [], [*2P*], [*3P*], [*4P*], [*5P*],
  [Alpine and Woodland Edge], [90], [60], [45], [30],
  [One more per new and rare card used], [+15], [+15], [+15], [+15],
  [*Remove in total, from 245*], [*105*], [*75*], [*60*], [*45*],
  [Cards left to play with], [140], [170], [185], [200],
)

Totals include the 10 cards returned unseen. Leave the winter cards out while you count.

#section[What mixing does by itself, 2 players]

#table(
  columns: (1fr, auto, auto, auto),
  align: (left, center, center, center),
  [*Expected in the deck*], [*Base*], [*Two expansions*], [*Everything*],
  [Deer, 14 cards], [11.3], [8.5], [8.0],
  [Wolves, 4 cards], [3.2], [2.4], [2.3],
  [Butterflies, 20 then 28 then 29], [16.2], [17.0], [16.6],
  [Best butterfly set], [20 for 5], [55 for 7], [80 for 8],
)

The deck you play with is about the same size each time (128, 140, 140), so fewer deer means fewer deer per game. A wolf scores 5 for each deer, so it loses twice: fewer wolves, and fewer deer for each one.

Elk is left out of the deer row, because we couldn't check whether it carries the deer symbol. If it does, the last column is 8.6. #gap[the symbol on Elk]

Every butterfly species survives the cut in 85% of 2P games with two expansions. All 8 survive in 45% of games with everything, because Brimstone is a single card.

#new-sheet[Optional trims, ours and untested, then a faster way to count]

#section[#housemade How to trim without changing the deck size]

Set the named cards aside first, then count them toward the official number and remove the rest at random. Most named animals share a card with another animal, so check what else leaves with them.

#section[#housemade Butterfly trim, for everything mixed]

Set aside *Brimstone* (Marsh Cinquefoil leaves with it), *1 Gentian*, and *1 Stinging Nettle*. Remove 102 more at random with 2 players.

- Without Brimstone the top set is 7 for 55, not 8 for 80
- Gentian pays 3 for each butterfly, and Nettle pays 2 and holds any number of them. Both drop from 3 copies to 2
- *Try it if* a butterfly player has won twice running with a set of 6 or more
- *Drop it if* nobody collects butterflies afterward

One forum poster suggested cutting Gentian from 3 copies to 1 (S11). This is gentler, and neither has been tested.

#section[#housemade Deer trim, for the base game with 2 players]

Set aside *1 Wolf*, *1 Roe Deer*, *1 Red Deer*, and *1 Fallow Deer*. Remove 26 more at random.

That leaves about 2.5 wolves and 9.1 deer in the deck, close to the two-expansion mix. So it borrows the effect of the expansions and adds nothing new. *Don't use it with the expansions,* or you thin the deer twice.

- *Try it if* the same deer and wolf hand keeps winning at 2 players
- *Drop it if* wolves stop being worth their cost

#section[Without counting to 105]

The Woodland Edge rulebook suggests splitting the deck into equal piles and removing some. These counts are ours. Split all 245 cards, and don't return 10 first, because the piles already cover them:

#table(
  columns: (auto, 1fr),
  [2P], [5 piles. Remove 2, then 7 more cards],
  [3P], [4 piles. Remove 1, then 14 more cards],
  [4P], [4 piles. Remove 1],
  [5P], [5 piles. Remove 1, then put 4 cards back],
)

#pagebreak()

#section[#official Draft mode, where players choose what leaves]

This is the publisher's own way to remove cards on purpose. Return fewer cards at setup, then draft your starting hand:

#table(
  columns: (auto, auto, auto, 1fr),
  [], [*Base*], [*With expansion*], [*Each player, each draft round*],
  [2P],
  [20],
  [35],
  [3 rounds. Draw 5: keep 1, give 1, 1 to the clearing, 2 to the box],

  [3P],
  [10],
  [20],
  [2 rounds. Draw 6: keep 1, give 1 to each side, 1 to the clearing, 2 to the box],

  [4P],
  [0],
  [5],
  [1 round. Draw 9: keep 2, give 2 to each side, 1 to the clearing, 2 to the box],

  [5P],
  [0],
  [0],
  [1 round. Draw 7: keep 2, give 2 to each side, 1 to the clearing],
)

Everything stays face down until the end. No mulligan. It suits this question well: a player who fears wolves can box the ones they see.

#gap[the count for two or more expansions, which the publisher doesn't give] #housemade Both published columns are 10 below the usual random removal. The same step for everything mixed gives 85, 55, 40, or 25 for 2, 3, 4, or 5 players. The publisher doesn't say whether the 10 unseen cards also leave.

#section[Keep a record]

After each game write down the player count, sets used, trim used, and each player's points from deer and wolves, butterflies, and everything else. Ten games won't prove balance. They will show whether one plan wins every time at your table.
