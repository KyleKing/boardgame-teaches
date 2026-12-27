#import "../../../template/teach.typ": *
#import "../diagrams.typ": *

#show: teach-sheet.with(
  title: [Harmonies · Spike B: terrain by terrain],
  meta: [Libellud, 2024 · 1–4 players · most points wins],
  legend: true,
)

#beat[Goal][
  #say[Build a landscape from stacked tokens, then settle animals into patterns on it. Most points wins.]
  Five terrains: trees, mountains, fields, buildings, rivers. Pass around the tokens so hands learn the colors.
]

#beat[Trees and mountains: stacks][
  Trees: brown trunks, green leaves on top. 1, 3, 7 for height 1, 2, 3. Mountains: gray stacks, same numbers, but zero if touching no other mountain. Tokens only go on top of others.

  #tree-stacks
]

#beat[Fields and rivers: groups][
  Fields: yellow, 5 per clump of 2 or more. Bigger clumps pay the same, so build several small ones.

  Rivers: blue. Longest river only, shortest path end to end. 2, 5, 8, 11, 15 for lengths 2–6, then 4 per token beyond.

  #river-grid
]

#beat[Buildings: the one with a condition][
  Red on top of brown, gray, or red. Scores 5 only if its neighbours show 3 different top colors.

  #building-grid
]

#beat[Take, place, animals][
  Take all 3 tokens from one Central space, place all three. Optionally take one Animal card (max four held) and place cubes where your board matches a pattern. Cube placement is permanent. Refill at end of turn.

  #say[An animal scores the highest uncovered number on its card, finished or not.]
]

#new-sheet[Back]

#section[Genuine exceptions]
#exception[End][pouch can't refill, or someone has 2 or fewer empty spaces. Finish the round]
#exception[Tie][most animal cubes, then shared]
#exception[Solo][3 spaces, 3 cards, discard leftover 6 tokens #gap[expansion patches]]
