#import "../../../template/teach.typ": *
#import "../diagrams.typ": *

#show: teach-sheet.with(
  title: [Harmonies · Spike A: turn first],
  meta: [Libellud, 2024 · 1–4 players · most points wins · ends when the pouch can't refill or someone has 2 or fewer empty spaces],
  legend: true,
)

#beat[Goal and the turn, before any scoring][
  #say[Stack colored tokens into a landscape, and settle animals into the shapes you build. Landscapes and animals both score.]

  Each turn: take all 3 tokens from one of the 5 spaces on the Central board and place all three on your board. Then, if you like, take one Animal card and place any cubes your board already supports. The Central board refills at end of turn.

  #do[Everyone takes a turn with no scoring explained. Coach placement only: stacks go on top of what is there, nothing slides underneath.]
]

#beat[Animals: one card, one shape][
  Each card shows a pattern of terrain tokens, in any orientation, at exact heights. When your board matches it, put the bottom cube on the marked token, which must be empty. The cube stays even if the pattern is later covered.

  #say[You score the highest uncovered number on the card. Finishing is not required, but an unfinished card holds one of your four slots.]
]

#beat[Terrain scores, one line each][
  Hand out the per-player aid. Say only the traps.

  Trees: 1, 3, 7 for height, leaves on top. Mountains: same numbers, zero unless touching another mountain. Fields: 5 per clump of 2 or more (bigger clumps don't pay more). Buildings: 5 if neighbours show 3 different colours. Rivers: longest path only.

  #building-grid
]

#strategy[
  Fields reward many small clumps. Mountains and buildings reward adjacency. A token can serve several animal patterns at once.
]

#new-sheet[Back · rules first, then exceptions]

#section[These answer most questions]
#rule[Build up, never under.][Tokens go on top. You can't lift or slide them.]
#rule[Place all three tokens.][Every turn, no passing, no flushing the board.]
#rule[Animals are optional.][One card draw per turn, as many cubes as you can place.]

#section[Genuine exceptions]
#exception[Buildings][red on brown, gray, or red only. Never on green or yellow]
#exception[Rivers][longest only, 4 more points per token beyond the 6th]
#exception[Tie][most animal cubes placed, then shared]
#exception[Solo][3 spaces, 3 cards, discard the leftover 6 tokens each turn #gap[Nature's Spirit, Crescendo, Pulse patches]]
