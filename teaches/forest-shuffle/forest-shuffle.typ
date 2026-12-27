#import "../../template/teach.typ": *

#show: teach-sheet.with(
  title: [Forest Shuffle],
  meta: [Lookout, Kosch · 2 to 5 players · about 60 min · most points when the third winter card appears · base game, rules dated 2026-02],
  legend: true,
)

#beat(key: "1", [Goal, and the one idea that runs the game])[
  Build a forest of trees and the creatures living on them. Most points when the third winter card appears wins. The winter cards sit in the bottom third of the deck, so the end is near but never exact.

  #say[Your hand is your money and your future points. Every card you play costs other cards from your hand, and those go to the middle where your opponents can take them.]

  That is the keystone: the cards you pay with feed the shared clearing. Every later rule is a variation on it. Tell them it is a learning game and that scoring is printed on the cards, so nobody needs to memorise it.
]

#beat(key: "2", [Setup, in one breath])[
  Everyone gets a cave card and 6 cards from the deck. Clearing board in the middle, 14 reference cards beside it. Winter cards are already hidden in the bottom third of the deck.

  #do[Build the deck before anyone sits: set the 3 winters aside, shuffle the rest, return unseen cards to the box, split into three equal piles, shuffle two winters into one pile, put the third winter on top of it, and stack that pile at the bottom.]

  #branch[2P][return 30 cards] #branch[3P][return 20] #branch[4P][return 10] #branch[5P][return none]
]

#beat(key: "3", [Your turn is one of two things])[
  #say[Draw two cards, or play one card. That is the whole turn.]

  Draw two: take each one either from the top of the deck or from the clearing, face up for all to see. Hand limit is 10.

  #do[Do not explain the 10-card clearing wipe or winter yet. Both fire on their own.]
]

#beat(key: "4", [Trees come first, so play one together])[
  #do[Everyone looks at their hand. Ask who has a tree.]

  A tree card has a cost in its top left. Pay by putting that many other cards from your hand face up into the clearing. Then play the tree face up in front of you and flip one card from the deck onto the clearing.

  #say[No tree in hand? Any card can go face down as a sapling. It is a tree with four slots, no cost, no species, no points.]
]

#beat(key: "5", [Creatures go around trees])[
  Most cards are split in two. Pick the half you want, pay only that half's cost, and slide the other half under a tree's matching side: top, bottom, left, or right. One card per side.

  #say[The side tells you where it lives. Birds and butterflies on top, plants and mushrooms below, big animals and bats to the left and right.]

  When it lands, do its effect first, then its bonus if you earned it. A bonus appears only when every card you paid with has the same tree colour as the card you played. Walk one example with real cards.
]

#beat(key: "6", [Coached first turns, open hands])[
  Turn 1 for everyone: play a tree, or draw two if you have none. Say your thinking aloud as you do yours.

  Turn 2: now there are cards in the clearing. Ask each person, "deck or clearing?" That choice is the game. Taking from the clearing shows the table what you want. Taking from the deck is blind.

  Players are doing within two minutes. The scoring is revealed by reading cards, never by lecture.
]

#beat(key: "7", [Clearing and winter, when they happen])[
  At the end of any turn where you played a card, if 10 or more cards sit in the clearing, wipe the clearing into the box.

  Winter cards are placed aside when drawn and replaced. The third one ends the game immediately, mid-turn.

  #say[The game ends when the third winter card shows up. You may not finish your turn.]
]

#beat(key: "8", [Scoring is a reveal])[
  Add up the points on every card you can see in your forest. Plus one point for each card under your cave. Highest wins, ties share.

  Walk one scored card aloud at the end of the first game. The rulebook's example: three European Hares score 9 together.
]

#strategy[
  Cards are currency, so the real question each turn is whether a card is worth more as a payment or as a play. Every play also hands the table a card, so a big turn costs you something.

  Points come from stacking one family: many of the same tree, many hares, many bats, a set of butterflies. A lone card of a family scores little. Pick a family early and let it pay you.

  ◇ Community view, not the rulebook: deer and wolves are the highest-scoring cards, strongest at 2 players, and you likely lose if the opponent gets them all. See the balance sheet before you decide the game is broken.
]

#new-sheet[Back · rules first, then the genuine exceptions]

#section[These answer most questions]

#rule[Hand limit is 10.][You may not discard to make room.]

#rule[One card per side of a tree.][Unless a card says any number may share the slot (the Hares and the Common Toad).]

#rule[Pay only for the half you play.][The hidden half is gone for the rest of the game.]

#rule[Effect first, then bonus.][A bonus needs every payment card to show the same tree colour. For split cards, either half may carry that colour.]

#rule[A sapling is a tree with four slots][and nothing else. It has no species, so it never counts toward a set of different trees (S18).]

#rule[Mushrooms act from your next turn on.][They trigger when a card goes into the slot or onto the symbol they name.]

#rule[The cave only fills from card effects.][There is no action to put cards there. Each is worth 1 at the end.]

#section[Genuine exceptions, sorted by when they fire]

#exception[Start of turn, 9 cards in hand][drawing gives you one card, not two. At 10 you cannot take the draw action]

#exception[You play a tree][flip a card onto the clearing straight after paying. A sapling also counts]

#exception[That flipped card is a winter][place it beside the clearing and flip a replacement. Third winter ends the game]

#exception[Paying cost][card goes face up into the clearing for anyone to take]

#exception[Free placement effect][a creature placed this way pays no cost and gives you no effect or bonus (S5, S17). The most common missed rule online]

#exception[Extra-turn effect or bonus][finish this turn in full, including the clearing check, then take another]

#exception[Clearing reaches 10 cards at the end of your turn][all of them go to the box, and nothing is reshuffled]

#exception[Third winter appears][game ends immediately and the active player does not finish the turn]

#exception[Tied score][shared victory]

#exception[Hand with no tree at the start][no redraw. The publisher removed the old mulligan (S16), so play any card face down as a sapling]

#exception[Card-specific scores][read the card or the reference card. Printed text beats this sheet #gap[digital appendix URL, not retrieved]]

#section[Player counts]

#branch[2P][30 cards leave unseen, so nobody knows what is missing.]
#branch[5P][Whole deck in play, nothing returned.]

#section[Sources]

Rulebook S1 in `teaches/forest-shuffle/sources.md`. Balance and house rules are in `balance.typ`, expansion edits in `patches.typ`.
