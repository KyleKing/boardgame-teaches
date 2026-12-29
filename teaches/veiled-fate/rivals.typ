#import "../../template/teach.typ": *

#show: teach-sheet.with(
  title: [Veiled Fate with Rivals],
  meta: [#ontrial · a card-driven opponent for solo play · base game · two Rivals is the version to start with],
  legend: false,
)

A Rival owns a Demi, and neither of you knows which until the end. It flips a card each turn to say which Demi it helps. Its own Demi is in the pile twice.

#section[Set up]

#rule[Set up the base game][for you plus the Rivals: 3 Quests with one Rival, 4 with two or three. Leave out the Age cards marked 3+, Revelation, and Cataclysm. Use only the Altars and Call for Heroes from the City deck.]

#rule[Deal the Demis from the cut-out cards.][
  + Clip each matching pair together, so you have nine pairs. Shuffle the pairs face down
  + Look at one pair. That Demi is yours
  + Deal each Rival one pair, unseen
  + Take one card from each pair that is left, unseen, and deal them out to the Rivals: three each. With three Rivals there are only five, so give two, two, and one, plus the spare from the first pair. Put the other spares away
  + Shuffle each Rival's cards into a face-down pile
]

#rule[Each Rival draws][5 Fate cards at the start of each Age, up to 8, like you. Keep them face down in a stack. Nobody looks.]

#section[A Rival's turn]

Flip the top card of its pile. That Demi is its *ward* this turn. Move it up to two steps, and do the first line that fits each time:

+ *Locked on a Quest:* the turn is over
+ *In the Abyss:* move to the Pools. The Rival draws a card
+ *In the Pools:* move to the City. The Rival discards its top card and draws one
+ *A Quest slot it can reach, there or next door:* take it and vote. The turn is over
+ *In a region with no slot in reach:* move to the City
+ *In the City with no slot in reach:* the turn is over

#rule[Which slot.][The one with the biggest reward on either side. A coin counts as half a point less. Break a tie by the Quest closest to full, then roll.]

#rule[How it votes.][Its top card, unseen, laid sideways and pointing at the side with that biggest reward. When you resolve, the card counts for that side, whatever it shows: a double is 2, anything else is 1. A +2 draws two cards, and both count for that side.]

#rule[When it Rests.][When it has one card left after its turn, or its pile is empty. It never Rests for a dull turn, and it never uses a God Power.]

Leave the flipped cards face up in front of the Rival until the Age ends. They are your clues.

#new-sheet[Back · the rest of the Age, and the end]

#rule[Your Quests.][Cards added at the end come from the Fate deck, unseen, as in a two-player game.]

#rule[Age cards.][Each Rival with a card left adds its top card, unseen, and it counts as printed. It adds nothing to The Census.]

#rule[Between Ages.][Shuffle all of a Rival's flipped cards back into its pile.]

#rule[The reveal.][The Demi that is in a pile twice belongs to that Rival. Each Rival adds Renown for the difficulty. You win if you are ahead of them all.]

#section[Difficulty, simulated, 300 games a cell]

#table(
  columns: (1fr, auto, auto, auto, auto),
  align: (left, center, center, center, center),
  inset: 3.5pt,
  [*You win, when each Rival adds*],
  [*0*],
  [*2 Easy*],
  [*4 Normal*],
  [*6 Hard*],

  [1 Rival], [96%], [87%], [70%], [44%],
  [2 Rivals], [86%], [69%], [44%], [25%],
  [3 Rivals], [87%], [60%], [40%], [18%],
)

#rule[Short of time?][Play only Ages II and III against two Rivals that add 3. The bot won 40%, in about 12 turns of your own instead of 18.]

#section[Tuning]

Change one thing, play, then decide.

#exception[You know both Rivals after Age I][usual for the bot, which was sure of each one 7 times in 10. Leave one card of each pile unflipped, or stop checking the flips]
#exception[You stop to interpret the same line twice][write the case down, and drop the rule if it happens again]
#exception[Rivals run dry too early][start them on 6 cards]

#section[What this does not teach]

Rivals never bluff, react, or suspect you. Use them to learn the timing, the icons, and when a God Power is worth its cards. They say nothing about how well you hide.

#text(
  size: 8pt,
  fill: muted,
)[From `node scripts/veiled-fate-sim.mjs solo 300 2`. The person is a bot that plans one turn and tracks every flip. Nobody has played this at a table.]

#let demis = (
  ("Belan", "teal", "Owl · Intellect"),
  ("Naka", "yellow", "Owl · Intellect"),
  ("Isabel", "pink", "Owl · Intellect"),
  ("Pentha", "red", "Bull · Strength"),
  ("Agamar", "purple", "Bull · Strength"),
  ("Klar", "black", "Bull · Strength"),
  ("Saghari", "orange", "Jaguar · Agility"),
  ("Aponi", "blue", "Jaguar · Agility"),
  ("Namari", "green", "Jaguar · Agility"),
)
#new-sheet[Cut apart · every Demi twice · print single-sided on card, or sleeve them]

#grid(
  columns: (1fr, 1fr, 1fr),
  ..demis
    .map(d => range(2).map(_ => block(
      width: 100%,
      height: 1.16in,
      inset: 6pt,
      stroke: (paint: luma(60%), thickness: 0.5pt, dash: "dashed"),
      align(center + horizon)[
        #text(weight: "bold", size: 13pt)[#d.at(0)] \
        #d.at(1) \
        #text(size: 8pt, fill: muted)[#d.at(2)]
      ],
    )))
    .flatten(),
)
