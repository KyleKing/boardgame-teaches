#import "../../template/teach.typ": *

#show: teach-sheet.with(
  title: [Deception: Murder in Hong Kong],
  meta: [4–12 players, hidden roles · about 20 minutes · three rounds, then the Murderer team wins by default · Undercover Allies patches live in patches.typ],
  legend: true,
)

#beat(key: "1", [Goal and what kind of game this is])[
  #say[One of us is a Murderer. The rest of you win by pointing at the one clue card and the one means card the Murderer picked. If nobody does that by the end of round three, the Murderer wins.]

  Set expectations: a talking game, round one will feel vague, and a wrong guess costs your only guess. The Murderer can be named and still win if the two cards stay unsolved.
]

#beat(key: "2", [Name the keystone, then the roles])[
  The keystone is the Scientist. I take that seat#houserule[Teacher as Scientist is a house convention. The rulebook only says to give the role to the most expressive player.] and everything the table learns comes through me.

  #say[I'm the Forensic Scientist. I know the answer and I can't speak. My only voice is six markers I put on tiles.]

  #branch[4–5P][Roles: Scientist, one Murderer, everyone else Investigators. No Accomplice or Witness.]
  #branch[6–12P][Add an Accomplice and a Witness if you want them. First game, add both from six players up. #gap[whether Witness requires Accomplice; one source says yes]]
  #branch[9–12P][Presentations drag. Shorten the 30 seconds if the table sags.]

  Say each hidden role's job out loud to the whole table, in the same words for every role, before dealing. See the briefing panel.
]

#beat(key: "3", [Deal cards and badges])[
  #do[Four red clue cards and four blue means cards face up in front of each player, facing out. One badge each. Roles dealt face down, my role revealed, my cards and badge back in the box.]

  Everyone can read everyone's cards. The solution is one clue and one means card in front of one player.
]

#beat(key: "4", [Close eyes: the crime])[
  #do[Run the script below. Look at the whole table before each change, then at the tile row, never at the Murderer.]

  #say[Everyone, close your eyes. Murderer, open your eyes. Point at one clue card and one means card.] #do[Nod.] #say[Murderer, close your eyes.]
  #branch[Accomplice][Accomplice opens eyes with the Murderer and sees the same pointing.]
  #branch[Witness][#say[Witness, open your eyes.] #do[Point at the Murderer, then the Accomplice. Witness nods.] #say[Witness, close your eyes.]]
  #say[Everyone, open your eyes.]
]

#beat(key: "5", [Round 1: I place six markers, you coached])[
  #do[Set aside Location of Crime and Cause of Death tiles. Shuffle the other Scene tiles face down. Show one Location, draw four more tiles, add Cause of Death.]

  Six tiles, one marker each, on one of the tile's six items. Markers never move.

  #do[Place one marker, then stop and let them talk.]
  #say[That marker is a clue about the real crime. What do you see in the cards in front of you that fits it?]

  Place the rest at an even pace while they talk, so speed tells them nothing.
]

#beat(key: "6", [Presentations and the one-shot guess])[
  After the sixth marker, a short free discussion. Then clockwise from my left, each player gets about 30 seconds to say what they think the clue and means cards are. Nobody interrupts, except to solve.

  #say[At any time, say "Let me Solve the Crime" and point at one clue card and one means card in front of another player. One shot each. Wrong, I say only "no", you give me your badge, and you keep talking but can't guess again.]

]

#beat(key: "7", [Rounds 2 and 3])[
  I draw a new tile and swap it for one placed tile. The Location and Cause tiles stay. Old tile and marker out, new tile in, marker on one of its items. Same discussion and presentations.

  Round 3 repeats it. The game ends right after the last player's third presentation, so a guess has to come before then.
]

#beat(key: "8", [Ending])[
  Correct solve: Investigators, Scientist, and Witness win at once. Every guess spent or the third round over: Murderer and Accomplice win.

  #branch[Witness game][After a correct solve, the Murderer and Accomplice secretly choose one player. If it is the Witness, they win anyway. Otherwise the Murderer is convicted.]
]

#strategy[
  Investigators: your guess is single-use, so a round-one hunch is expensive. Tiles that stay across rounds survived the Scientist's choice. ◇ inferred from the rules, no strategy source found.

  Murderer: you need both cards unnamed, not your name hidden. Steer attention to other cards and players.

  Witness: if the Murderer is caught they get one guess at you, so keep your role quiet.
]

#new-sheet[Teacher prep · the Scientist seat and briefing roles without a leak]

#section[Running the Scientist seat]

#rule[Voice.][Only the markers and "no" to a wrong guess. No words about the case, no gestures, no eye contact on the solution cards.]
#rule[Pace.][Order, speed, and hesitation read as clues, so keep a steady beat. Hesitating over a tile hints at what matters.]
#rule[After the Murderer points,][look away from those cards and do not look at them again. Look at the tile row or a neutral spot.]
#rule[Rules questions][get answered in a flat tone. Settle them before round one, not during evidence collection.]

#branch[Teacher is Scientist][Default. The teach and the hard seat are the same person, so models follow.]
#branch[Hand the seat to a player][Take them aside before dealing, give them the four lines above, remove the Scientist card from the role deck, hand it over, shuffle the rest. The Scientist is public anyway, so nothing leaks.]

#section[Briefing the Murderer and Accomplice]

Never whisper to a seat. A private word to one player marks them. Instead:

+ Before dealing, say every role's win condition aloud to the whole table in one pass#houserule[Whole-table role briefing is a house convention so no seat is singled out.]: the Murderer needs the two cards unnamed, the Accomplice helps, the Witness knows the culprits but not which is which.
+ Deal. Nothing else is said to any seat.
+ In the eyes-closed step, the only private channel is the pointing and the nod. The Murderer needs no coaching because the pass above already gave the goal.

New Murderers often forget they may guess too. The aloud pass says everyone has one shot.

#new-sheet[Back · rules first, then the genuine exceptions]

#section[These answer almost every question]

#rule[The Scientist never speaks about the case.][Markers and a "no" are the whole vocabulary.]
#rule[Markers never move.][A replaced tile takes its marker out, and the marker goes onto the new tile.]
#rule[Location of Crime and Cause of Death never get replaced.][Only the other four tiles can be.]
#rule[Everyone but the Scientist has one guess.][Murderer and Accomplice too.]
#rule[A wrong guess costs your badge and nothing else.][You stay in the discussion.]
#rule[Cards are open to everyone.][Hidden are only roles and the solution.]
#rule[No interrupting presentations,][except to say "Let me Solve the Crime".]
#rule[Roles stay hidden to the end.][Do not claim a role, even without showing the card.]

#section[Genuine exceptions, by when they fire]

#exception[Evidence collection: questions to the Scientist][allowed, answering is optional, and a refusal to answer is fine]
#exception[Round 3 ends][the game ends right after the last third presentation. No guesses afterward]
#exception[Everyone is out of guesses][Murderer team wins, even if the Murderer was named]
#exception[Correct solve in a Witness game][Reversal, the Murderer team secretly picks a player, the Witness picked means they win]

#section[Variants and house notes]

#branch[Event tiles][After round 1, shuffle Event tiles into the draw deck. Read aloud if drawn in round 2 or 3. Off by default.]
#branch[Easier or harder][Deal 3 clue and 3 means cards each, or 5 each. #gap[confirm with a printed rulebook]]
#branch[4P][Fast and thin. Better as an introduction than as the table's favorite.]

°: house conventions are marked in the text. Sources and trust levels are in sources.md.
