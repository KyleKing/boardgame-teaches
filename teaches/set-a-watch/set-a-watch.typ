#import "../../template/teach.typ": *

#show: teach-sheet.with(
  title: [Set a Watch: Swords of the Coin],
  meta: [Rock Manor Games · cooperative · 1–4 players, always four Adventurers · 9 rounds · survive the final round with one Ability card still ready],
  legend: true,
)

#beat(key: "1", "Goal, and how you lose")[
  The Unhallowed's acolytes keep summoning creatures. Each round some of you hold the line at night while one of you rests at camp. There are nine rounds, eight Locations and a final one.

  #say[You win if, at the end of the last round, at least one Adventurer still has an Ability card ready and no creatures are left in the Line. You lose the moment every Adventurer on watch has every Ability card exhausted.]

  The second way to lose is rare. If a Summon card turns up and the Unhallowed deck is empty, the game is over.
]

#beat(key: "2", "The keystone: Ability cards are your health")[
  Creatures you fail to kill exhaust your cards. Camp is the only place cards come back. Everything else in the game feeds that loop.

  #say[Your Ability cards are your hit points. Camp is the only healing. Every one of you must go to camp exactly twice in the first eight rounds, and nobody camps in round nine.]

  Eight rounds, four Adventurers, two visits each. That fills the schedule, so the table only chooses who and when.
]

#beat(key: "3", "Setup, short")[
  #do[Four Adventurers always. 3P: a flex Adventurer belongs to whoever is at camp. 2P: two each. Solo: all four.]

  Each Adventurer: board, three dice, five Ability cards. Shuffle them, put two faceup on the board, a third on the board exhausted, and the other two beside it as spares.

  Difficulty is the number of Summon cards in the Creature deck, 1 Easy to 4 Insane. Choose with the table. The deck is 28 random Creatures plus 2 Acolytes, split into as many piles as Summons, one Summon shuffled into each.

  Map deck: 8 random Locations with a chosen Final Location at the bottom. Fire token on 7. Draw the first Location and skip its firewood effect this round. One facedown Unhallowed in the Horde, seven faceup beside the camp board. Merchant board, coins on the marked Camp spaces, three Items faceup.
]

#beat(key: "4", "Each round: roll, choose who camps")[
  #say[Everyone rolls their three dice. Then you decide together who goes to camp. Everyone else is on watch.]

  The roll comes first. The camper is whoever's dice suit the camp, and the rest fight with what they rolled. Put a Rest token on the camper's board, and flip it on their second visit.

  Name the round before you start it: Camp, Merchant, Watch.
]

#beat(key: "5", "Camp: coached, with your hands open")[
  #do[Round 1 only. Take the camper's seat yourself, or hand it over and talk through every die out loud.]

  The camper refreshes one exhausted Ability card, and all their exhausted Items. Then they place all three dice one at a time. Each camp action asks a different question of a die:

  - *Chop Wood:* any die. The Fire goes up 2 spaces. Up to three dice
  - *Scout Ahead:* look at the top 2 Creatures and put each on top or bottom. A second or third die here must beat the highest die already there
  - *Heal:* a die showing exactly 6 refreshes one Ability card, yours or an Adventurer on watch
  - *Your own board:* each Adventurer has a camp action, once a round

  #say[Camp is a puzzle. You are matching the numbers you rolled to the actions that want them.]

  Hold back the rest for round two.#houserule[Teaching order only. Check Map (a 4 or higher), Equip, and the Runes (two matching dice on the card's back) are legal from round one. They are deferred because round one rarely needs them.] Name them at the top of round two, when someone asks what else the dice can do.
]

#beat(key: "6", "Merchant: coins are the group's")[
  Spending a die on a Camp space with a coin on it moves that coin to the group's pile. The camper then buys Items with those coins. Any number, given to any Adventurer, two Items each at most.

  #say[Coins belong to the whole party. Items belong to one Adventurer once bought.]

  Refill the Market. If nothing was bought, draw 1 Item and lay it over another Item of your choice. Then put a coin on every coin-marked Camp space with no die on it.
]

