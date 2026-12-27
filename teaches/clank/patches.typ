#import "../../template/teach.typ": *

#show: teach-sheet.with(
  title: [Clank! counts and modules],
  meta: [patches keyed to the base spine · +N insert after step N · \~N amend step N · =N replace step N · player counts, Wandering Monsters, and what changed from the 2016 edition],
  legend: false,
)

#section[Base spine (keys only)]

1 Goal · 2 The turn · 3 Coached first turn · 4 Noise and the dragon · 5 Moving · 6 The Artifact and home

#section[Which numbers tonight?]

#table(
  columns: (1fr, auto, auto, auto),
  [], [*2 players*], [*3 players*], [*4 players*],
  [Artifacts removed at random], [2], [1], [0],
  [Cubes she pulls at the start], [3], [2], [2],
  [The dragon's step that frees the first Ghost], [1st], [2nd], [3rd],
  [Cubes pulled on an absent player's turn], [6], [4], [4],
  [Starting Clank, in turn order], [3, 2], [3, 2, 1], [3, 2, 1, 0],
)

Her track, from the bottom, pulls 2, 2, 3, 3, 4, 4, and 5 cubes. The top four spaces hold Ghosts: one, one, one, and two.

#patch(
  "~6",
)[*Two players.* The first Artifact or Dragon Egg taken already frees a Ghost. Say so before anyone goes below the line. #say[With two of us, the first grab frees a ghost, and ghosts hit us both.]]

#section[#official Wandering Monsters]

The publisher suggests one game without it. The box has 40 tokens and 14 cards marked with a symbol at the top left of the text box.

#patch(
  "+1a",
)[*Setup.* Shuffle the 14 cards into the Dungeon Deck before dealing the row. Turn up three monster tokens. If all three share an icon, set them aside and turn up three more, then shuffle the set-aside tokens back in.]

#patch(
  "~5",
)[#say[Coloured monsters in tunnels are now worth fighting. Spend the Sword, and if a face-up token has the same icon, take it.] Refill the token row at once. If all three ever match, set them aside and turn up three more.]

#exception[Elite token][costs 1 more Sword. You may pay the usual 1 to pass unhurt and leave it]
#exception[Teleporting past, or a card that ignores tunnel monsters][no token]
#exception[Two tokens match your icon][choose one]

#block(breakable: false)[
  #table(
    columns: (auto, 1fr),
    [*Goblin*], [1 gold],
    [*Skeleton*], [2 gold, and you make 1 Clank],
    [*Skeletal Sorcerer*],
    [2 gold, and the top Ghost on the Rage Track goes to the Clank area],

    [*Fungus*], [heal 1],
    [*Witch*], [each other player makes 1 Clank],
    [*Demon*], [2 points],
    [*Orc*],
    [1, 4, or 9 points in all for 1, 2, or 3. A fourth starts a new set],

    [*Warlock*, elite], [3 gold],
    [*Treant*, elite], [heal 1, and 1 gold],
    [*Banshee*, elite], [each other player makes 2 Clank],
    [*Floating Skull*, elite], [4 points],
  )
]

#strategy[
  The tokens change which tunnels are worth a Sword, and they change during the game. Before you move, compare the three face-up tokens with the icons on the tunnels ahead.
]

#section[If you know the 2016 edition, here's what changed]

#table(
  columns: (1fr, 1fr),
  [*You remember*], [*Now*],
  [The first player out walks the countdown track, and everyone is knocked out on the fifth space],
  [No track. Every player who is out pulls 4 cubes on each of their turns, 6 with two players],

  [No Ghosts], [White cubes that hit everyone, released as the dragon climbs],
  [Take the Artifact as you walk in, or leave and come back],
  [Take it whenever you're in the room],

  [Magic Spring trashes a card at the end of the turn],
  [Any time before the turn ends],

  [An empty bag changes nothing], [An empty bag after an attack ends the game],
  [Card costs and secrets you know by heart],
  [Some costs, card values, and secrets changed. Read them again],
)

Buying more than one of the same market item was always allowed here. Other Clank! games differ.
