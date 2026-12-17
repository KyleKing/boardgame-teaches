#import "../../template/teach.typ": *

#show: teach-sheet.with(
  title: [Gather Your Party: Tavern Edition],
  meta: [Gravy Boat Games, 2023 · 2–4 players · 10–30 min · first to 4 Reputation wins, or last player standing],
  legend: true,
)

#beat(key: "1", [Goal, and how you lose])[
  Two meters, both capped at four. Reputation climbs by finishing Quests. Drinks climb whenever cards say so.

  #say[Four Reputation wins. Four Drink tokens knocks you out.]

  Last player standing also wins. Set the mood now: this is a short, loud, take-that card game. You will be handed drinks, and that is the game working.

  Nobody has to drink anything real. The tokens are the Drink limit.

  Hold back Wizard timing and Last Call until they come up in play.
]

#beat(key: "2", [Setup, quickly])[
  Take the Legend cards out for a first game. Shuffle the Last Call card in among the bottom 10 cards of the Go Drinking deck. Four Quests face up in the centre (the Bounty Board). Five Go Drinking cards each. The most recent hangover goes first. Drink tokens in a pile.
]

#beat(key: "3", [Two action points, the keystone])[
  Every turn you get two action points to spend in any mix:

  - *Play a card* from your hand, 1 point
  - *Draw* a Go Drinking card, 1 point
  - *Claim a Quest*, 2 points

  #say[A Patron is two things: a power when you play it, and a body for a Quest. Spending it on the Quest uses it up.]

  Say that once, up front. Everything later hangs on it: the Patron you want for its power is often the Patron a Quest needs.
]

#beat(key: "4", [Coached first turn])[
  #do[Everyone looks at their five cards. Teach the two card types by sorting them.]

  A *Patron* goes in front of you, in your party, and you do what it says right then. An *Event* is done once and discarded. Events you like can wait in hand until you spend a point to play them. Your party holds at most four Patrons.

  Walk the first player through it with open hands:

  + Point at the four Quests and ask which of their Patron slots your hand could fill
  + Play one Patron toward a Quest, 1 point, and read its power out loud
  + Spend the second point either on a second Patron or on drawing

  Drawing has a catch, so say it before they draw:

  #say[If you draw a Patron, it goes to your hand. If you draw an Event, you must do it right now.]

  Pass the turn. The next players decide without coaching.
]

#beat(key: "5", [Claiming a Quest])[
  A Quest lists how many Patrons it needs, and sometimes which classes. If your party has them, pay 2 points: discard exactly the Patrons it asks for, and keep the Quest in front of you. It is worth 1 to 3 Reputation. You also take its reward, and the reward always happens.

  #do[Do a mock claim with the first Quest that someone is close to.]
]

#beat(key: "6", [Drinks, and the Wizard])[
  Playing and drawing hand out Drink tokens, to you or to others. Some cards heal you. Hit four and you are knocked out: discard your hand, party, and Reputation cards, and you stay out.

  The one reaction in the game is the Wizard. Discard it from hand or party at any time to stop an Event or a Patron ability. Another Wizard stops that Wizard. It cannot stop a Quest, a Quest reward, or a Reputation card. Introduce it when the first Event is about to hurt.
]

#strategy[
  Your party is both your toolbox and your Quest budget, and it holds four. A Patron you play for a power may be gone when the Quest comes up, so decide early which Quest you are building toward.

  Short Quests (2 or 3 Patrons) end games fast. Events that hand out no drinks slow the game and make the Patrons you need harder to find.

  Drinks are a second way to win, and elimination comes quickly. Expect the table to gang up on whoever is ahead, and say so now.

  A Wizard in hand is a held answer. Draw when your hand has no Patron you want to play.

  One review found three players better than two. At two players, keep only two of each Event so Patrons turn up more often.
]

#new-sheet[Back · rules first, then the genuine exceptions]

#section[These answer most questions]

#rule[Abilities fire only when you spend a point to play the card.][Patrons moved by an Event, or taken by a swap, do not trigger.]

#rule[Events fire when you draw them.][Adding a card by a Patron ability or a Quest reward never triggers an Event, and you cannot play an added card in the same breath.]

#rule[Reputation comes from Quests and Reputation cards only.][The game ends the moment someone reaches four.]

#rule[Table-wide effects start with the player who caused them.][Then everyone else resolves at once.]

#rule[Healing removes a Drink from you.][Sending adds one to another player.]

#rule[A full party blocks a new Patron.][Discard one first. Discarding costs no point.]

#section[Genuine exceptions, by when they fire]

#exception[Draw (empty deck)][set Last Call aside, shuffle the discard, and put Last Call back among the bottom 10 cards. Same if a Wizard denies Last Call or someone holds it. ]

#exception[Last Call (drawn, played, or discarded)][resolve it at once. Everyone takes one last turn, ending with whoever triggered it. Then reshuffle all Go Drinking cards except Reputation cards, deal five each, and reset every Drink to 0. It is a reset, not the end of the game]

#exception[Claim (more Patrons than needed)][discard only the number the Quest states]

#exception[Claim (a Legend in your party, an "Any" slot open)][the Legend stays. Rulings state this as written. #gap[which Patrons it can fill]]

#exception[Claim (Side Quest event active)][you must finish the Side Quest first, before other Bounty Board Quests. It adds 1 Reputation. You can hold several and finish them in any order]

#exception[Claim (Bounty Board refill)][flip a new Quest onto the Board after each claim]

#exception[Quest items][an item from a Quest reward lasts all game, cannot be discarded, and you can hold several]

#exception[Hmph, Not Bad (drawn)][play it at once. It is +1 Reputation permanently and no Wizard can stop it. It is not an Event, so a Minstrel cannot search for it]

#exception[Necromancer][discard a card first. Only if you did, take any Patron from the discard into your party, without its ability]

#exception[Wizard timing][discard it at any time, even for an Event you drew. Played into a party, its own ability does nothing]

#exception[Second Legend arrives (Tavern Brawl, Magic Chairs)][remove the first Legend before the second joins]

#exception[Last two players, one effect][the player who started the ability takes the Drink first]

#exception[Hand size][starting hand is five and the rulebook prints no limit]

#exception[Knocked out][discard hand, party, and Reputation cards. You do not return after Last Call]

#section[Tuning]

The designer suggests dropping Events to speed play, adding Patrons for longer Quests, matching the Quest deck to the Patrons in play, and one Legend per player.#houserule[Deck tuning is the designer's suggestion, not part of the standard game.]

If the table dislikes knock-outs, one retailer suggests losing your highest-value Quest instead of being eliminated.#houserule[Retailer suggestion, unattributed and untested, not in the rulebook.]
