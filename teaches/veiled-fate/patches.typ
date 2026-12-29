#import "../../template/teach.typ": *

#show: teach-sheet.with(
  title: [Veiled Fate: Tribunal patches],
  meta: [patches keyed to veiled-fate.typ · +N insert after step N · \~N amend step N · =N replace step N · #official / #fanmade],
  legend: false,
)

#section[Base spine (keys only)]

Tribunal is one official box with three modules: Hadria, Celestials, and Servants. Its rulebook recommends one or two modules at a time before combining all three. Resolve which modules are on the table at setup, then read only those sections.

#table(
  columns: (auto, 1fr),
  stroke: none,
  [1], [Goal and keystone],
  [2], [Setup],
  [3], [One turn: two actions],
  [4], [Quests: place, vote, resolve],
  [5], [Fate cards and God Powers],
  [6], [Abyss, Pools, City],
  [7], [Ending an Age],
  [8], [End and reveal],
)

#section[#official Rebalanced God Powers (all modules)]

#patch(
  "=5",
)[The 8 new God Power reference cards replace the base ones. Portal 3, Transfiguration 2, Smite 2, Omniscience 1, Influence 0. Only Transfiguration, Omniscience, and Influence changed, each one cheaper. #gap[whether to use these cards in a base game: two answers credited to the designer disagree]]

#patch(
  "+5a",
)[Command, cost 0, is a sixth power that exists only with Servants. Without Servants, ignore it.]

#section[#official Hadria]

#say[Hadria annihilates anyone ahead of her. You want to finish just behind her.]

#patch(
  "~1",
)[The winner is the Demi with the most Renown behind Hadria. Hadria starts on Renown 1 and gains or loses Renown during play, so the goal moves.]

#patch(
  "~2",
)[Place Hadria in the Abyss, marker on 1. Favor deck is 15 cards with 6 or more players, or 10 with fewer (remove one of each type). Put 2 Favors side by side between the Abyss and Pools, covering the +1 icon.]

#patch(
  "~3",
)[Once per turn, on top of your 2 actions, play one Favor face up and do its God Power. Using or gaining a Favor does not cause an automatic Rest.]

#patch(
  "~5",
)[Favors are not Fate cards. They do not count toward the hand limit of 8, there is no Favor limit, and they cannot be discarded to pay for a God Power. Only played Favors count as Corruption: Portal 3, Smite 2, Transfiguration 2, Omniscience 1, Influence 0.]

#patch(
  "~6",
)[Moving a Demi from the Abyss to the Pools gives you a Favor from the 2 on display instead of a Fate card. Refill from the deck. When the deck runs out, stop refilling. When the display is empty, the reward is 1 Fate card again. Two such moves in one turn do not force a Rest, because gaining a Favor counts.]

#patch(
  "+6a",
)[Hadria follows any Demi that leaves her space, by move or God Power, including into Quest regions. She never sits on a Quest and nobody moves her. She gains 1 Renown whenever a Demi is smited. She loses 1 whenever a Quest completes in her region, before the Quest pays out. Her marker is always first in its Renown space.]

#patch(
  "~8",
)[After the reveal: the Demis with the most Corruption lose 1 Renown (teammates combine in 6 to 8 player team games). Then Hadria annihilates every Demi with more Renown than her. Their markers leave the board and they cannot win. #gap[if she annihilates every player's Demi: players say everyone loses to Hadria, and the rulebook text we read doesn't say] In a 7 player game, the solo player adds their Renown after the annihilation.]

#section[#official Celestials]

One player takes a Celestial role, up to 9 players total. The Celestial is an extra player and never joins a team. Each card says 2 to 9 or 3 to 9 players. #gap[which roles list 2 to 9 versus 3 to 9: read each card]

#patch(
  "+1a",
)[A Celestial may win instead, by the condition on their card. Check "Before" conditions before the reveal, and "At the end of the game" conditions after Hadria's annihilation, when Hadria is in play.]

#patch(
  "+2a",
)[Choose the Celestial role, take its large card, and follow only its listed setup changes. With 6 to 8 other players use 6 to 8 player setup. With 5 or fewer, use that setup, then the Celestial's. In team games, a Celestial drawing from the unused Demis returns duplicates and redraws until all are unique.]

#patch(
  "~8",
)[Without Hadria, check "Before" conditions, reveal, then check "at the end" conditions. With Hadria the full order is in the combinations section.]

