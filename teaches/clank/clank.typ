#import "../../template/teach.typ": *

#show: teach-sheet.with(
  title: [Clank!],
  meta: [2–4 players · Master Thief Edition, 2026 · steal one Artifact, get out alive, most points wins · add Wandering Monsters from the patch sheet after one game],
  legend: true,
)

#beat[Goal: in, grab, out][
  #say[We're thieves. Go down, take one Artifact, and get back out. Noise you make goes into the dragon's bag in your colour. When she attacks, we pull cubes from the bag, and your colour means your blood.]

  #do[Point at four things: the flag, the line across the middle of the board, one Artifact, the bag.]

  #say[Get knocked out with no Artifact, or below that line, and you score zero. Get home and you earn 20 more points.]
]

#beat[The whole turn][
  #say[Play all five cards, in any order. Spend what they give you. Say "done", discard them, and draw five more.]

  You must play every card. You never have to spend. Anything unspent is lost.

  #table(
    columns: (auto, 1fr),
    [*Skill* (blue)], [buys cards for your deck],
    [*Swords* (red)],
    [beat monsters in the row, or get past one in a tunnel unhurt],

    [*Boots* (yellow)], [walk, usually one tunnel each],
  )
]

#beat[Coached first turn, hands open][
  #do[Everyone lays their first hand face up and says what they can afford.#houserule[Teaching convention from this repo, not a rule. Starting decks are identical, so little is given away.]]

  Read the banner colours:

  - *Blue:* pay Skill and buy it. It goes to your discard pile, and you see it after your next shuffle
  - *Yellow:* the same, from the reserve beside the row. Mercenary, Explore, and Secret Tome are there every game
  - *Purple:* pay Skill and use it now. It never joins your deck
  - *Red:* pay Swords and take the reward now

  Gaps in the row stay empty until your turn ends. When your deck runs out, shuffle your discard pile into a new one.

  #say[Your ten cards last about two turns. What you buy now usually arrives on turn three.]
]

#beat[Noise and the dragon: at the first dragon symbol][
  #say[Plus one Clank means one of your cubes goes in the Clank area. Minus one takes a cube back. Nothing happens yet. When we refill the row and a new card shows the dragon symbol, she attacks.]

  #do[Sweep every cube from the Clank area into the bag. Shake it. Pull the number of cubes shown at the dragon's space.]

  Black is a miss, and it stays out. A player's colour goes on their health track, and ten is a knockout. Cubes that weren't pulled stay in the bag, so old noise can still hurt you.
]

#beat[Moving: at the first Boot spent][
  Read a tunnel by its icons:

  #table(
    columns: (auto, 1fr),
    [*Footprints*], [2 Boots],
    [*Monster*], [1 damage for each icon. Each Sword stops one icon],
    [*Lock*], [needs a Master Key],
    [*Arrow*], [one way],
  )

  Walking into a room gives you what is printed there, even if you walk straight out. A *Crystal Cave* ends your Boots for this turn.
]

#beat[The Artifact and the way home: before anyone goes below the line][
  #say[You carry one Artifact, and you can't put it down. The number on it is its points. Taking it moves the dragon up one, and higher up she pulls more cubes.]

  #say[Once someone is out, she attacks on every turn they would have had. The first one home puts everyone else on a timer.]

  #do[Show a white cube. When one is pulled, everyone who isn't already out takes 1 damage.]
]

#strategy[
  *Depth is a loan.* The big Artifacts sit deep, and you still have to climb out. One-way tunnels can make the way back longer than the way in. Count Boots before you grab.

  *Noise is a share, not a number.* What matters is how many of the cubes in the bag are yours. Being the loud one is worse than a loud table.

  *Early buys pay all game, late buys pay once.* Movement and card draw want to come early. Near the end, the points in a card's corner may be all you get from it.

  *The first grab starts a clock.* A quick thief with a small Artifact can win by leaving while others are still deep. Watch who has turned around.
]

