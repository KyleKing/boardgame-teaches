#import "../../../template/teach.typ": *
#import "../diagrams.typ": *

#show: teach-sheet.with(
  title: [Harmonies · Spike C: aid first],
  meta: [Libellud, 2024 · 1–4 players · most points wins],
  legend: true,
)

#beat[Goal and one turn][
  #say[Take three tokens, place them, and settle animals when your board matches a card. Everything else is on your aid card.]
  Take all 3 from one of 5 Central spaces, place all 3, optionally take an Animal card and place cubes, refill.
]

#beat[First turn, open hands][
  #do[Everyone plays one turn. Then point at the aid card: one row per terrain.]
  #tree-stacks
]

#beat[Animals][
  Pattern, any orientation, exact heights, empty target token. Cube placement is final. Score the highest uncovered number. Four cards held at once.
]

#strategy[
  Buildings and mountains need neighbours. Fields pay per clump. One token can serve many patterns.

  #building-grid
]

#new-sheet[Back]
#section[Exceptions]
#exception[Solo][3 spaces, 3 cards, discard leftover 6 tokens #gap[expansions]]
#exception[End][pouch can't refill, or 2 or fewer empty spaces; finish the round]
