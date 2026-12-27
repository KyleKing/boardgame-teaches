#import "../../template/teach.typ": *

#show: teach-sheet.with(
  title: [Fantasy Realms Deluxe modules],
  meta: [patches keyed to the base spine · +N insert after step N · \~N amend step N · =N replace step N · Cursed Hoard, promos, and Chaos],
  legend: false,
)

#section[Base spine (keys only)]

1 Goal · 2 The turn · 3 When it stops · 4 Open lap · 5 Score

#section[Which numbers tonight?]

#table(
  columns: (1fr, auto, auto),
  [*Setup*], [*Hand*], [*Cards in the middle to end*],
  [3 or more players], [7], [10],
  [3 or more, Extra Suits], [8], [12],
  [2 players], [7], [12],
  [2 players, Extra Suits], [8], [14],
)

Cursed Items and the promo cards change none of these.

#strategy[
  Order for a table that liked game one: Cursed Items first, because the deck and hand stay the same and each player gets one new choice. Extra Suits next, because it changes the hand size, the clock, and what every old card can reach. This order is ours.
]

#section[#official Promo cards]

#patch(
  "~1",
)[Shuffle in Jester (Wizard) and Phoenix (Beast) in any mode. No other change.]

#section[#official Cursed Items]

#patch(
  "+1a",
)[A separate deck. Deal one face up to each player. It is never part of your hand. #say[This is a favour you can call in once. Most of them cost you points at the end.]]

#patch(
  "~2",
)[On your turn, do one of three things with your face-up item. *Keep it.* *Swap it*: discard it at the end of your turn and draw another. *Use it*: do what it says, flip it face down in front of you, and draw a new one at the end of your turn. Some items replace your whole turn. The rest can be used at any time during it.]

#patch(
  "~5",
)[Add the points on your face-down items. Most are negative. Items you never used score nothing.]

#patch(
  "~2",
)[*Two players.* No Cursed Items until your hand has reached its full size.]

#section[#official Extra Suits]

#patch(
  "~1",
)[Add Buildings, Outsiders, and Undead together, plus the Garden. These are the cards with a skull at the bottom. Swap the Land version of Bell Tower for the Building one.]

#patch(
  "~3",
)[Hands are eight. With 3 or more players the game ends at twelve in the middle, so the clock trick gives twelve deck draws. With two it ends at 14.]

#patch(
  "~5",
)[Genie and Leprechaun add cards at the end, as Necromancer does. These draws come before every scoring step.]

#section[#official Both modules, or a hand that grows]

#exception[Hand limit][never more than nine, for any reason, once Genie, Leprechaun, Necromancer, or the Portal item is involved. Discard down at once, and not a card that already drew you extras]
#exception[Cursed Items without Extra Suits][end with nine and you discard to eight]
#exception[Larcenous Gloves or Junkyard Map takes a "replace turn" item][you get no normal turn]
#exception[Gem of Order][an eight-card run pays no more than a seven-card run]
#exception[Judge][counts penalties not fully cleared. A partly cleared one still pays]
#exception[Chapel][exactly two cards from its listed suits. Three pays nothing. Other suits don't matter]
#exception[Skulls on old cards][a listed suit you aren't using. Ignore it without Extra Suits]

#section[#official Chaos Realms, 3 to 7 players]

#patch(
  "=2",
)[No turns. Set a timer, five minutes for a table that knows the cards and longer for one that doesn't. Trade with anyone, one card for one card. Highest hand when time runs out wins. Eight cards each with Extra Suits.]

#patch(
  "~5",
)[Necromancer instead draws three from the deck after trading and keeps one.]