#new-sheet[Back · rules first, then exceptions]

#section[Set up]

+ Artifacts on their numbers, face up. With fewer players, see the patch sheet
+ One face-down Major Secret on each large secret space, two Minor Secrets on each small one, three Monkey Idols in the shrine
+ White Ghost cubes on the Rage Track slots, two on the top space. The dragon goes on the space showing your player count
+ Beside the board: gold, the bag with 24 black cubes, and the market stack of 2 keys, 2 backpacks, and crowns with the 10 on top. Health Track within reach
+ The reserve: Goblin, Mercenary, Explore, and Secret Tome. Then six cards in the row. Replace any that show the dragon symbol, and shuffle those back in
+ Pawns at the flag. Ten cards and 30 cubes each. Shuffle, and draw five. One Mastery token per player by the flag
+ In turn order, start with 3, 2, 1, and 0 cubes in the Clank area

#section[End of a turn, in order]

+ Discard what you played, and draw five
+ Refill the row to six
+ If a _new_ card shows the dragon symbol, she attacks once, however many symbols came out

#section[These answer most questions]

#rule[Everything pools.][Split one card's icons across several actions, and repeat any action you can pay for.]

#rule[The order of your cards doesn't matter.][An "if you have" bonus counts even if you get the thing later that turn.]

#rule[The dragon only climbs.][One space per Artifact taken or Dragon Egg found. Ghost cubes on the space she reaches go into the Clank area.]

#rule[Ghosts come back.][After an attack, pulled Ghosts return to the Clank area for the next one.]

#rule[A market sells everything, 7 gold each.][Any market room, as many items as you can pay for.]

#rule[Healing gives the cube back.][It returns to your supply, ready to be noise again.]

#section[Exceptions: your deck]

#exception[A card tells you to discard][only a card still in hand. Play that card last and nothing is lost, but "discard to draw" then draws nothing]
#exception[Leftover minus Clank][works on Clank you make later this turn, then it's gone]
#exception[Goblin in the reserve][never leaves. Fight it as often as you have 2 Swords]
#exception[Danger on a card in the row][one more cube in each of her attacks while it's there]
#exception[Acquire][happens once, when you buy the card, and not when you play it later]
#exception[Arrive][happens when the card is revealed, before any attack. At setup, before the first turn]

#section[Exceptions: the dungeon]

#exception[Taking the Artifact][any time you're in the room, even on a later turn. It's an action]
#exception[Second Artifact][only with a Backpack for each extra one]
#exception[Two Minor Secrets in a room][one per entry. Leave and come back for the other]
#exception[Teleport][ignores tunnel icons and arrows, and works from a Crystal Cave. It doesn't give your Boots back]
#exception[Tunnel off the edge of the board][comes back on the other side, for one Boot]
#exception[Taking tunnel damage with no cubes left, or when it would knock you out][not allowed. Pay the Sword or go another way]
#exception[Secrets][boosts pay out at once. Potions and the Ghost Lantern are kept, used once, then boxed. The Chalice and Dragon Egg are points. The rulebook's back page lists them all]
#exception[Magic Spring][trash one card from your discard pile or play area before this turn ends]

#section[Getting out, knockouts, and the end]

#exception[Reaching the flag][needs an Artifact. Take a Mastery token, 20 points, and finish your turn]
#exception[Knocked out above the line, with an Artifact][you still score, without the 20]
#exception[Each later turn of a player who is out][all Clank goes in the bag, then pull 4 cubes, or 6 in a two-player game. Ignore the dragon's space and Danger]
#exception[Players who are out][take no damage, make no Clank, and ignore cards that hit everyone]
#exception[The game ends][when everyone is out, home or knocked out]
#exception[Row can't be refilled, or the bag is empty after an attack][the game ends, and everyone still inside is knocked out]

*Score:* Artifacts, gold, tokens, and the corner number on every card in your deck, hand, and discard pile. On a tie, the more valuable Artifact wins.
