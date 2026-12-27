#import "../../template/teach.typ": *

#show: teach-sheet.with(
  title: [Veiled Fate],
  meta: [IV Studio · 2-8 players · 60-90 min · three Ages · most Renown at the end wins · base game, step keys 1-8 are stable for patches.typ],
  legend: true,
)

#beat(key: "1")[Goal, and the one idea everything builds toward][
  Each of you secretly owns one of nine Demigods. The game ends after three Ages and the Demigod with the most Renown wins. If any Demigod passes 12 Renown, the game ends on the spot.

  #say[You can move any Demigod, not just yours. Every move is a vote, and every vote is a clue about whose Demigod you love. Nobody finds out for sure until the end.]

  That is the keystone: moving and voting on shared Demis helps your own and gives you away. Quests use coin flips and random cards, so plans wobble.
]

#beat(key: "2")[Setup, quickly][
  #do[City piece in the middle, 7 Regions clockwise: Abyss, Coast, Forest, Canyons, Desert, Volcano, Mountains (Coast and Mountains share a bridge). Demis in the City, markers on the start space. City deck: draw to an Altar, place it, reshuffle. Age deck: one random card each of I, II, III, stacked I on top.]

  Quests face up: #branch[2P][3] #branch[3-4P][4] #branch[5P][5] #branch[6-8P][6, all slots]

  Each player secretly takes one Demigod card. First player: deal one Feather and one Scorpion per other player face down, flip together, Feather takes the token. Draw 5 Fate cards each.

  #branch[6-8P][Teams, see the back.]
]

#beat(key: "3")[One turn: two actions][
  Read the Age card aloud, then go clockwise from the first player. Each turn you take up to two actions, in any mix, even the same Demi twice. An action is moving a Demi or using a God Power (step 5).

  A Demi may go to an adjacent location, to an open Quest slot in an adjacent region, or to an open Quest slot in its own region. Demis on a Quest are locked until it resolves. The Abyss and Pools are a one-way climb (step 6).

  After one action you may say "pass", or you may Rest and sit out the rest of the Age. After two actions your turn just ends, and you cannot Rest.

  #do[Teacher takes the first turn out loud: move a Demi onto a Quest, vote, and name one alternative.]
]

#beat(key: "4")[Quests: place a Demi, vote, resolve][
  Place a Demi on a Quest and add one Fate card from your hand, face down, to its pile. Slots can be open, class-only (Owl, Bull, Jaguar), color-only, or in arrow order, highest open slot first. If a Demi's own color slot is open it must use it.

  #say[Feather on the left, Scorpion on the right. Neither is good or bad. Each side gives different Demis different results, and you vote for the side you want.]

  The last slot filled resolves the Quest:
  + The icon number says how many other players you pick to add a card: 0, 1, or 2. A -1 means shuffle the pile and discard one card.
  + Shuffle, reveal. Each +2 card draws two more from the Fate deck.
  + Most votes wins. Doubles count twice. A tie adds a coin flip.
  + Run the winning side top to bottom. Winners move into that region and the Quest is discarded.
]

#beat(key: "5")[Fate cards: the resource, and God Powers][
  You vote with Fate cards, and you pay for God Powers with them. One pile, two uses.

  #say[Run out of Fate cards and you are out of the Age.]

  A God Power costs one action plus the cards on the reference card, discarded one at a time, face up. Portal moves any Demi anywhere. Transfiguration swaps two Demis on one open Quest. Smite sends any Demi to the Abyss. Omniscience peeks at a Quest pile. Influence adds a second vote card.

  #gap[card costs against your copy: rulebook S2 gives 3/3/2/2/1, Tribunal cards differ]
]

#beat(key: "6")[Abyss, Pools, City][
  Smite puts a Demi in the Abyss and sends its Renown marker to the back of its space. To climb out, spend one action Abyss to Pools and draw a Fate card. Then one action Pools to City, and you may swap one Fate card for a fresh one.

  Each Demi entering the City covers the next of the City card's 6 slots, and a covered icon pays at once: +1 Fate, +1 or -1 Renown, smite, or coin flip.
]

#beat(key: "7")[Ending an Age][
  An Age ends when everyone has Rested or all Quests are done. Then the Age card resolves with a global vote. Left of the first player, each person adds any number of Fate cards, including none. Rested players may add too. Score from first place to last.

  Next Age: discard Quests (Demis stay put) and the City card. Everyone draws 5 Fate cards, never above 8. Refill Quests from the first player around, then place a new City card. The first player to Rest takes the First Player token.
]

#beat(key: "8")[End and reveal][
  After the Age III card resolves, flip your Demigod card. Highest Renown wins. Ties go to the marker at the front of its space.
]

#strategy[
  Fate cards fuel both your votes and your God Powers, so every spend is a trade. ◇ One reviewer found God Powers rarely worth their cost, and found running dry the common new-player slip (S8a). Ties and coin flips come up often, so expect swings (S10).

  Moves reveal intent. Steering a Demi you do not own hides yours, but a hidden Demi that earns nothing still loses. If exposed, bluff. Add Age votes only when the card moves a Demi you care about.

]

#new-sheet[Back · rules first, then the genuine exceptions]

#section[These answer most questions]

#rule[Anyone moves any Demi.][Ownership only matters at the reveal.]

#rule[Placing a Demi on a Quest always means voting.][One card, face down. It comes from your hand.]

#rule[Locked means locked.][A Demi on a Quest cannot be moved until it resolves, except by Portal, Transfiguration, or Smite.]

#rule[Hand limit is 8, and card counts are public.][If asked, answer truthfully.]

#rule[Renown ties go to the front of the line.][A Demi gaining or losing Renown goes to the front of its new space. A smited Demi goes to the back.]

#rule[Quests resolve top to bottom,][Age cards resolve first place to last.]

#section[Genuine exceptions, sorted by when they fire]

#exception[Moving, Abyss and Pools][a Demi cannot go Pools to Abyss or City to Pools by moving. Coast and Mountains cannot reach the Abyss or Pools directly. Only a God Power breaks these, or a smite.]

#exception[Smited while in the Abyss][only the marker moves to the back of its space]

#exception[Portal onto a Quest with your last 3 cards][place the Demi, no vote, you Rest at once]

#exception[Transfiguration][needs an unfinished Quest with at least one open slot]

#exception[Influence][only as your second action, after a vote]

#exception[Resting][you must Rest if you take no action, or if you neither gain nor spend a Fate card, or if you run out. Out on action one: no second action. Out on action two: you still Rest. Two plain moves with no Fate card gained or spent also end in a Rest (S9).]

#exception[Resolving, added cards][you cannot pick yourself. A player with no cards draws one, looks, and adds it without drawing another. In 2P the cards come from the Fate deck.]

#exception[Tie][a coin flip adds one vote on a Quest. An Age card prints its own TIE result.]

#exception[Fate Coin icon][the active player flips. Each coin half shows its own result, Feather side or Scorpion side.]

#exception[Everyone Rests before Quests finish][discard Quests and unrevealed votes. Demis stay put.]

#exception[Every Demi is locked on Quests][Rest, or pay for Portal or Smite]

#exception[Renown above 12][the game ends immediately, most Renown wins]

#section[6-8 players, teams]

#branch[6P][3 color pairs, shuffled, dealt.] #branch[8P][4 pairs.]
#branch[7P][Deal as for 6P, then add one random leftover Demi card. One player has no partner and adds 1 Renown to their Demi at the reveal.]

Shuffle pairs face down around the table until nobody knows which go together.

Never say yet: ordered-slot arrows and City decrees. Show them when a card does.
