#import "../../template/teach.typ": *

// Line-art helpers for the diagrams.
#let cell(body, dash: none, weight: 0.6pt) = box(
  inset: 5pt,
  radius: 2pt,
  stroke: (paint: accent, thickness: weight, dash: dash),
  align(center, body),
)
#let to = sym.arrow.r
// Shrinks to fit the narrower column on the iPad.
#let flow(between: to, ..steps) = layout(room => {
  let row = stack(
    dir: ltr,
    spacing: 5pt,
    ..steps.pos().intersperse(align(horizon, between)),
  )
  let fit = calc.min(100%, room.width / measure(row).width * 100%)
  align(center, scale(fit, reflow: true, row))
})

#show: teach-sheet.with(
  title: [Risk: Europe],
  meta: [2–4 players · win by holding enough crowns at the end of any round],
  legend: true,
)

#beat[Goal first][
  #do[Everyone takes an army, war banner, reminder card, 8 King's Orders cards, 5 silver, 1 crown, 1 castle]

  You're medieval monarchs. Crowns win the game: you get them by holding cities, taking other people's cities, or buying them outright.

  #branch[4P][#say[Hold seven crowns at the end of any round and you win.]]
  #branch[2–3P][Mercenary armies fill the empty seats, and the target is 8 crowns for three players or 10 for two (patch sheet). Or use Regents °?.]
  #branch[°? Two coronations][No target. Eight rounds. Count crowns after round 4, then again after round 8 for double. Highest total wins.]
]

#beat[Bid, then place kingdoms][
  Bid for first player: hide any number of your five coins in your fist, all reveal at once. Highest bid pays it and goes first; everyone else keeps their money. Ties roll off.

  In order, each player places completely before the next: pick a Gold Crown City, crown and castle go there, collect its bonus tile and its tax value in coins, war banner on space 1 of the Crown Tracker, and split 10 footmen between that city and one adjacent non-city territory.

  #branch[Rome][Rome starts you one space further up the crown track: banner on space 2.]
]

#beat[The cards teach themselves][
  #say[Don't read your cards to me and I won't read them to you.]

  Look at your eight order cards now. Each has two options and they say what they do. Ask about anything unclear, then we start.
]

#beat[The round structure, before anything else][
  Everyone secretly stacks two order cards, face down. Top card resolves on Turn 1, bottom on Turn 2, and you cannot reorder them. Then all battles resolve, in the order chosen by whoever holds the First Player Marker by then. Both cards discard; your hand shrinks every round until all eight are gone. After every fourth round you take them all back.

  #do[Run a dry round: everyone names their two orders out loud, no resolution. Don't touch combat yet.]

  The consequence to say out loud: the pairing _is_ your plan for the round, and the order inside it decides whether you can afford it. Tax must go on top if you intend to Spend.

  Teach Expand and Tax only. Mention Manoeuvre when someone tries to move inside their own kingdom and discovers Expand won't do it.
]

#beat[Combat when the first battle happens, not before][
  Walk the ranked order live with dice in hand (on the arbitration sheet). The general attack is the only genuinely fiddly rule in the box, and it makes sense instantly with real units on the table.
]

#new-sheet[Player aid · leave face up]

#section[One round]

