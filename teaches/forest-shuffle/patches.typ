#import "../../template/teach.typ": *

#show: teach-sheet.with(
  title: [Forest Shuffle expansion patches],
  meta: [patches keyed to the base spine · +N insert after step N · \~N amend step N · =N replace step N · #official / #fanmade · ° house rule],
  legend: false,
)

#section[Base spine (keys only)]

+ 1 Goal and the cards-as-money idea
+ 2 Setup
+ 3 Draw two or play one
+ 4 Trees and saplings
+ 5 Creatures in slots, effect then bonus
+ 6 Coached first turns
+ 7 Clearing and winter
+ 8 Scoring

#section[Cards to return at setup, all combinations]

Every row comes from the expansion rulebooks (S1 to S4). Rows marked "sum" add the 10 unseen cards to the table figure, and the totals match the solo counts and the publisher's 90 and 60 for both expansions (S4, S8).

#table(
  columns: (auto, 1fr, 1fr, 1fr, 1fr),
  align: (left, center, center, center, center),
  [], [2P], [3P], [4P], [5P],
  [Base only], [30], [20], [10], [none],
  [Alpine or Edge, one],
  [10 + 45 (sum 55)],
  [10 + 30 (sum 40)],
  [10 + 15 (sum 25)],
  [10 (sum 10)],

  [Alpine + Edge],
  [10 + 80 (sum 90)],
  [10 + 50 (sum 60)],
  [10 + 35 (sum 45)],
  [10 + 20 (sum 30)],
)

#official Edge rulebook hint for two expansions at 2P and 3P: instead of counting, shuffle everything, split into roughly equal piles, and remove one. 2P uses 5 piles and removes 2. 3P uses 4 piles and removes 1.

#section[#official Alpine]

#patch(
  "~2",
)[Shuffle Alpine into the base deck, return 10 cards unseen, then remove 45, 30, 15, or none for 2, 3, 4, or 5 players (S2).]

#patch(
  "~4",
)[Alpine Larch and Swiss Pine are two new tree colours. They are easy to confuse with base colours, so check the symbol before claiming a bonus (S5, fan tip).]

#patch(
  "~5",
)[The Mountain Hare scores with the European Hares but takes its own slot and shares it with nobody (S2). Example in the rulebook: 4 European Hares and 2 Mountain Hares score 36.]

#patch(
  "~5",
)[Bearded Vulture is a third card that puts cards in your cave, after Brown Bear and Raccoon. Use the effect after paying. It scores per card in your cave (S2).]

#patch(
  "~8",
)[Oak and Strawberries still need 8 different tree species, even with the two new ones (S2). Butterfly sets grow to 6 different with the Phoebus Apollo (S2).]

#section[#official Woodland Edge]

#patch(
  "~2",
)[Same removal as Alpine for one expansion (S3). With both expansions use the table above.]

#patch(
  "~5",
)[Shrubs have a slot on each of four sides like trees and a permanent effect like mushrooms. Neither tree nor mushroom. The shrub effect applies when you use the shrub's bonus (S3). Cards that say tree (ants, mushrooms, Fat Dormouse) skip shrubs, the most common shrub confusion (S20).]

#patch(
  "~5",
)[Bee Swarm and Eurasian Magpie: do the effect after paying. If one card sits in the clearing, the Magpie takes only that one. Stinging Nettle refers to the tree or shrub it sits on (S3).]

#patch(
  "~4",
)[Water Vole: after each sapling you play, put a deck card in the clearing, as for a tree (S3).]

#patch("~8")[There are 7 different butterflies only with both expansions (S3).]

#section[#official Exploration: Special caves]

#patch(
  "+2a",
)[After the deal, put the 5 special caves in the middle. In reverse play order each player takes one, leftovers go to the box. They replace the base caves (S4).]

#patch(
  "~8",
)[Each cave still scores 1 per card. Collectors' Cave 2 per card. Bat Cave +3 per bat. Lonely Cave 5 if empty. Smugglers' Cave takes a paid card each time you trigger a bonus. Storage Cave draws a card the first time you place in it each turn (S4).]

#section[#official Exploration: Around the Globe]

#patch(
  "~2",
)[Shuffle in any of the 15 new and rare cards. Return the player-count cards plus one per new and rare card used (S4). The table figures already include the 10 unseen cards, because the publisher's own solo counts of 30, 55, and 90 match them (S4).]

#patch(
  "~2",
)[Even-deal option: instead, deal 2 random new and rare cards to each player. Everyone starts with 8 cards (S4).]

#patch(
  "~4",
)[Mistletoe on a tree turns it face down, and it counts as a sapling for the rest of the game (S4). Palm Tree is a new species with its own symbol.]

#patch(
  "~8",
)[Moor Birch, Turkey Oak, and O Christmas Tree count as Birch, Oak, and Silver Fir but may score differently. Brimstone gives 8 different butterflies only with all three expansions. Fire Salamander caps at 25 and Say's Firefly at 20 however many you own (S4).]

#section[#official Exploration: Alone in the Forest (solo)]

#patch(
  "=1",
)[Beat a challenge, not a person. You play Anna, a card-driven opponent, and she scores nothing. Pick one of 12 challenges at bronze, silver, or gold. Each needs both its goal and its minimum score (S4).]

#patch(
  "~2",
)[Return cards as a 2-player game: 30 for base, 55 with Alpine, 90 with Alpine and Edge. Use one winter card, shuffled into the last 10 cards. Deal 6 to hand, 5 to the clearing. You go first (S4). #gap[Edge alone without Alpine, not listed]]

#patch(
  "=3",
)[Anna's turn: reveal an Automa card. Add the shown number of deck cards to the clearing on the right, then remove the shown number from the left or right per its arrow, then return the top deck card to the box. Close gaps without reordering (S4).]

#patch(
  "~8",
)[Lindens score 3 each only with 3 or more. Great Spotted Woodpecker scores 10 only with 10 or more trees (S4).]

#section[Combinations checked]

Checked against the rulebooks only. Nobody here has played any of them.

#patch(
  "~2",
)[#official Alpine + Edge: use the two-expansion row above. The publisher warned that heavy removal may leave too few cards of a colour to trigger bonuses (S8).]

#patch(
  "~2",
)[#official Alpine + Edge + new and rare cards: two-expansion row, plus one per new and rare card (S4). With all 15 that is 105, 75, 60, and 45 for 2, 3, 4, and 5 players. See `all-expansions.typ`.]

#patch(
  "~8",
)[#official Alpine + Edge: 7 different butterflies. All three expansions with Brimstone: 8 (S3, S4).]

#patch(
  "~2",
)[° Choose your own removal count#houserule[The publisher said physical players may use house rules for how many cards to keep when mixing expansions (S8). No number was given.] when mixing everything.]

#section[#fanmade Variants, not rules]

#patch(
  "~8",
)[Three Winters scores in three short rounds instead of once at the end. Fan variant, BGG thread 3318469. #gap[rules not read]]

#patch(
  "=1",
)[Fan solo mode "The Forest" against an AI opponent, BGG thread 3173208. #gap[rules not read, BGG blocked]]

#patch(
  "~1",
)[Unofficial goal cards for multiplayer, BGG file 281986. See the balance sheet for the 2-player variant as relayed.]
