#import "../../template/teach.typ": *

#show: teach-sheet.with(
  title: [Take Time],
  meta: [Libellud · 2–4 players · co-op · pass 40 clock tests over 10 chapters · a failed test means a retry, never a lost campaign],
  legend: true,
)

#beat(key: "1")[Goal: a silent puzzle, and failing is normal][
  #say[You play twelve cards around a clock without talking. Together you pass the test, or you flip a token and try again.]

  Failing a test costs nothing but a retry. It gets easier because the table learns the clock, and the Bonus tokens help. The whole campaign is 40 tests in 10 chapters, so no one needs to finish in one night.
]

#beat(key: "2")[The pass check, before any cards][
  #do[Put the first clock faceup in the middle. Read its segments aloud.]

  The clock has six segments. To pass, every segment needs a card. Segment totals must not drop as you go clockwise from the Hand, and equal totals are fine. Past the first three clocks, no total may go above 24. Each clock adds its own segment rules, printed on it and on the chapter Rules sheet.

  #say[Every segment gets a card, the totals climb clockwise from the Hand, and nothing goes over twenty-four.]

  Chapter 1 clock 1 has the infinity symbol, so the 24 cap is off.#houserule[Teaching order (clock first, then cards) follows both explainer videos, not the rulebook's contents-first order.]
]

#beat(key: "3")[Deal facedown, then talk, nobody looks][
  #do[Shuffle the 24 Solar and Lunar cards together. Deal 12 facedown. Set the rest aside unseen. Place the Reminder token for your player count and the 3 Bonus tokens facedown.]

  #branch[3P][Four cards each.]
  #branch[4P][Three cards each.]
  #branch[2P][Six each, split into a group of 4 and a group of 2. Pick up only the 4 until you have played 2.]

  You can see card backs, so you know each player's Solar and Lunar mix. Plan freely: who starts, where a low or high card goes, "if I play here, nobody else does". No codes or signals that are not a game action. Warn them that a plan needing one exact card fails when nobody holds it, so agree a fallback too. Picking up your cards ends your part of the talk.
]

#beat(key: "4")[Play in silence, clockwise][
  #say[Once you look at your cards, no more words, faces, or signals.]

  Anyone may play first. Then go clockwise, one card per turn, to any segment. Overlap cards at a segment so everyone sees how many are there and their colors.

  #strategy[
    The cards are the only channel. A card's color, where it lands, and who hesitates all tell the table something. Your plan from step 3 only works if you play it the way you said.
  ]
]

#beat(key: "5")[Faceup plays, a few per attempt][
  The Reminder token shows how many cards the group may place faceup, and each faceup Bonus token adds one. Any player can use one, and you cannot discuss it during placement.

  #do[Do not run an example. Point at the token when the first faceup play happens.]

  #strategy[
    A faceup card can ask for help. Keeping one back can also say "all is going to plan". Spending them early leaves none for the card you cannot place.
  ]
]

#beat(key: "6")[Reveal, then pass or fail][
  #do[Start at the Hand segment and reveal clockwise without changing the card order.]

  Pass: put the clock in its sleeve, take the next clock. Fail: flip one Bonus token faceup, discuss what to change, shuffle every card, and redeal.

  #say[Stuck on one? Put it in the Sleeve of Regrets and come back later.]

  Play a second attempt straight away. The first clock is the teach.
]

#strategy[
  Early clocks reward a plan for the extremes: who holds a 12, who holds a 1, and which segment takes each. In later chapters, expect the segment rules to take more of your attention than the sums.
]

#new-sheet[Back · rules first, then the genuine exceptions]

#section[These answer almost every question]

#rule[All 12 cards get played.][Every player places every card, one per turn, clockwise.]

#rule[Everything is value, then order.][Reveal clockwise from the Hand, add up each segment, and check the totals never fall.]

#rule[24 is the cap,][except on the first three clocks of Chapter 1, which show the infinity symbol.]

#rule[Each fail adds a faceup card.][All Bonus tokens flip back on a pass or a skip.]

#rule[Always reshuffle all 24 cards,][pass or fail.]

#rule[Equal totals pass,][a segment may match the one before it. Only a drop fails.]

#rule[Peeking is fine,][at your own placed cards and who placed what. Never at another player's facedown cards.]

#section[Genuine exceptions]

#exception[2 players][hand of 4 first, then the held-back 2 after each player has placed 2]

#exception[Chapter 3 and later][no Hand is printed on the clock. Use the Clock Hand piece, set nearby. Place it during the discussion, and it can still be moved before resolving.#houserule[Placement during discussion and the later move come from one explainer video (S3). The rulebook only says to keep the piece nearby.] A plan may assume two Hand positions]

#exception[Rearranging your hand][fine any time, as long as it signals nothing]

#exception[Picking up your cards early][you are out of the discussion. Nobody else is stopped]

#exception[Skipping][flip faceup Bonus tokens facedown, clock into the Sleeve of Regrets. Next session those clocks go on top of the stack]

#exception[Finishing a chapter][put its Rules sheet in the sleeve with the clocks, open the next chapter]

#exception[After all 40 attempted][the Rebirth sleeve opens for replays #gap[Rebirth rules, not read]]

#section[Player counts]

#branch[Faceup count][the symbols on the Reminder token for your player count, which a video and a review both say matches the player count]