#flow(
  cell[Stack 2 cards \ #text(size: 7.5pt)[secret, order fixed]],
  cell[Turn 1 \ #text(size: 7.5pt)[top cards]],
  cell[Turn 2 \ #text(size: 7.5pt)[bottom cards]],
  cell[Battles \ #text(size: 7.5pt)[all resolve]],
  cell[Count \ #text(size: 7.5pt)[crowns]],
)

#section[Your eight cards]

#table(
  columns: (auto, 1fr, auto),
  align: (center, left, left),
  inset: 3.5pt,
  [*Cards*], [*Choose one*], [*Bonus*],
  [2], [Tax or Spend], [],
  [1], [Tax or Spend], [King Me],
  [2], [Expand or Manoeuvre], [Fortify],
  [1], [Expand or Manoeuvre], [Siege Assault],
  [2], [Split Expand or Manoeuvre], [],
)

Only three cards touch money, and they come back after round 4. #gap[card counts against your deck]

#section[Pairs, and what they pay for]

#table(
  columns: (auto, 1fr),
  inset: 3.5pt,
  [*Tax #to Spend*], [the economy round, and the usual opener],
  [*Spend #to Expand*], [buy a stack and push it out],
  [*Expand #to Expand*], [grab land fast, with no income this round],
  [*Expand #to Manoeuvre*], [attack, then reinforce the dispute],
  [*Manoeuvre #to Expand*], [gather a big stack, then hit with all of it],
)

*Costs:* Footman 1 · Archer 2 · Cavalry 3 · Siege Weapon 10 · Crown Card 10 · Castle 12

#strategy[
  *Crown cards finish games.* Nobody can take one back. One per round, eight in the game.

  *Empty cities go first.* One next to you is a crown plus its tax value.

  *Mix your army.* 6 footmen with 3 archers beat 10 footmen 90% of the time. The same 12 silver in footmen manages 72%.

  *Castles hold borders.* Attacking one takes a Siege Weapon.
]

#new-sheet[Arbitration sheet · rules first, then exceptions by phase]

#section[These answer most questions]

#rule[Disputes cut the land in two.][A disputed territory pays no tax, severs supply lines through it, and admits no third army for any reason. The two sides can still Manoeuvre units in.]

#rule[Committed units never retreat.][No manoeuvring out of a dispute, ever. Only the defender may expand out, leaving units equal to the attacker's count.]

#rule[Cities and castles are never abandoned.][They must keep 1 unit. Expand always leaves 1 unit behind anywhere, and only Manoeuvre may empty other land.]

#rule[New units land only in your cities and castle territories.][A new castle goes in any territory you control, one each. Nothing you buy goes into a dispute.]

#section[Expand and Manoeuvre]

#exception[Expanding into an occupied territory][it becomes disputed; battle resolves at end of round]
#exception[Expanding into your own or a disputed territory][not allowed, use Manoeuvre]
#exception[Split Expand][up to two adjacent unclaimed or enemy territories, one unit stays behind; moving into just one is fine]
#exception[Expanding into an enemy castle][only if the expanding army includes a Siege Weapon. Any unit can claim an unowned castle]
#exception[Manoeuvre range][up to 2 territories through your own supply lines; stops immediately on entering a dispute]

#section[Battles]

Both sides roll simultaneously, in ranked order, repeating the whole sequence until one army is gone. Remove casualties before the next rank. Only one side rolls a rank if only that side has those units.

#table(
  columns: (auto, 1fr, auto, auto),
  [*Rank*], [*Unit*], [*Dice*], [*Hits on*],
  [1], [Siege Weapons], [2 per weapon], [3+],
  [2], [Archers], [1 per archer], [5+],
  [3], [Cavalry], [1 per cavalry], [3+],
  [4], [General Attack], [see below], [compare highest],
)

General Attack: attacker rolls 3 dice with 3+ units, 2 with 2, 1 with 1. Defender rolls 2 dice with 2+ units, 1 with 1. Compare highest die from each side; higher scores a hit. Discard that pair, compare the next pair if both rolled two or more. Ties always go to the defender. Max two hits per general attack. Both sides only footmen: skip ranks 1–3 entirely.

#exception[Castle in a disputed territory][defender re-rolls all dice of one rank, each time the ranked order repeats]
#exception[Both armies wiped out][territory becomes unclaimed, crowns return to the reserve]

#section[One pass through a battle]

Attacker: 4 footmen, 2 archers. Defender: 3 footmen, 1 cavalry.

#table(
  columns: (auto, 1fr, auto),
  inset: 3.5pt,
  [*Rank*], [*Rolls*], [*Units left*],
  [2 Archers], [attacker 5, 2: one hit], [6 v 3],
  [3 Cavalry], [defender 4: one hit], [5 v 3],
  [4 General],
  [attacker 6, 4, 2 against 5, 4: 6 beats 5, and the tied 4s go to the defender],
  [4 v 2],
)

Both sides survive, so start again at rank 1. Each owner picks which units to lose.

#section[A dispute cuts your income]

#flow(
  between: line(length: 10pt, stroke: 0.6pt),
  cell[City \ 4],
  cell[Land \ 1],
  cell(dash: "dashed", weight: 1.2pt)[*Disputed* \ 0],
  cell[Land \ 1],
  cell[City \ 3],
)

Undisturbed, this kingdom taxes for 10. With the middle disputed, you pick one side: 5 or 4.

#section[Purchases and bonuses]

#exception[Crown cards][one purchase per player per round, even with two Spend orders; only 8 exist; the missions on the back belong to a variant, ignore them]
#exception[Tax value of a city][paid only to the first player to claim it, never for taking it in battle]
#exception[Castles][captured, never destroyed; one per territory; reserve empty means no more get built]
#exception[King Me bonus][revealer takes the First Player Marker; the last to reveal it that round keeps it and starts the next]
#exception[Siege Assault bonus][2 dice per Siege Weapon, hits on 3+, no defence dice; land only, not from or into disputes]
#exception[Fortify bonus][+3 footmen to a city or +4 to a castle you control; in a dispute only while defending]
#exception[Unusable card][still discards at end of round]

#section[Endgame]

#exception[°? Two coronations][round 4 crowns plus double round 8 crowns; tied totals go to most crowns now, then the usual tie-breakers]

#exception[Two players reach the crown target together][most territories wins, then most coins; the First Player Marker counts as 10 coins]
#exception[Player loses all cities][one grace round to retake one if they hold a crown card, otherwise eliminated; no taxing meanwhile]
