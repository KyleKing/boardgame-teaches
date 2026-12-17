#import "../../template/teach.typ": *

#show: teach-sheet.with(
  title: [Deception expansion patches],
  meta: [patches keyed to deception.typ · +N insert after step N · \~N amend step N · =N replace step N · #official / #fanmade],
  legend: false,
)

#section[Base spine (keys only)]

+ 1 Goal and what kind of game this is
+ 2 Keystone and roles
+ 3 Deal cards and badges
+ 4 Close eyes: the crime
+ 5 Round 1: markers
+ 6 Presentations and the one-shot guess
+ 7 Rounds 2 and 3
+ 8 Ending

#section[#official Undercover Allies]

With or without Allies is a setup choice. Resolve it once, then read only the patches below. All three roles are optional, and roles can be mixed freely. First game with Allies: add one role at a time so the table learns one new eyes-closed beat per game.#houserule[One role at a time is a house suggestion, not a rule.]

Shuffle the new clue and means cards into the base decks, and the new Scene tiles into the tile deck. Both stay in for later games.

#patch("~2")[
  Three new roles join the role pool. Protective Detail needs a Witness, and wins with the Investigators. Lab Technician (recommended 7 or more) wins with the Investigators. Inside Man (recommended 8 or more) wins with the Murderer team. The expansion supports up to 14 players.
  #branch[6P][Scientist, Witness, Murderer, Accomplice, 2 Investigators]
  #branch[7P][Scientist, Witness, Lab Technician, Murderer, Accomplice, 2 Investigators]
  #branch[8P+][Scientist, Witness, Lab Technician, Murderer, Accomplice, Inside Man, 2 or more Investigators]
  #branch[4–5P][No Allies role is suggested. #gap[rulebook for 4 to 5 players]]
  #branch[9–14P][Add Investigators to the 8P set. #gap[role table for 9 to 14 players]]
  Protective Detail may replace an Investigator in any Witness game. That makes Reversal harder for the Murderer team.
]

#patch(
  "~3",
)[Two extra badge tokens come with the expansion for large tables. #gap[component count, the page lists only 2 badges for up to 14 players]]

#patch("+4a")[
  Protective Detail opens their eyes after the Witness closes theirs. #do[Point at the Witness. They nod.] #say[Protective Detail, close your eyes.] The Witness does not learn who the Protective Detail is.
]

#patch("~5")[
  Variant, Unknown Location: use the single Location of Crime tile instead of choosing from the original four. Harder for Investigators.
]

#patch("+6a")[
  The Allies Phase, run by the Scientist with all eyes closed, between round one and round two's tile replacement. #gap[whether it falls before or after round one's presentations]
  + Everyone closes their eyes. Check.
  + Lab Technician opens their eyes and points at one clue or means card. Confirm the card by gesture or mouthing its name, then thumbs up if it is part of the crime, thumbs down if not. They close their eyes.
  + Inside Man opens their eyes and points at one player, themselves allowed. Note it. They close their eyes.
  + Everyone opens their eyes. The chosen player's badge is removed.
  #gap[what losing the badge means for that player's guess; the rulebook says it happens before they guess]
]

#patch("~7")[
  Optional Event tile, The Perfect Crime: the Scientist reads it aloud, secretly looks at the next tile in the deck and sets it aside face down. The Scientist may now use markers to mislead. #gap[the transcriptions disagree: an Event tile set aside means the Scientist wins with the Murderer team at once, or the set-aside tile is revealed at game end to decide it]
]

#patch("~8")[
  Win conditions: Lab Technician and Protective Detail win with the Investigators. Inside Man wins with the Murderer team. Roles stay hidden to the end, including claiming a role without showing the card.
]

#section[Combinations checked]

Base only, and base plus Allies roles in any mix. No other expansion is covered. Allies sources are rulebook transcriptions, so verify the printed rulebook before printing.
