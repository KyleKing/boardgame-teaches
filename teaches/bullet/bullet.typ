#import "../../template/teach.typ": *

#show: teach-sheet.with(
  title: [Bullet♥︎ and Bullet★],
  meta: [Level 99 Games, Heart 2021, Star 2022, same rules · 1 to 4 players · real-time, simultaneous rounds · last heroine standing wins],
  legend: true,
)

#beat(key: "1", "Goal and the one idea behind it")[
  Each of you is a heroine with a sight board that bullets keep falling into. Get hit too often and you are out. Last heroine standing wins.

  You clear bullets by building patterns, and cleared bullets do not vanish.

  #say[Everything you clear lands in the bag of the player on your left, and they draw it next round. Your solution is their problem.]

  Say it again after the first clear. Round one feels like too much.
]

#beat(key: "2", "Setup, quickly, and pick easy heroines")[
  Each player takes a heroine board, her action board, and a sight between them. Put an AP marker on top of the AP track. Shuffle your heroine's patterns and draw a hand of 3, face up. Do any extra setup the Unique Ability (UA) asks.

  All bullets go into the center bag. Draw 10 into each player's Current, her bag. Intensity marker on the leftmost space. Shuffle the powerups, and lay out one face up per heroine. #gap[starting intensity number]

  Heroine boards explain themselves, so do not teach them. For a first game, hand out the heart-marked (easy) heroines and keep the star-marked (hard) ones for later. Heart easy: Adelheid, Ekolu, Esfir, Ling-Ling. Star easy: Rose, Balance, Jane, Vesta. Play without the timer#houserule[Timer is optional. The rulebook drops it for a first game, and community answers say speed only buys first pick of powerups (S9, S10).] until the second game. Heart and Star play the same, and Star's three extra rules are in the patches.
]

#beat(key: "3", "Place bullets · coached first turn")[
  #say[A bullet's colour picks the column. Its number says how many empty spaces down. Skip spaces that already hold a bullet.]

  #do[Draw a bullet from your own bag without looking, flip it, and place it as you say that. Do two, with one landing on an occupied column so the skip shows.]

  Everyone places theirs, one at a time. A drawn bullet is placed before you do anything else, and you cannot finish your round until your Current is empty, 10 bullets in round one. Current is the bag, Sight is the board, and tables mix them up.

  The hitbox is the row below your sight. A bullet that lands there hits you at once: it covers your leftmost empty life.

  #do[Tell them: before you draw the next one, look at your three patterns. Which could this board become? They choose, you stay quiet.]
]

#beat(key: "4", "Actions, spend it or lose it")[
  Your action board lists actions with an AP cost in the top left. You refill AP every round, so spend it.

  Most heroines share two basics #gap[confirm on boards]: 1 AP to move a bullet one space left, right, or down, and 2 AP to draw a pattern. Moves cannot go up unless your board says so, and never into an occupied space or your hitbox. Repeating the same action lets you hop past a bullet.

  Effects only touch you, last until your round ends, and fail as a whole if any part cannot be done.
]

#beat(key: "5", "Patterns and the clear")[
  #do[Hold up one pattern. Walk the legend once: solid circle means any bullet, a bullet icon means that colour or number, a dotted circle means empty, equals means same number.]

  Match the arrangement exactly in your sight. No mirroring, no rotating. Then every bullet on a clear space goes face down to your left. Only those leave. The bullets that formed the pattern stay and can serve another. Clear spaces are not requirements, so a pattern may clear nothing.

  A used pattern is not replaced until End Phase, so it often pays to wait and place more bullets so the clear takes more.

  #do[Everyone use one pattern this round if they can. Say who received what.]
]

#beat(key: "6", "Stars and powerups")[
  A bullet with a star, cleared by anything, fires every star action on your board once per star, in the order you pick. It is not optional.

  Powerups are one-use and cost no AP. Teach them when someone first holds one.
]

