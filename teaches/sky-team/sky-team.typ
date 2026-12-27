#import "../../template/teach.typ": *

#show: teach-sheet.with(
  title: [Sky Team],
  meta: [2 players · co-op · seven silent rounds to land one plane · teach with the first flight, YUL Montréal-Trudeau],
  legend: true,
)

#beat(key: "1")[Goal: four checks at touchdown][
  #say[We're landing a plane together. Seven rounds, four dice each, and once the dice are rolled we can't talk.]

  Point at each part of the panel as you name its check. On the last round we need all four:

  - No airplanes left on the approach track
  - Every flap and landing gear switch showing green
  - The plane level
  - Speed lower than our brakes
]

#beat(key: "2")[Two jobs you can never skip][
  #do[Pilot takes blue dice, Co-Pilot orange. Each touches their own Axis and Engine space.]

  #say[Every round, each of us puts one die on the Axis and one on the Engines. Miss either and we crash, however well the rest went.]

  So half your dice are spoken for. The other two do everything else.

  - *Axis.* The plane tips toward the higher die by the difference, and stays tipped. Reach an X and we spin out
  - *Engines.* Add both dice. Low sum stays put, middle moves 1, high moves 2. The blue and orange markers show where the bands start: up to 4, 5 to 8, and 9 or more

  Moving off a space that still has an airplane is a collision. Moving past the airport is a crash too.
]

#beat(key: "3")[The other two dice][
  - *Radio* (both): clears one airplane, counting from our space as 1. A die of 3 clears two spaces ahead
  - *Landing gear* (Pilot), *flaps* (Co-Pilot): needed by the end. Gear in any order, flaps top to bottom
  - *Brakes* (Pilot): 2, then 4, then 6. They matter only on the last round
  - *Coffee* (both): park any die here and bank a token. Later, either of us spends tokens to shift a die by 1 each
]

#beat(key: "4")[One practice round, dice in the open][
  #do[Both roll in front of the screens. Take turns placing, saying why. Then reset everything.#houserule[Teaching convention from this repo, not a rule. The rulebook goes straight to a silent first round.]]

  Ask before each die: #say[What does this tell your partner?] That question is the game. A 6 on your side of the Axis asks for a 6 back. A 6 on Engines says we're moving.
]

#beat(key: "5")[Talk, roll, go quiet][
  Before the roll, talk about the plan and never about dice.

  #branch[fine]["We need to move two. That plane has to go."]
  #branch[not fine]["If you get a six, put it on Engines."]

  Roll behind the screens. From here, silence, except to fix a rules mistake. The arrow by the altitude says who places first. One die each, in turn, until all eight are down.

  The starting altitude shows a reroll token, so take it now, and take another whenever we reach one. Either of us may spend it at any point, and then we _both_ may reroll any dice we still hold.
]

#beat(key: "6")[Descend, then repeat][
  We drop 1,000 feet whatever happened. If the ground arrives before the airport does, we crash. If the airport arrives first, we circle: keep the engine sum low enough not to move.

  #say[On the last round, engines are read against the brakes instead of the markers. Stop me when we get there.]
]

#strategy[
  *What an early die buys.* First dice are your only words. Axis and Engines are the loudest, because your partner must answer them. Radio on a far space says little.

  *What waiting buys.* Whatever you rolled, putting your spare dice elsewhere first leaves the opening move on the Axis or Engines to your partner. That helps most when you can answer almost anything they play.

  *Gear and flaps change the engine.* Each gear makes standing still easier. Each flap makes moving two harder, and with all four out you can't move two again unless wind is pushing you. Deploying is progress and a speed choice at once.

  *The tilt can wait, but not for the last die.* On this first flight, being off level costs nothing until the final round unless you reach an X. Later flights add turns and wind, which make tilt matter every round. Leaving both Axis dice until last is how planes spin.
]

*After you land.* Montréal is the tutorial. The Flight Log adds 20 landings and Turbulence adds 20 more. The patch sheet explains each module and lists which flights use it.

#new-sheet[Back · rules first, then exceptions by trigger]

#section[These answer most questions]

#rule[Spaces take one die and most have a condition.][Colour, number, or both. Radio has a colour only. Coffee has neither.]

#rule[Everything happens the moment a die lands.][Switches, markers, and radio resolve at once. Axis and Engines resolve when the second die lands.]

#rule[Tilt, switches, brakes, and coffee carry over.][Only the dice come back at the end of a round.]

#rule[Required each round, in any order.][One die per player on the Axis, one per player on the Engines. Everything else is optional, but all eight dice get placed.]

#section[Speed bands as you deploy]

#table(
  columns: (1fr, auto, auto),
  [*Deployed*], [*Stay put on*], [*Move two on*],
  [Nothing], [4 or less], [9 or more],
  [1 gear / 1 flap], [5 or less], [10 or more],
  [2 gear / 2 flaps], [6 or less], [11 or more],
  [3 gear / 3 flaps], [7 or less], [12],
  [4 flaps], [], [never, without wind],
)

Read each column on its own: gear sets the left one, flaps the right one.

#section[Exceptions]

#exception[Airplanes land in our space][we're alive. Clear them before we next move]
#exception[Radio die points at an empty space][allowed, does nothing]
#exception[Gear or flap already green][allowed, does nothing]
#exception[Coffee][three at most, any player spends any token, never past 1 or 6]
#exception[Coffee left at the end][worth nothing]
#exception[Airport reached early][you must circle until the ground arrives, so keep the sum below the blue marker every round]

#section[The final round]

Starts when the airport and the ground show together. Tokens, radio, gear, and flaps all still work.

#table(
  columns: (1fr, auto),
  [*Brakes deployed*], [*Highest safe engine sum*],
  [None], [no landing possible],
  [2], [2],
  [2 and 4], [4],
  [2, 4, and 6], [6],
)