#table(
  columns: (auto, 1fr, 1fr),
  stroke: none,
  [*Role*], [*Change*], [*Wins when*],
  [Arbiter],
  [Draws 2 Demis, may view the unused Demi deck anytime, once per game takes 2 turns in a row],
  [At the end, one Demi in the top 3 Renown and another in the bottom 3, both surviving],

  [Eredan],
  [No Demi, gets a notepad. 1 action per turn, which must be a God Power, and God Powers are free. Cannot move Demis],
  [Before the reveal, guesses enough identities: 2 / 3 / 4 / 5 correct for 2-3 / 4-5 / 6-7 / 8 Demi players],

  [Tormentor],
  [Once per game swaps their Demi card for a random unused one (old card to the bottom, draw, shuffle)],
  [At the end, their Demi has the absolute least Renown and survives],

  [Mother to All],
  [No Demi. Draws 2 Fate cards, hand limit 5, adds 3 Mother cards (3 Scorpions, 3 Feathers, 3 Choice) played only on Quests and returned to hand. May look at other players' Demi cards anytime],
  [At the end, every player-controlled Demi is ahead of every unused Demi, and all survive],

  [Steward],
  [No Demi. Picks 1 of 5 Steward cards face down and gets the Steward Quest, which may replace a dealt Quest in Age II or III. Its Quests change Renown only within the printed range],
  [Before the reveal, the chosen Steward card's condition is met],

  [Sorcerer],
  [Draws a child Demi. Starts in the City on Renown 1. Not a God, cannot be moved by others. 5 single-use spells (Banish, Magick, Omen, Soul Swap, Swift Feet). Smite sends the Sorcerer to the City],
  [At the end, their marker shares a space with their child's and both survive],

  [Prophet],
  [Draws 4 Demis face down, each with a public time token and Renown token. At each Age's end, a Demi matching that Age token and Renown is revealed and removed. May force the active player to pick them for a +1 or +2 card],
  [Immediately, when 2 Demis have met their fate],
)

#section[#official Servants]

#patch(
  "~2",
)[Place Invictus on the Coast, Penance on the Volcano, and Vesper on the Canyons. Keep their cards in reach.]

#patch(
  "+3a",
)[Command (0 Fate cards, one action) moves a Servant to the next Quest region without a Servant, clockwise or counterclockwise, across the Coast to Mountains bridge. One Servant per region. Servants never enter the City.]

#patch(
  "~4",
)[Resolve with the Servant in the Quest's region. Invictus doubles each effect, flipping a coin once and doubling the result. Penance starts the vote with 2 extra Scorpions. Vesper starts it with 2 extra Feathers.]

#strategy[
  With Hadria, first place is often the wrong place. In simulated games the player in front at the end was annihilated about half the time, and players' Demis were harder to guess. Smites push her up and finished Quests pull her down, so both now matter to everyone.
]

#section[Combinations checked against the Tribunal rulebook]

Patches do not compose automatically. These combinations have rule text:

#table(
  columns: (auto, 1fr),
  stroke: none,
  [Base + one module], [Each module's patches above, alone.],
  [Hadria + Servants],
  [#patch(
      "~4",
    )[A doubled smite does nothing to the Demi and gives Hadria 2 Renown.] #patch(
      "+6a",
    )[A Quest completing in Hadria's region with Invictus also there costs her 2 Renown, not 1.]],

  [Hadria + Celestials],
  [#patch(
      "~8",
    )[Order after Age III: (1) check "Before" Celestial wins. (2) Reveal Demis. (3) Most-Corruption players lose 1 Renown, and a Celestial among them cannot win. (4) Hadria annihilates. (5) Check "At the end" Celestial wins. (6) 7 players: the solo player gains 1 Renown. (7) If no Celestial won, the highest surviving player-controlled Demi wins.] #patch(
      "~6",
    )[A Celestial may take Favors for Abyss to Pools moves. The Sorcerer's Banish may too. If annihilation changes a position the Celestial's condition needs, they cannot win.]],
)

#section[Unverified combinations]

#patch(
  "Celestials + Servants",
)[No rule text found. #gap[Sorcerer with Servants, Mother's cards with Penance or Vesper, Eredan with Command]]

#patch(
  "Hadria + Celestials, edge cases",
)[#gap[whether a Sorcerer smite, which goes to the City and not the Abyss, gives Hadria Renown (the rulebook says a smite of a Demi gives it)] #gap[whether Eredan, limited to God Powers, can play Favors]]

#patch(
  "All three modules",
)[The rulebook says all are compatible and advises starting with one or two. No combined rule text was found. #gap[triple-module play]]
