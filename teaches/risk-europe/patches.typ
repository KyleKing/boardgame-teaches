#import "../../template/teach.typ": *

#show: teach-sheet.with(
  title: [Risk: Europe with 2 or 3, and battle odds],
  meta: [patches keyed to the base spine · +N insert after step N · \~N amend step N · =N replace step N · city bonuses on page 2 · odds on page 3],
  legend: false,
)

#section[Base spine (keys only)]

1 Goal · 2 Bid and place kingdoms · 3 The cards · 4 Round structure · 5 First battle

#section[#official Three players, one mercenary army]

#patch(
  "~1",
)[First to 8 crowns at the end of a round. Mercenaries hold cities and fight, but can't win. They can be wiped out.]

#patch(
  "+1a",
)[*Set up the mercenaries first.* Draw two city bonus tiles at random. The first is their starting city and gets their castle. Put 10 footmen and 1 crown in each city, and give the army 5 coins plus both tax values. Shuffle its 8 order cards into a face-down deck to the right of the first player. That seat stays its place in turn order all game, so it is only sure to act last in round one.]

#patch(
  "=2",
)[*Draft two cities each.* Bid for first as normal. Go round the table placing one city, then round again for the second. Your first gets your castle. Each gets 1 crown and 5 footmen, split between the city and one adjacent non-city territory. Take both bonus tiles, move your banner to match your crowns, and start with 5 coins plus both tax values.]

#patch(
  "~4",
)[*Bid for control every round.* Once orders are placed, all bid coins in secret. The winner pays the mercenary army itself, so its treasury grows, and runs it this round. Ties roll off. When their seat comes up, the controller flips their top card and plays it. Reshuffle when the deck is empty.]

#section[#official Two players, two mercenary armies]

#patch("~1")[First to 10 crowns.]

#patch(
  "+1a",
)[As above, but two armies with one random city each: castle, 1 crown, 10 footmen, 5 coins plus the tax value. Put one deck on each side of the first player, so an army acts between your turns.]

#patch(
  "=2",
)[Draft three cities each. Castles go in your first two, not the third.]

#patch(
  "~4",
)[Hold two bids a round, one per army. The player with the First Player Marker picks which army is bid on first. One player may win both.]

#strategy[
  *All eight gold cities are taken before round one* at 2 and 3 players. The seven black-crown cities start empty, and they are the only free crowns. After that, crowns come from battles and crown cards.

  *Control buys denial as well as attacks.* The army you pay for this round is one your rival can't use on you. The coins stay in its treasury for whoever controls it next.

  One review found the 2 and 3 player rules unsatisfying and recommends four (S5 in `sources.md`).
]

#section[#official Kingdom Missions]

#patch(
  "~4",
)[Crown cards can't be bought. A King Me bonus lets you draw two crown cards and keep one as a secret mission. Complete it and reveal it for a permanent crown, and for its bonus from the next round on. A player with no cities survives only with a completed mission, not a held card.]

#section[#ontrial Two coronations]

#patch(
  "=1",
)[No target. Play eight rounds. Score your crowns after round 4, plus double your crowns after round 8. Highest total wins, then most crowns now, then the usual tie-breakers.]

#patch(
  "~4",
)[Write down crowns after the battles of rounds 4 and 8. With three players, bid for the mercenaries only in rounds 1 and 5, and the winner runs them for four rounds.]

Clock and log: `pace.typ`. Card-driven opponent: `regent.typ`.

#section[City bonuses]

A bonus works from the turn after you gain the city.

#table(
  columns: (auto, 1fr),
  [*London*], [+2 archers there when you tax it],
  [*Paris*], [+1 cavalry and 1 footman there when you tax it],
  [*Madrid*], [+4 footmen there when you tax it],
  [*Stockholm*], [4 coins when you win an attack. Siege Assault doesn't count],
  [*Berlin*], [A free Manoeuvre after you Expand, and castles cost 3 less],
  [*Constantinople*], [+4 footmen with each Siege Weapon],
  [*Kiev*],
  [Recruit in non-city territories you control that connect to Kiev and aren't disputed],

  [*Rome*], [Worth 2 crowns, and you lose 2 if it falls],
)

#new-sheet[Battle odds · leave face up]

#section[Will this attack work? Footmen only, no castle]

Chance the attacker wins a battle fought to the end.

#table(
  columns: (1fr, auto, auto, auto, auto, auto),
  align: (left, center, center, center, center, center),
  [*Attackers*], [*vs 2*], [*vs 3*], [*vs 5*], [*vs 8*], [*vs 10*],
  [3], [66%], [47%], [21%], [5%], [2%],
  [5], [89%], [77%], [51%], [22%], [12%],
  [8], [98%], [95%], [82%], [55%], [38%],
  [10], [99%], [98%], [92%], [72%], [57%],
  [12], [100%], [99%], [96%], [84%], [72%],
  [15], [100%], [100%], [99%], [94%], [88%],
)

Rule of thumb: equal numbers are close to a coin flip from 5 up, and half again as many win about 85% of the time.

#section[What should 12 silver buy?]

#table(
  columns: (1fr, auto, auto, auto),
  align: (left, center, center, center),
  [*12 silver*], [*Beats 10 footmen*], [*Holds against 10*], [*Units*],
  [6 footmen, 2 cavalry], [92%], [89%], [8],
  [6 footmen, 3 archers], [90%], [85%], [9],
  [6 archers], [73%], [68%], [6],
  [12 footmen], [72%], [58%], [12],
  [4 cavalry], [57%], [55%], [4],
  [2 footmen, 1 siege weapon], [24%], [25%], [3],
)

Specialists roll before the general attack, and footmen die in their place. That is why the mixes win. A Siege Weapon is a key for castles, and poor value as a fighter.

Computed exactly by `scripts/odds.mjs`, with each side losing its cheapest units first and no castle reroll.
