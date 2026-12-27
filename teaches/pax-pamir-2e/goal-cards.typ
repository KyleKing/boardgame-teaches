#import "../../template/teach.typ": *

#show: teach-sheet.with(
  title: [Pax Pamir 2e: optional goal cards],
  meta: [#housemade · untested · a direction for new players, worth no points · cut apart, or leave the sheet on the table],
  legend: false,
)

#let goal(name, pays: [], look: [], ask: [], risk: [], drop: []) = block(
  width: 100%,
  breakable: false,
  above: 7pt,
  below: 0pt,
  inset: 7pt,
  stroke: hairline,
)[
  #text(weight: "bold", size: 11pt)[#name]
  #h(1fr) _#ask _ \
  #text(size: 8.5pt)[
    *Pays:* #pays *Look for:* #look \
    *Risk:* #risk *Drop it if:* #drop
  ]
]

#section[How to use them]

Deal after everyone has picked a loyalty. A card is a hint and never a commitment. It gives no points, and it expires at the first Dominance Check, when you turn it up and say whether it still fitted.

#table(
  columns: (auto, 1fr),
  [*New players*], [*Deal*],
  [One],
  [Two cards from different pairs. Keep one or neither. Others may read the set],

  [Two], [Two each. They can't both keep a card from the same pair],
  [Three], [All six, two each],
  [Everyone], [No secrecy. Lay out all six and let each player point at one],
)

The pairs: Backer and Turncoat (a coalition wins), Governor and Spymaster (nobody does), Insurer and Treasurer (either way). Try them face up first. Go hidden only if the table wants it.

#pagebreak()

#goal(
  "The Backer",
  pays: [When your coalition dominates, ranked by influence.],
  look: [Armies, roads, Build, and patriots of your side.],
  ask: [Are we four blocks ahead of each rival, and who has more influence than me?],
  risk: [A failed check ignores patriots and prizes.],
  drop: [You can't pass your allies' influence, or the lead is slipping.],
)

#goal(
  "The Turncoat",
  pays: [Joining the likely winner late.],
  look: [A patriot of another colour to hold in hand, or a spy plus Betray.],
  ask: [If I switched now, what would I lose and where would I place?],
  risk: [Your gifts, prizes, and old patriots all go.],
  drop: [You've built real influence where you are.],
)

#goal(
  "The Governor",
  pays: [Tribes score when no one dominates. Ruling earns bribes and allows Build.],
  look: [Political cards, which place tribes.],
  ask: [What would I lose if this region lost its last tribe?],
  risk: [Lose the last tribe and that region's political cards go too.],
  drop: [One coalition is clearly pulling away.],
)

#goal(
  "The Spymaster",
  pays: [Spies count when no one dominates, and can charge rivals to use their own cards.],
  look: [Spy icons, Move, Betray.],
  ask: [Whose card matters most this round?],
  risk: [Spies vanish with the card under them.],
  drop: [You have spies but no action that uses them.],
)

#goal(
  "The Insurer",
  pays: [A gift is influence and a cylinder in play, so it can count either way.],
  look: [The Gift action, and money: 2, then 4, then 6.],
  ask: [Which result does my next rupee help?],
  risk: [Switching sides loses every gift.],
  drop: [You expect to switch, or can't afford the next one.],
)

#goal(
  "The Treasurer",
  pays: [Nothing directly. Money buys the timing of everything else.],
  look: [The Tax action and gold stars.],
  ask: [Where does my next rupee come from?],
  risk: [Being rich at the check with no influence or cylinders.],
  drop: [A check is showing. Spend.],
)
