#import "../../template/teach.typ": *

#show: teach-sheet.with(
  title: [7 Wonders Duel expansion patches],
  meta: [patches keyed to the base spine · +N insert after step N · \~N amend step N · =N replace step N · #official / #fanmade],
  legend: false,
)

#section[Base spine (keys only)]

Resolve which modules are on the table once at setup, then read a fixed path.

+ Goal: three ways to win: military advance, six science symbols, or most points at the end of Age III
+ Setup: wonders draft, three age decks, progress tokens.#houserule[Draft variant (S8): after the first 4 wonders show, the player who will not start Age I picks who drafts first, and the other drafts first in the second group. Simulated first-player win rate drops from 67% to 60%. Base game only.]
+ The card pyramid: take an uncovered card, build it, discard it for coins, or bury it under a wonder
+ Age transition and who chooses first
+ Scoring

#section[#official Pantheon]

#patch(
  "~2",
)[Age I: 5 random Mythology tokens go on face-down pyramid cards, then flip face up. Age II: the Gate fills the last slot, Divinities flip up, and 3 Offering tokens go on face-down cards. Age III: the Guilds and 3 random cards leave, and 3 random Grand Temples join.]

#patch(
  "+3a",
)[Pantheon action (Age II on): activate a Divinity or the Gate instead of taking a pyramid card. Pay your side's printed slot cost (farther costs more) in coins and single-use Offering tokens. The Gate costs twice its slot.]

#exception[Flip a card carrying a token][take the token at the end of your turn. A Mythology token lets you draw 2 from that deck, seat one face down in any empty slot, and return the other to the top (S1)]
#exception[Anubis (2016 to 2020 copies)][the victim keeps the Wonder's instant effects and can rebuild it (S3)]
#exception[Zeus][discard any pyramid card, face up or down, and take its token (S3)]
#exception[Law token and Ishtar][each is a new science symbol. With both, take a Progress token (S3)]

#section[#official Agora]

#patch(
  "~1",
)[Fourth win: control all 6 Chambers at any moment and the game ends at once. Control means strictly more cubes than your opponent, and a tie controls nothing. Chambers score 1 to 3 points at the end, and blue-card points break ties.]

#patch(
  "+3b",
)[Senators and Conspiracies. A Senator costs as many coins as Senators you already own. A Politician gives 1, 2, or 3 Senate actions (0 or 1, 2 or 3, 4 or more blue cards), each a Place or a Move. A Conspirator gives one action only, Place or Conspire. To prepare a Conspiracy, slide any pyramid card under it as your whole turn. Trigger one at the start of a later turn (two on a Curia Julia turn), then play that turn normally.]

#exception[Placing a cube][Politicians reach only their card's section. Placing and moving are optional, and a cube just placed can move (S2, S3)]
#exception[Coercion][with no card of that color to swap, you still place the cube. A Progress token won from a broken pair stays (S3)]

#section[#official Agora + Pantheon]

Each turn: trigger a Conspiracy (optional), then take a pyramid card or activate a Pantheon card (mandatory). Teach one expansion per game first.#houserule[One reviewer's advice (S6), not a rule.]

#section[#fanmade Solo]

#patch(
  "=1",
)[You play against a Leader with scripted behaviour.]

#patch("+2a")[Choose a Leader as your opponent.]

#patch(
  "=3",
)[The opponent's turn is driven by Decision cards rather than decisions.]

Say at the table: solo is a fan print-and-play built around Leaders and Decision cards, not an official mode.

#section[#fanmade Solo + Pantheon]

#patch(
  "+2a′",
)[Three additional Leaders available as opponents (Caligula, Sappho, Imhotep), using progress tokens and extra turns. #gap[fan rules PDF]]

#patch(
  "~2a",
)[Some Decision cards are updated when Pantheon is in. #gap[fan rules PDF]]

#section[#fanmade Solo + Agora]

#patch(
  "+0",
)[No new Leaders. Agora's progress tokens have no effect for the Leader, but base and Pantheon Leaders interact with the senate and decrees. #gap[fan rules PDF]]

#patch(
  "~2a",
)[The Leader's turn gains senator cards and influence cubes via Decision cards. #gap[fan rules PDF]]

#section[#fanmade Solo + Pantheon + Agora]

#patch(
  "~2",
)[Exists only with both modules: merge the Decision cards from both expansions (3 with the Pantheon icon, 5 with the Agora icon, 4 with none). #gap[fan rules PDF]]

Solo sections are fan material, so verify them against the fan files. Patches don't compose, so list the stacks you own.
