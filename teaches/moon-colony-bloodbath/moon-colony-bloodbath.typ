#import "../../template/teach.typ": *

#show: teach-sheet.with(
  title: [Moon Colony Bloodbath],
  meta: [#gap[publisher and player count] · ends when a colony is wiped out or the Instruction Manual event appears · most people wins],
  legend: true,
)

#beat[Goal and the one big idea][
  Keep the most people alive. People live on your moon base and in your Buildings, and both count at the end. There are no turns. One shared deck is flipped a card at a time, and everyone resolves each card at once.

  #say[Every Building you own eats one food each time Hunger comes. Each Building you cannot feed costs you a person.]

  Everything you build is a trade: more people and better abilities now, a bigger Hunger bill later.
]

#beat[Setup, quickly][
  Each player: a Moon Base with 30 people, 4 money, 4 food, 4 Building cards, and their 5 Perks. Build the Progress deck from 2 Trouble, 4 Work, and 2 Twists, shuffled. First game, use the two Twists with "Twist" in white, since they are simpler.
]

#beat[Work: the only choice you make most turns][
  Flip a Work card and everyone picks one action at once from the wheel.

  #do[Restock: 2 boxes onto your Buildings. Build: play a Building from hand and pay its cost. Mine: 4 money. Farm: 4 food. Research: draw 2 Building cards.]

  Buildings are colored by action. A Building with a Mine ability fires every time you Mine, in any order, before or after the action itself.
]

#beat[Trouble: Hunger first][
  Flip a Trouble card and the next Event goes on top of the deck and happens next. Events always come in number order, so Hunger is first.

  #do[Walk Hunger with real numbers. Three Buildings and 2 food: pay the 2 food, lose 1 person, since one Building went unfed. Pay all 3 food: lose nobody, so gain 2 people.]

  Losing food and people happens all at once, and you cannot decline it.
]

#beat[Losing people, and the coached first rounds][
  People come off your Moon Base. If it runs short, you lose a Building of your choice, bank its printed people on your base, and keep going until you can pay. Run out of people entirely and the game ends.

  Play the first Work card with open hands: ask what each player wants, then say which Buildings they could fire. Do not explain Paperwork or Robots until they flip.
]

#strategy[
  Food is the only brake on building. Count your Buildings against your food before every card.

  Buildings are both your score and your risk. A Building you lose still pays its printed people to your base, so a big Building is a safer loss than a small one.
]

#new-sheet[Back · rules first, then the genuine exceptions]

#section[These answer most questions]

#rule[Everyone resolves at once.][No turn order. Do as much of each card as you can.]

#rule[Abilities are mandatory unless they say "may".][Blue card text applies once, not once per player.]

#rule[Added cards go on top of the Progress deck.][Several added at once are shuffled together. The deck only reshuffles discards when a card is needed and none are left.]

#rule[Perks help only their owner.][Developments help everyone.]

#section[Genuine exceptions]

#exception[Hunger][lose food equal to your Building count as one loss. Pay at least one food short and lose a person per unfed Building. No people lost at all, gain 2]

#exception[Paperwork][draw one Building, then discard two. With fewer than two cards you still draw and discard. Hacker Lair is immune to both parts]

#exception[Glitch][adds one Robot for the table, not one each. Robots: everyone loses the printed people first, then follow the rest]

#exception[Losing a Building][you gain its printed people, lose any boxes on it, then run its LOST ability, and finish all of it before losing more]

#exception[Spend abilities]["you may spend a food to..." works once per trigger and only if you actually spend it]

#exception[Event losses by number][Leak, Tempers Flare, Accident, Airlock Test, Moonquake, and Power Failure each print a people loss #gap[read the card]]

#exception[Game end][when a colony has no people left, or at the Instruction Manual event. Most surviving people wins, counting base and Buildings]

#exception[Solo][add the Loneliness card to the starting deck. Win by reaching the Instruction Manual. Otherwise your score is the highest Event you added. Past it, add a Robot instead and score the Robots added #gap[check the physical rulebook]]