#beat(key: "7", "End phase, cleanup, and why it escalates")[
  When your bag is empty and you are done: take a face-up powerup, refill patterns to 3 (discard down if you have more), and draw bullets from the center equal to the intensity number into your bag.

  After everyone finishes: refill the powerups, raise intensity by 1 (plus 1 for each heroine who lost that round), move your incoming bullets into your bag, and reset AP.

  #say[Each round everyone draws more than the last. The game ends because the board gets crowded.]
]

#beat(key: "8", "Losing, winning, deferral")[
  Cover your last life and you lose, but finish the round. If one heroine is left, she wins by finishing hers. Teams, Score Attack, and Boss Battle are on the back, so skip them tonight.
]

#strategy[
  The pressure is what your neighbor sent you plus intensity. Clearing many bullets at once hurts them more, and relieves you.

  Deep columns kill. The highest number is 4, so a column around three deep is the danger. Ask what your board rewards before round one.
]

#new-sheet[Back · rules first, then the genuine exceptions]

#section[These answer most questions]

#rule[Simultaneous.][Everyone plays Option then End Phase at their own pace. The first to finish takes the first powerup. Cleanup waits for all.]

#rule[Only your own sight matters.][You place, move, and match in your sight. Effects say otherwise when they mean it.]

#rule[Clears go left.][Face down into the left neighbor's incoming, joining her Current at Cleanup.#houserule[Rules say send as you clear. Many tables hold them and pass at End Phase, which plays the same (S9).]]

#rule[Shuffle the bag.][Any time you touch the center or a Current, shuffle before and after. Draw blind.]

#section[Genuine exceptions · during a round]

#exception[Timer ends before you finish][only place bullets from now on, then End Phase. No actions, patterns, powerups]

#exception[Bullet would be placed past the sight][it hits you at once, onto your leftmost empty life]

#exception[Move a bullet][one space per paid step, so two spaces cost double. No wrapping, not off the board, not into your hitbox or a filled space. Trying an illegal move is allowed and does nothing. A boss effect may push you into the hitbox, you may not]

#exception[Pattern grid has an empty-space icon][that space must hold nothing, markers included. Blank distance spaces need nothing]

#exception[Powerup slots are full][discard one on your board to take the new one, or discard the new one]

#section[Genuine exceptions · end of round and end of game]

#exception[Intensity passes the end of the track][keep going]

#exception[You lose your last life][keep everything on the board until the others finish their End Phase. If anyone still has life, you are out]

#exception[You are out][your sight, life, and Current go to the center, with the bullets you cleared this round. Your incoming moves to your left neighbor's. The heroine on your right now clears to the one on your left]

#exception[Everyone left would lose together][fewest bullets in Current wins. Still tied is Sudden Death: incoming into Current, then tied players only place bullets, no actions or UAs. First hit loses, all hit together is a tie]

#exception[The center runs out][everyone is exhausted, a tie]

#section[Scenarios that work with any heroine or boss]

#exception[A card contradicts this sheet][the card wins. Read it aloud once, then play]

#exception[A card names a piece not in the game, or a special bullet][skip the missing part and say so. A special bullet is still a bullet, placed by its own colour and number or by its card]

#exception[An effect would move or place a bullet illegally, or asks for more than exists][the whole effect fails. Several effects from one clear resolve one at a time in printed order]

#section[Other modes · key 9, rulebook has the rest]

#rule[Teams (4p).][Partners side by side, shared health, clears go across. No timer or powerups. Each player takes 3 Team Actions into the powerup slots.]

#rule[Score Attack (1p).][No timer or powerups. Clears go to the intensity track and add to the next draw. Score is rounds survived.]

#rule[Boss Battle (1 to 4p).][No timer or powerups. A boss is the back of an unused heroine. Heroines play a round, then the boss hits whoever lacks its active pattern. Clears go face up to the boss, and enough break a shield. Win when none remain. #gap[bullets drawn per shield, boards show it]]
