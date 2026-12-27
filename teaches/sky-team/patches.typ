#import "../../template/teach.typ": *

#show: teach-sheet.with(
  title: [Sky Team modules and Turbulence],
  meta: [patches keyed to the base spine · +N insert after step N · \~N amend step N · =N replace step N · teach only the modules on tonight's flight],
  legend: false,
)

#section[Base spine (keys only)]

1 Four checks · 2 Axis and Engines · 3 The other two dice · 4 Practice round · 5 Talk, roll, go quiet · 6 Descend and repeat

#section[#official Printed on the approach track]

#patch(
  "~5",
)[*Traffic die.* If our space shows the icon when a round starts, roll once per icon and add an airplane that many spaces ahead, counting our space as 1. Too far means the airport space. Waiting there rolls again next round. Flying through it does not roll.]

#patch(
  "~2",
)[*Turns.* When we move, the Axis must sit in a position our space allows, and moving two checks both spaces. Staying put checks nothing.]

#section[#official Special abilities]

#patch(
  "+3a",
)[Take as many ability cards as the star says and choose them together.]

#section[#official Flight Log modules]

#patch(
  "+3b",
)[*Kerosene.* Start at 20. Either player may place one die here each round to burn exactly that much. Leave it empty and we burn 6. Hit the end, even in the last round, and we lose.]

#patch(
  "+3b",
)[*Kerosene leak.* No die space. Every round we burn the difference between the Engine dice, plus 1.]

#patch(
  "+3c",
)[*Intern.* Place a die on your side of the Intern board and take the nearest token, which must show a different number from your die. Play that token at once as an extra die. No coffee on it and not on Coffee. A token left on the board at landing loses the game.]

#patch(
  "~2",
)[*Wind.* Put the blue airplane token in the wind ring, nose at the white space. After the Axis resolves, turn the _airplane_ by our current tilt, even if the Axis did not move. Add the number its nose points at to the engine sum, in the last round too.]

#patch(
  "~5",
)[*Real time.* Sixty seconds from the roll. Dice not placed are ignored, and a missing Axis or Engine die still loses.]

#patch(
  "~3",
)[*Ice brakes.* These replace the brakes. The steps are 2, 3, 4, and 5. Each needs two dice of that value in one round, one above and one below. Left to right, several steps a round is fine, and a lone die is wasted. All four must be done to land, and the final engine sum must then be 5 or less.]

#section[#official Turbulence: events on the altitude track]

Swap in altitude track A, B, C, or D. The symbol beside our altitude applies for that round.

#patch(
  "~5",
)[*Turbulence.* Each time you place a die, reroll all the dice you still hold. Plans that need two particular dice are off, so place the die you can't afford to lose first.]

#patch(
  "~5",
)[*Bad visibility.* Roll two dice and set two aside. After each of your first two placements, roll one of the set-aside dice and add it. So you choose from two until your last die.]

#patch(
  "~5",
)[*Both at once.* As bad visibility, but when you add the new die, roll both.]

#section[#official Turbulence: modules]

#patch(
  "~6",
)[*Altitude 5000.* Start at 5,000 feet. One round fewer, and no opening reroll token.]

#patch(
  "~5",
)[*Total trust.* If the symbol is in our space when a round ends, skip the talk next round and go straight to the roll.]

#patch(
  "+3d",
)[*Alarms.* Six face-down tokens. When a round starts on an alarm symbol, flip one. That action is dead until someone places the die shown on the token, which removes it. The die is then spent for the round. Dice on a dead action do nothing. Coffee already banked still works. Alarms never stop a landing by themselves.]

#section[#official Turbulence: flights with their own rules]

#patch(
  "~2",
)[*TER Lajes, no engines.* Cover the Engine spaces. The Axis still needs both dice. Each player rolls four dice and uses three. We move one space every round, whatever happens. Uses ice brakes, though there is no ice.]

#patch(
  "~3",
)[*WAW Warsaw, no landing gear.* Cover the gear spaces. The blue marker never moves, and gear is not checked at landing. Only three alarms are used: the two that need blue dice and the one on Coffee. Brakes work as normal.]

#patch(
  "~2",
)[*NZIR Ice Runway.* The wind ring goes in the other way up, arrows down, so it is a headwind. Penguins stand in for airplanes.]

#new-sheet[Which flight tonight? · read off the scenario cards]

Difficulty runs Routine, Exceptional, Elite, Heroic. The number is how many ability cards you get. Traffic, turns, and total trust are printed on the track itself, so check it when you set up.

#section[Flight Log]

#let flights(..rows) = {
  set text(size: 8.5pt)
  table(
    columns: (auto, auto, 1fr, auto),
    [*Level*], [*Flight*], [*Modules*], [*Abilities*],
    ..rows.pos().map(r => r.map(c => [#c])).flatten(),
  )
}

#flights(
  ("Routine", "YUL, LHR, HND", "none", "0"),
  ("", "OSL", "Kerosene", "0"),
  ("", "ATL", "Intern", "0"),
  ("", "PRG", "Kerosene", "2"),
  ("Exceptional", "LHR", "Intern", "0"),
  ("", "TGU", "Kerosene", "2"),
  ("", "GIG", "Wind", "1"),
  ("", "KEF", "Ice brakes", "1"),
  ("", "PRG", "Leak", "2"),
  ("", "KUL", "Kerosene", "1"),
  ("", "ATL", "Leak", "1"),
  ("Elite", "PBH", "Kerosene, Real time", "2"),
  ("", "HND", "Intern", "1"),
  ("", "GIG", "Wind, Leak", "2"),
  ("", "OSL", "Leak, Ice brakes", "2"),
  ("", "TGU", "Kerosene, Wind", "2"),
  ("Heroic", "KEF", "Wind, Ice brakes", "2"),
  ("", "KUL", "Kerosene, Real time", "2"),
  ("", "PBH", "Kerosene, Real time", "2"),
)

#pagebreak()

#section[Turbulence]

#flights(
  ("Routine", "CPT", "Track B, Kerosene", "1"),
  ("", "SYD", "Alarms", "1"),
  ("", "PEK", "Track A", "1"),
  ("Exceptional", "KBP", "none on the card", "2"),
  ("", "TER", "Own rules, Ice brakes", "2"),
  ("", "SXM", "Track B, 5000, Intern", "0"),
  ("", "DUS", "Track A, Leak", "2"),
  ("", "MAD", "5000, Intern", "1"),
  ("", "WAW", "Own rules, Alarms, Kerosene", "1"),
  ("Elite", "SXM", "Track D, 5000, Kerosene, Intern", "0"),
  ("", "SYD", "Track C, Alarms", "2"),
  ("", "WAW", "Own rules, Alarms, Kerosene, Wind", "1"),
  ("", "DUS", "Track C, Leak, Real time", "1"),
  ("", "NZIR", "Own rules, Wind, Ice brakes", "1"),
  ("", "PEK", "Track C, Wind", "1"),
  ("Heroic", "MAD", "5000, Kerosene, Real time", "1"),
  ("", "TER", "Own rules, Ice brakes", "1"),
  ("", "KBP", "Alarms", "2"),
  ("", "CPT", "Track D, Alarms, Wind, Intern", "0"),
  ("", "NZIR", "Own rules, Kerosene, Wind, Ice brakes, Intern", "0"),
)

#strategy[
  To meet one new idea at a time in the Flight Log: OSL (fuel), ATL (Intern and traffic), PRG (abilities), GIG (wind), KEF (ice). Then Turbulence: SYD (alarms), PEK (track A), CPT (track B). This order is ours, not the publisher's.
]