#beat(key: "7", "Watch: the Line")[
  Deal the Line facedown, as many Creatures as the Location says, with the first card nearest camp.
  The Fire decides how many you can see:

  #branch[Fire 1–6][reveal 1 Creature]
  #branch[Fire 7–11][reveal 2]
  #branch[Fire 12+][reveal 3]

  Reveal the first Creature, then the next. Reveal and position powers fire as each flips. Nobody takes turns. You spend dice and cards in any order you agree on.

  #say[Add up your dice. Match or beat the Creature's Health and it dies. Melee Adventurers hit only the first Creature. Ranged ones also hit the second.]

  #do[Round 1: let them reach for a Creature on their own before you explain Ability cards.]

  Each Ability card works once by spending a die on it, and once more by exhausting it. When a Creature dies, the Line moves up and you reveal again.
]

#beat(key: "8", "When you run out, and the last round")[
  Whatever is still alive when you stop deals its damage. Damage is how many cards you exhaust, chosen by the group, starting with the Creature nearest camp. Each survivor then goes onto the Horde, facedown.

  #say[Every Creature you leave alive hurts you now, and it comes back in the last round.]

  Next round, flip the next Location and move the Fire by its firewood number. In the final round everyone is on watch, there is no camp and no Merchant. The Line is dealt as usual and the whole Horde is added behind it, in order.
]

#strategy[
  The dice are rolled before the camp is chosen, so you plan around what you rolled and not around what you wish you had.

  A Creature you leave alive costs cards now, then returns in the final round. Leaking early makes the finale longer. The camp Vanquish rune removes the top Horde card for good.

  The Fire is double-edged. A higher Fire reveals more Creatures, which gives information and also triggers more powers. A Fire of zero costs you a card.

  Scout Ahead and Check Map let you shape what you meet. They also use the dice that Chop Wood wants.
]

#section[Never say in the first game]

- Creature and Ability card edge cases (stacked Riders, Trophies, tamed Creatures, stun timing). Read the card when it appears and rule on the spot
- Which Summon sets the default difficulty. Pick the Summon count and move on
- That the Unhallowed deck can run dry. Mention it only once someone uses Seal

#new-sheet[Back · rules first, then the genuine exceptions]

#section[These answer most questions]

#rule[There is no turn order on watch.][Spend dice and Ability cards in any order the group agrees.]

#rule[A card works twice a round.][Once with a die, once by exhausting it.]

#rule[Abilities and Items resolve before Creature powers.][After any kill, the Line advances and you reveal again before anyone acts.]

#rule[Revealed Creatures stay revealed.][Even if the Fire drops afterward.]

#rule[Coins are the group's.][A die on a coin space takes the whole pile there.#footnote[Designer ruling, quoted in the RulesPal FAQ. The rulebook says "a coin".]]

#rule[A camp space can be reused][as long as no die is already on it, up to its limit.]

#rule[A die on a camp space must do its action if it can.][You take the coins even if the action changes nothing, such as Heal with nobody hurt. Equip and the other actions pay coins only when you perform them.#footnote[Designer rulings, quoted in the RulesPal FAQ.]]

#rule[Each die is its own attack, and damage stays all round.][A Creature hurt but not killed keeps the damage until the round ends. A die is never split between two Creatures, and dice damage adds to Ability damage.#footnote[Designer rulings, quoted in the RulesPal FAQ. "Damage stays all round" is a community reading.]]

#rule[One die per card per round.][Stealing or recovering that die does not let you spend another on the same card, unless the card says so.#footnote[Designer ruling, quoted in the RulesPal FAQ.]]

#section[Setup and round start]

