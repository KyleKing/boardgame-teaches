#import "../../template/teach.typ": *

#show: teach-sheet.with(
  title: [Cavern Shuffle: Lair of the Lich],
  meta: [Gravy Boat Games · 1 player · about 15 to 30 minutes · a Klondike solitaire dungeon · you win when your Party Level reaches the Lich King's difficulty #gap[final rulebook, prototype rules used]],
  legend: true,
)

#beat(key: "1")[Goal and the one number that matters][
  You are playing Klondike solitaire, with a party of four adventurers in place of suits. You win when your *Party Level* reaches the Lich King's *difficulty*. Party Level is the sum of the top card of each of your four Party piles.

  #say[Every card you move into your Party makes the Lich King move. Every skeleton you beat in the jar makes him weaker.]

  That is the keystone. Levelling up is the goal and also the clock, and the jar is the only way to shave the target. Name it now so nothing later sounds like a surprise.
]

#beat(key: "2")[Setup, quickly][
  Set aside the Lich King, the Jar of Souls, and the skeleton token. Shuffle the rest. Lich King face up alone on the first pile, then deal piles of 2 through 7 cards, only the top card of each face up. Jar of Souls above the first pile, face up. The leftover cards are the face-down Explore pile.

  The Lich King starts at difficulty 30 #gap[difficulty on the final card].
]

#beat(key: "3")[Dungeon, the part they already know][
  Sequences run down by one, and the two alignments alternate: a light-bordered card (lawful) goes on a dark-bordered card (chaotic) one level higher, and the reverse. A face-down card flips when it is uncovered. A Ten can move into an empty pile with its whole sequence, like a King, but it need not move alone.

  Explore works like the stock: turn three cards at a time onto the Discard pile, and the top Discard is always in play. When Explore runs out, turn it over without shuffling. With fewer than three left, turn them all over, play them, then reset.#houserule[Designer variation (Maze rulings, S9): lay the last cards down, flip the Discard, and turn up more to make three.]

  #do[Turn the first three with them. Ask: where can any of these go?]
]

#beat(key: "4")[Party, the Lich King, and the first real decision][
  A card moves to the Party in ascending order, one level at a time, starting at level 1. Each adventurer has their own Party pile. Once there, it never returns to the Dungeon.

  Now show the cost. Reveal the pile's new top card first, then move ◇ (Maze ruling). Moving any card to the Party slides the Lich King one pile to the right, and the pile he lands on is blocked. At the seventh pile he flips, and the next skeleton arrives.

  #do[First turn, open hands: when a level 1 shows up, ask whether to move it now. Moving it uncovers a card and costs one Lich step. Let them choose, then say what it did.]
]

#beat(key: "5")[Obstacles and skeletons, when the first one shows][
  Teach each when it is turned face up, not before.

  - *Obstacle*: needs one adventurer at or above a printed level. The card says lawful, chaotic, or any. Meet it with an individual adventurer's level and set it aside for good
  - *Skeleton*: every enemy is one. Meet it with the whole Party Level. It costs 5 for the first, then 5 more for each skeleton you have already beaten

  A beaten skeleton goes under the Jar of Souls and starts shrinking the Lich King's target. An unbeaten one blocks its pile.
]

#beat(key: "6")[Items and the jar, when they come out][
  Items are single use. Set one aside, use it, and it leaves the game, unless the jar refreshes it.

  #say[The jar is your shuffle button and your only reset. Using it throws away your souls but gives back one item.]

  Do not walk the jar's flip side until someone reaches for it. The skeleton token is two-sided so you can pull a skeleton back out of the jar when the Lich King summons.
]

#strategy[
  Levelling up is a clock, so the order you level in matters more than the speed. Each move into the Party opens a pile and also puts the Lich King on a new one. Look at which pile he lands on before you commit.

  Each skeleton costs 5 more than the one before, so the fourth needs a Party Level of 20. Every one you beat is a soul under the jar and lowers the final target.

  Before you spend the jar, count the souls under it. Each one is worth 2 off the target until you spend it, and worth less afterwards.

  Count the level 1s in Explore before you move anything, and hold an obstacle you can clear until you need it. You do not need all four adventurers at 10. Two 7s and two 8s reach 30.

  Reaching a position that cannot be won is common in this game. Say so before the first deal, so a locked board reads as the game and a fresh deal is the fix.
]

#new-sheet[Back · rules first, then the genuine exceptions]

#section[These answer most questions]

#rule[Party Level is the sum of four tops.][The Party piles are the only score. Nothing else counts toward the Lich.]

#rule[One alignment goes on the other.][Lawful on chaotic, chaotic on lawful, always one level lower. Ten is the high card.]

#rule[Encounters need a level, not a card.][Obstacle uses one adventurer's top level. A skeleton uses Party Level. Meeting one sets it aside.]

#rule[Blocked means blocked.][The Lich King and an unbeaten skeleton hold a pile until they move or are beaten #gap[exact wording for blocked]]

#rule[Items are single use.][They leave play when used unless the jar refreshes one.]

#rule[Party cards stay.][A card in the Party never returns to the Dungeon.]

#section[Genuine exceptions, in the order they fire]

#exception[Lich King reaches the seventh pile][he flips. When revealed, place the skeleton on the largest sequence, counting from the left. He then moves left with each Party move]

#exception[Lich King flips back at the first pile][then moves right again #gap[exact turn-around point]]

#exception[Skeleton token is the only skeleton card out][flip it to show two souls in the jar, so a summoned skeleton can come out of the jar]

#exception[Spend the Jar of Souls][shuffle Discard and Explore together, then flip it. Defeated skeletons leave play, refresh one used item, and the jar now takes 1 off the target per soul instead of 2 #gap[can the flipped jar be used again]]

#exception[Dagger of Desire][works like Treasure: mark an adventurer's next level. The original of that card must stay in the Dungeon until the game ends. It needs that adventurer already in the Party, so it cannot make a level 1 ◇ from the Maze Treasure ruling]

#exception[Bracers of Banish][move one non-boss enemy to the bottom of the Discard pile or the bottom of a Dungeon pile]

#exception[Potion of Speed][declare it at the moment Explore resets. For that one pass, turn two cards instead of three]

#exception[Major Illusion][place it in the Dungeon to start or continue any sequence at any level. Remove it when done]

#exception[Potion of Might][adds 5 to any encounter in the base game #gap[present in Lair of the Lich]]

#section[Win, loss, and rank]

You win when Party Level is at least 30 minus the jar's reduction #gap[final difficulty and reduction]. Base Cavern Shuffle ranks a win by how many items you used. #gap[Lich rank names, if any]

#section[Teacher only, never say]

Rules shown are from the designer's March 2026 prototype play-through. An earlier May 2025 print-and-play had difficulty 28, a 1-per-soul reduction, and obstacles by named adventurer, so check which deck is on the table. Maze ruled that Minor Illusion cannot start a sequence, but the Lich play-through says Major Illusion can, so verify. No source ties this game to Forest Shuffle (see `sources.md`). A newcomer will ask, and the answer is no.
