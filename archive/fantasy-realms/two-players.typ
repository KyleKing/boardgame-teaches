#import "../../template/teach.typ": *

#show: teach-sheet.with(
  title: [Fantasy Realms for two],
  meta: [first game · Deluxe Edition, base cards only · replaces the front of the main sheet],
  legend: false,
)

#section[Set up]

Leave in the box: the Cursed Items deck, every card with a skull at the bottom, Jester, and Phoenix. Keep the Bell Tower that is a Land. Shuffle the other 53 cards. *Deal nothing.*

#beat[Goal: seven cards that work together][
  #say[We each build a hand of seven cards. Highest hand wins. Cards score more, or less, because of the other cards in your own hand.]

  #do[Find these three cards and show them, then shuffle them back in.]

  #table(
    columns: (auto, 1fr, auto, auto),
    [*Card*], [*What it says*], [*All three*], [*No Beastmaster*],
    [Dragon, 30], [−40 unless you have a Wizard], [30], [−10],
    [Magic Wand, 1], [+25 with a Wizard], [26], [1],
    [Beastmaster, 9], [a Wizard, +9 for each Beast], [18], [],
    [], [*Total*], [*74*], [*−9*],
  )
]

#beat[Part one: fill your hand][
  #say[We start with nothing. Each turn you gain exactly one card, in one of two ways.]

  - *From the deck:* draw two, keep one, put the other face up in the middle
  - *From the middle:* take any one face-up card. Nothing is discarded

  The middle starts empty, so the first player uses the deck. After seven turns each, both hands are full.
]

#beat[Part two: improve your hand][
  #say[Now each turn is a swap. Take one card, from the deck or the middle, then put one of yours face up in the middle.]
]

#beat[When it stops][
  #say[We stop as soon as we both have seven cards and there are at least 12 in the middle.]

  Part two is often short, and sometimes never happens. If neither of you took from the middle in part one, 14 cards are already there.
]

#beat[Score][
  Scan each hand with the Score Realms app. A *blanked* card is gone and scores nothing. For anything the app asks you to choose, the hand's owner decides. On a tie, the _lower_ total base strength wins.
]