#exception[Round 1][skip the first Location's firewood effect]
#exception[Starting Fire][7, or roll a d6 for a harder game]
#exception[Creature deck runs out][shuffle the Graveyard, Summons and Unhallowed included, into a new deck]
#exception[Summons in round one][they are spread evenly through the deck, so you cannot meet two or three at once in round one#footnote[Designer ruling, quoted in the RulesPal FAQ.]]
#exception[Summon revealed][it always fires. A Watch Adventurer exhausts one Ability card, then the Summon becomes the top Unhallowed card.]

#section[Camp]

#exception[Chop Wood][up to three dice, each moves the Fire 2]
#exception[Scout Ahead][up to three dice, each later die must beat the highest die there]
#exception[Check Map][one die, 4 or higher. Swap the top Map card with the top Unused Location. Never the Final Location]
#exception[Scout Ahead and a Summon][you may put a Summon on the bottom of the deck. A peek never triggers it]
#exception[Heal][one die, exactly 6]
#exception[Equip][one die, swap a board Ability for a spare. An exhausted card stays exhausted]
#exception[Runes][two or more matching results, each on a different rune. Two matching dice cast two Runes, in the order you choose. Seal, Vanquish, Bolster]
#exception[Rune: Seal][move a chosen Unhallowed from the Graveyard to the bottom of the Unhallowed deck]
#exception[Rune: Bolster][each Adventurer on watch may reroll any of their dice]
#exception[Which Camp spaces carry a coin][Check Map, Equip, Heal, and the first space of Chop Wood and of Scout Ahead]

#section[Merchant]

#exception[Market][topmost Item of each pile only]
#exception[Item costs][#gap[printed on each Item card]]
#exception[Item triggers][Activate (spend a die, once a round), Exhaust (refreshes only in camp), Discard (to the bottom of the Item deck), Passive]

#section[Watch]

#exception[An Adventurer with all three cards exhausted][sits out the Watch. Without them the next round is likely your last. One ready card is enough to fight.]
#exception[Spend a die on an exhausted card][never allowed. Only a ready card takes a die]
#exception[Leave a Creature alive on purpose][the rulebook offers this only as an optional easier rule (p. 22). Let the first Creature into the Horde at any time and exhaust cards for its damage. Agree before you start]
#exception[Fire reaches zero][never allowed. Exhaust a card of an Adventurer on watch to gain +2 Fire]
#exception[Out of actions][exhaust cards equal to each survivor's damage, nearest first. Survivors go on top of the Horde in Line order]

#section[Final round and the win]

#exception[Final round][no camp and no Merchant. Add the whole Horde, unshuffled, behind the Line]
#exception[Win][one Adventurer still has a ready card and no Creature is left in the Line. You do not have to kill everything. Survivors deal their damage and leave#footnote[Designer ruling, quoted in the RulesPal FAQ.]]

#new-sheet[Reference · Adventurers, print one per table]

#section[The six Adventurers in this box]

#table(
  columns: (auto, 1fr),
  [*Heretic*], [Works on the Graveyard. Camp action seals Unhallowed away],
  [*Bounty Hunter*],
  [Takes a Creature killed by their direct attacks as a Trophy, up to three. Trophies unlock abilities and can be sold at camp],

  [*Barbarian*],
  [Highest dice. Cannot spend dice on Ability cards, must exhaust them],

  [*Witch*],
  [Low dice. Abilities scale with the die spent. Familiar attacks once a Watch without a die],

  [*Monk*],
  [Camp action upgrades a die to the next size. The new die is rolled every round after],

  [*Artificer*],
  [Staff dial starts at 8 charges and abilities spend or restore them],
)

Ability and Item text varies by card. Read it aloud when it is drawn.

#section[The round, on one line]

Roll · choose camper · Camp · Merchant · Watch. Skip Camp and Merchant in round nine.

#section[Dice banners]

Blue d8 · Red d6 · Green d12 · Purple d4. Spent dice go on an empty banner space on the board.

#section[Expansions]

Swords of the Coin is standalone and mixes freely with the original Set a Watch: creatures, Locations, and Adventurers all combine. See the patch sheet.
