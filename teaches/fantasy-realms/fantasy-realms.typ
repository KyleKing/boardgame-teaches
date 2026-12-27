#import "../../template/teach.typ": *

#show: teach-sheet.with(
  title: [Fantasy Realms],
  meta: [2–6 players · Deluxe Edition, base game · build the best seven-card hand · add modules from the patch sheet after one game],
  legend: true,
)

#beat[Goal: seven cards that like each other][
  #say[You always hold seven cards. When the game stops, the best hand wins. A card's number matters less than who it's sitting next to.]

  #do[Deal seven each. Spread two spare cards face up and read one bonus and one penalty aloud. Shuffle them back in.]

  Four things on a card: name, suit, strength, and what it wants or hates. Only your own hand counts. Nothing another player holds helps or hurts you.
]

#beat[The whole turn][
  #say[Take one, then drop one. Take from the top of the deck, or any card lying face up in the middle. Then put one of yours face up in the middle.]

  Both halves are required. Spread the middle so every card stays readable. The very first player must take from the deck.
]

#beat[When it stops][
  #say[The game ends the moment there are ten cards in the middle.]

  Here is the part people miss. Taking from the deck adds a card to the middle. Taking from the middle swaps one for another. So only deck draws move the clock, and the whole table gets exactly ten of them.

  #do[Point at the middle whenever it hits seven.]
]

#beat[One open turn each, then play][
  #do[First lap: say what you took, what you dropped, and which card in your hand made you do it.#houserule[Teaching convention from this repo, not a rule. It shows new players the kind of reason to look for. Skip it if a player would rather not reveal a plan.]]

  Then play on in the normal way. Nobody needs the scoring rules on the back until the end, apart from one word:

  #say[If a card says it blanks something, that something is gone. No points, no suit, no name.]
]

#beat[Score out loud, together][
  Go one hand at a time, using the order on the back. Let the owner read their cards out and the table do the sums. The first hand takes a while, and it is the real teach for game two.

  #do[Or use the publisher's scoring page: wizkids.io/FRApp]
]

#strategy[
  *A pair with a plan beats a high number.* Look for two cards that name each other's suit, then ask what a third would add.

  *Penalties are prices.* A big card with an ugly penalty is a bargain if you can clear it, or if you hold nothing it hates.

  *The middle is a shop window.* What you drop, everyone can take. What others drop tells you which suits they have given up.

  *The clock is yours.* Happy with your hand? Draw from the deck and hurry it. Still building? Swap from the middle and hold the count.
]

#section[Two players]

Start with empty hands. On your turn take one from the middle, or draw two and drop one of them. Once you hold seven, take normal turns, even if the other player is still building. The game ends when both hold seven and the middle has at least 12.

#new-sheet[Back · scoring order, then exceptions]

#section[Score in this order]

+ *Copies.* Decide what Doppelgänger, Mirage, then Shapeshifter are
+ *Book of Changes.* Change one card's suit
+ *Clears.* Remove the penalties, or the words in them, that your cards clear
+ *Penalties and blanks.* Start with cards that nothing else blanks
+ *Add up.* Strength, plus bonuses, minus penalties, for every card not blanked

Highest total wins. On a tie, the hand with the _lower_ total base strength wins.

#section[These answer most questions]

#rule[Blanked means gone.][No name, suit, strength, bonus, or penalty, so it feeds nobody else either.]

#rule[_With_ pays once, _for each_ pays every time.][Two Wizards still give a "with any Wizard" bonus once.]

#rule[Clearing removes the penalty only.][The card keeps its suit, strength, and bonus.]

#rule[A clear counts even if its card is then blanked.][Clears happen first.]

#section[Worked example, the one that causes arguments]

Hand holds Blizzard (blanks Floods), Great Flood (blanks Flames and Lands), Wildfire (blanks Lands, among others), and Cavern (clears penalties on Weather).

+ Cavern clears Blizzard's penalty, so the Flood is safe
+ Great Flood blanks Wildfire and Cavern
+ Blizzard and Great Flood score. Cavern's clear still stands

Take Cavern out and Blizzard blanks the Flood. Then Blizzard and Wildfire are the pair left standing.

#section[Exceptions]

#exception[Mirage and Shapeshifter][take a name and suit only. Strength stays 0, and they gain no bonus or penalty. Copy only from the suits printed on the card. The copied card needn't be in your hand or in play]
#exception[Mirage or Shapeshifter may also][name just a suit, such as "a generic Weapon", or leave the card as it is]
#exception[Doppelgänger copies Basilisk][they blank each other unless a penalty is cleared]
#exception[Book of Changes][changes suit, not name. Bonuses that ask for a card by name still see it]
#exception[Rangers against Wildfire][no help. Rangers clear the word Army, and Wildfire never uses it]
#exception[Necromancer][takes its extra card at the end, before any scoring step]
