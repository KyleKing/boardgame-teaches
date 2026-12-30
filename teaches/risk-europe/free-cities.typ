// Two or three players. House rules on trial: free cities in place of the
// mercenaries, permanent crowns, dealt cities, 5 dice against 3, and six rounds.
// Reasons in ideas.toml. The drawing helpers are in art/booklet.typ.
#import "../../template/teach.typ": (
  house, ipad, muted, next-column, see, tab, version,
)
#import "art/art.typ": castle, crown, ink, mid, unit
#import "art/booklet.typ": *
#import "art/theme.typ": achievement, display, double-rule, numeral

#show: booklet.with(title: "Risk: Europe house rules")

// ---------- the round ----------

// A box to tick with a pencil.
#let tick-box = box(
  width: 9pt,
  height: 9pt,
  baseline: 1pt,
  stroke: 0.8pt + ink,
)
// Rules that are only in the game when the table ticks them.
#let ideas = toml("ideas.toml").ideas
#let idea(id) = ideas.find(i => i.id == id)
#let variants = ("loot-dice", "barbarian-camps", "rival-kingdoms").map(idea)

#let title-block(size: 44pt, name, subtitle) = align(center, stack(
  spacing: 9pt,
  achievement(column-w, height: 74pt),
  display(size, top-edge: "cap-height", bottom-edge: "baseline", name),
  v(6pt),
  text(size: 13pt, subtitle),
  double-rule,
))
#let goal = {
  set par(leading: 0.42em)
  text(
    size: 13.5pt,
  )[*Have 9 crowns at the end of a round to win,* or 11 with two players. After round 6, whoever has the most wins.#ours]
}
#let round-steps = {
  let step(n, name, body, ..refs) = (
    numeral(n, size: 21pt),
    [*#name* \ #body],
    text(
      size: small,
      fill: muted,
      refs.pos().map(((what, name)) => [#what, #see(name)]).join(linebreak()),
    ),
  )
  grid(
    columns: (28pt, 1fr, auto),
    align: (std.left + horizon, std.left, std.right),
    inset: (x, y) => (y: 5.5pt, left: if x == 2 { 6pt } else { 0pt }),
    stroke: ruled(open: true),
    ..step(
      1,
      [Turn over the free cities' card#ours],
      [You'll see a raid coming before you plan],
      ([guards], "Guards"),
    ),
    ..step(
      2,
      [Choose two order cards],
      [Stack them face down, with the first on top],
    ),
    ..step(
      3,
      [Play the top cards],
      [Go clockwise from the First Player Marker],
      ([cards], "Cards"),
      ([moving], "Moving"),
    ),
    ..step(
      4,
      [Play the bottom cards],
      [Keep the same order, even if the marker moved],
      ([money], "Money"),
      ([bonuses], "Bonuses"),
    ),
    ..step(
      5,
      [Play the free cities' card#ours],
      [Add guards, or raid the leader],
      ([guards], "Guards"),
    ),
    ..step(
      6,
      [Fight the battles],
      [Whoever has the marker chooses the order],
      ([battles], "Battles"),
      ([archers], "Archers"),
    ),
    ..step(
      7,
      [Count crowns],
      [If nobody has won, start again from step 1],
      ([crowns], "Crowns"),
    ),
  )
}
// Where the hand resets and the game stops.
#let round-track = grid(
  columns: (1fr,) * 6,
  stroke: 0.9pt + ink,
  ..range(1, 7).map(r => box(width: 100%, height: 38pt, align(
    center + horizon,
    {
      display(18pt, str(r))
      linebreak()
      text(
        size: small,
        if r == 1 [round] else if r == 3 [cards back] else if r
          == 6 [last one] else { sym.space.nobreak },
      )
    },
  )))
)
#let playing-with = text(size: small, {
  [*Playing with:*]
  for i in variants { std.h(7pt) + tick-box + std.h(3pt) + lower(i.name) }
})
#let legend = text(
  size: small,
)[#house(size: 10pt) is a rule we changed. The official ones are on #see("Changes").]

#tab("Round")
#title-block([Risk: Europe], [House rules for 2 or 3 players])
#v(9pt, weak: true)
#goal
#v(12pt, weak: true)
#round-track
#v(8pt, weak: true)
#playing-with
#v(6pt, weak: true)
#legend
#v(12pt, weak: true)
#next-column
#round-steps

// ---------- setup ----------

#sheet("Setup", [Setup], mark: "tent")[
  #rows(
    (
      [Each player],
      [An army with its war banner and 8 order cards, 5 coins, a castle, and our reference card. Leave the reminder cards in the box],
    ),
    (
      [Guards#ours],
      [Shuffle the order cards of a spare army and put them face down],
    ),
    ([Teach], [Read #see("Aloud") aloud]),
    (
      [First player],
      [Hide coins in your fist and reveal them together. The highest bidder pays, takes the First Player Marker, and goes first. Roll off ties],
    ),
    (
      [First city],
      [In turn order, pick a city with a gold crown. The bonuses are on #see("Bonuses")],
    ),
    (
      [Second city#ours],
      [Shuffle the bonus tiles of the other gold-crown cities and deal one each. With two players, deal two each],
    ),
    (
      [Collect],
      [Each city's bonus tile, and its tax value in coins. Move your war banner to your number of crowns],
    ),
  )
  #part[What goes in each city#ours]
  #grid(
    columns: (label-w + gap, 1fr),
    align: horizon,
    inset: cell-inset(icons: true),
    stroke: ruled(),
    [*You picked*],
    run(
      ("crown", 1),
      ("castle", 1),
      ("footman", 4),
      ("archer", 1),
      ("cavalry", 1),
      ("siege", 1),
    ),

    [*You were dealt*],
    run(("crown", 1), ("footman", 4), ("archer", 1), ("cavalry", 1)),

    [*Other gold*], run(("footman", 3), ("cavalry", 1), side: "def"),
    [*Black crown*], [Empty],
  )
  #v(2pt)
  Rome gets 2 crowns. Your units can start in one neighboring territory too, if it has no city. With two players, take a second castle for one of the cities you were dealt.
]

#sheet("Aloud", [Read this aloud], mark: "trumpet")[
  #rows(
    (
      [Winning#ours],
      [We're rival monarchs, and you win by having nine crowns at the end of a round, or eleven if it's just two of us. If nobody has that many after round six, whoever has the most wins.],
    ),
    (
      [Crowns#ours],
      [Most crowns come from cities. Some are empty and you can walk right in, and the rest you have to fight for. If you take a city from another player, you also get a crown that you keep even if you lose the city. You can buy crowns for ten coins too.],
    ),
    (
      [Cards#ours],
      [We all have the same eight order cards. Every round we each pick two in secret and stack them face down. We go around playing our top cards, and then around again for the bottom ones. You get your cards back after round three.],
    ),
    (
      [Orders],
      [Each card gives you a choice of two orders. Three of the cards let you tax or spend, and the others move your army. Expand takes you into new land, and Manoeuvre moves you around your own.],
    ),
    (
      [Planning],
      [You can't switch your cards once they're down, so if you want to tax and then spend that money, put tax on top.],
    ),
    (
      [Attacking],
      [To attack someone, you just move in. The fighting waits until the end of the round, so you both have time to send help.],
    ),
    (
      [Guards#ours],
      [The cities nobody owns have guards, and they get a card too. We turn it over before we pick ours, so you'll see a raid coming.],
    ),
  )
]

// ---------- orders and moving ----------

#sheet("Cards", [Order cards], mark: "quill")[
  #lead[D][o one of the two orders. If the card has a bonus at the top, you get that too, before or after the order.]
  #grid(
    columns: if ipad { 3 } else { 5 },
    column-gutter: 1fr,
    row-gutter: 3pt,
    order-card(2, [Tax], [Spend], none),
    order-card(1, [Tax], [Spend], [King Me]),
    order-card(2, [Expand], [Manoeuvre], [Fortify]),
    order-card(1, [Expand], [Manoeuvre], [Siege \ Assault]),
    order-card(2, [Split Expand], [Manoeuvre], none),
  )
  #next-column
  #part[Bonuses]
  #rows(
    (
      [King Me],
      [Take the First Player Marker. Whoever ends the round with it chooses the order of battles and starts the next one],
    ),
    (
      [Fortify],
      [Add 3 footmen to one of your cities, or 4 to a territory with your castle. You can't add them to a city or castle you're attacking],
    ),
    (
      [Siege Assault],
      [Pick a territory of yours and an enemy one that shares a land border. Fire all your Siege Weapons there, or all your archers#ours. The enemy removes a unit for each hit and doesn't fire back],
    ),
  )
  #shots(
    ("siege", [Siege Weapon], [2 dice each], 3),
    ("archer", [Archer], [1 die each], 5),
  )
  #v(2pt)
  You can't fire from a disputed territory or into one. Units that fire can still fight this round.
]

#sheet("Moving", [Moving], mark: "cavalry")[
  #rows(
    (
      [Expand],
      [Move units from one territory into one next to it that's empty or an enemy's, and leave at least 1 behind. Split Expand can go into two],
    ),
  )
  #strip(
    (
      (30, "other", [empty], none),
      (36, "yours", [yours], run(("footman", 3))),
      (34, "other", [enemy], run(("footman", 2), side: "def")),
    ),
    move(35, 20),
    move(61, 72.5),
  )
  #rows(
    (
      [Manoeuvre],
      [Move units from one territory up to 2 steps through your own land. They can join your dispute, but stop there. Leave 1 in a city or castle],
    ),
  )
  #strip(
    (
      (17, "yours", [yours], none),
      (8, "sea", none, none),
      (17, "yours", [yours], none),
      (30, "yours", [yours], run(("footman", 2))),
      (
        28,
        "dispute",
        [disputed],
        two-sides(1, 1),
      ),
    ),
    move(48, 34),
    move(32, 10),
    move(66, 75.5),
  )
  #next-column
  #rows(
    (
      [Castles],
      [You need a Siege Weapon to attack a castle, but any unit can claim one nobody owns],
    ),
  )
  #strip(
    (
      (33, "yours", [yours], run(("footman", 2))),
      (34, "other", [enemy], run(("castle", 1), ("footman", 1), side: "def")),
      (33, "yours", [yours], two("siege", "footman")),
    ),
    move(25.5, 41, ok: false),
    move(74.5, 59, ok: true),
  )
  #rows(
    (
      [Disputes],
      [Nobody can Expand into a dispute. Only the defender can Expand out, and has to leave as many units as the attacker has],
    ),
  )
  #strip(
    (
      (25, "other", [empty], none),
      (
        50,
        "dispute",
        [disputed],
        two-sides(2, 3),
      ),
      (25, "other", [empty], none),
    ),
    move(28.5, 11, ok: false, mark: 0.5),
    move(71.5, 89, ok: true, mark: 0.5),
  )
  Dashed sea lines count as borders. For Expand, that's our interpretation#ours.

  If an army doesn't fit, leave 1 unit on the map and put the rest next to the board, with a cord between them#ours.
]

// ---------- battles ----------

#sheet("Battles", [Battles], mark: "swords")[
  #battle-flow
  #v(15pt, weak: true)
  #rows(
    open: true,
    (
      [Each rank],
      [Both sides roll at the same time. Then each side chooses which units to lose, one for every hit. Red dice are hits],
    ),
    (
      [Castle],
      [The defender can reroll all their dice in one rank, once each time through the ranks],
    ),
    ([Winner], [Gets the land, city, and castle]),
    (
      [Nobody left],
      [Any crown goes back to the supply],
    ),
    (
      [Out of dice],
      [Roll in batches, and remove losses once both sides finish the rank],
    ),
  )
]

#sheet("Archers", [Supporting archers], mark: "archer", ours: true)[
  #lead[A][rchers can roll in a battle from a territory of yours next to it, or across a dashed sea line.]
  #strip(
    (
      (39, "yours", [attacker's], run(("footman", 1), ("archer", 3))),
      (
        38,
        "dispute",
        [battle],
        two-sides(2, 1, gap: 22pt),
      ),
      (
        23,
        "other",
        [defender's],
        run(("archer", 1), ("footman", 1), side: "def"),
      ),
    ),
    below: 6pt,
    shoot(35.5, 43),
    shoot(80, 73.5),
  )
  #captions(
    (39, [2 dice, for 2 units in the battle]),
    (38, []),
    (23, [1 die]),
  )
  #part[Who can support]
  #rows(
    (
      [How many],
      [One archer for each of your units in the battle. As you lose units, fewer archers can roll],
    ),
    (
      [Stay behind],
      [Each territory they support from keeps at least 1 unit out of the fight],
    ),
    (
      [Once a round],
      [An archer can support one battle a round, and none if its own territory is disputed],
    ),
  )
  #part[During the battle]
  #rows(
    (
      [Rolling],
      [They roll in rank 2 with your other archers. They don't roll in the General Attack],
    ),
    (
      [Taking hits],
      [When you take a hit in any rank, you can remove a supporting archer in place of a unit in the battle],
    ),
    (
      [Losing],
      [You lose when you have no units in the battle, even if you still have supporting archers],
    ),
    ([Winning], [They stay where they are]),
  )
]

// ---------- money ----------

// What a Spend order buys: picture, price, name.
#let goods = (
  (unit("footman", size: 30pt), 1, [Footman]),
  (unit("archer", size: 30pt), 2, [Archer]),
  (unit("cavalry", size: 30pt), 3, [Cavalry]),
  (unit("siege", size: 30pt), 10, [Siege]),
  (castle(size: 28pt), 12, [Castle]),
  (crown(size: 30pt), 10, [Crown card]),
)
#sheet("Money", [Tax and Spend], mark: "chest")[
  #rows(
    (
      [Tax],
      [Pick one of your cities. Collect its tax value, the tax value of every city connected to it, and 1 coin for every other connected territory],
    ),
  )
  #strip(
    below: 4pt,
    (
      (20, "yours", [city], coin(4)),
      (20, "yours", [land], coin(1)),
      (20, "dispute", [disputed], two-sides(1, 1)),
      (20, "yours", [land], coin(1)),
      (20, "yours", [city], coin(3)),
    ),
  )
  #block(above: 0pt, below: 10pt, stack(
    dir: ltr,
    bracket(40, [5 coins]),
    box(width: 0.2 * column-w, height: 23pt, mid(0.1 * column-w, 15pt)[or]),
    bracket(40, [4 coins]),
  ))
  Land borders and dashed sea lines connect. A disputed territory pays nothing and breaks the connection, so here you'd choose a side.
  #v(16pt, weak: true)
  #next-column
  #rows(([Spend], [Buy as much as you can afford]))
  #v(3pt)
  #grid(
    columns: (1fr,) * 6,
    row-gutter: 5pt,
    align: center + horizon,
    ..goods.map(g => g.at(0)).flatten(),
    ..goods.map(g => coin(g.at(1))),
    ..goods.map(g => text(size: small, g.at(2))),
  )
  #v(10pt)
  #rows(
    open: true,
    ([Units], [Go in your cities, or in territories with your castle]),
    ([Castles], [Go in any territory of yours without one]),
    ([Crown cards], [One a round, and nobody can take it from you]),
    ([Disputes], [Nothing you buy can go into a disputed territory]),
  )
]

#let bonus(city, when, get) = (strong(city), when, get)
#let bonus-table(..cells) = grid(
  columns: (label-w + gap, 1fr, 4 * icon + 6pt),
  align: left + horizon,
  inset: (y: 5.6pt),
  stroke: ruled(),
  heads([City], [When you], [You get]),
  ..cells,
)
#sheet("Bonuses", [City bonuses], mark: "tower")[
  #lead(
    below: 14pt,
  )[A][bonus starts on the turn after you take the city. The units from London, Paris, and Madrid go in that city.]
  #bonus-table(
    ..bonus([London], [Tax London], run(("archer", 2))),
    ..bonus([Paris], [Tax Paris], run(("cavalry", 1), ("footman", 1))),
    ..bonus([Madrid], [Tax Madrid], run(("footman", 4))),
    ..bonus([Constantinople], [Buy a Siege Weapon], run(("footman", 4))),
    ..bonus([Stockholm], [Attack and win the battle], pad(
      left: 1.5pt,
      coin(
        4,
      ),
    )),
    ..bonus([Berlin], [Buy a castle], [it for 9 coins]),
    ..bonus([], [Expand or Split Expand], [a Manoeuvre after]),
    ..bonus([Rome], [Own it], run(("crown", 2))),
    strong[Kiev],
    grid.cell(
      colspan: 2,
    )[Your new units can go in any territory connected to Kiev that isn't disputed],
  )
]

// ---------- crowns and free cities ----------

#sheet("Crowns", [Crowns], mark: "throne")[
  #grid(
    columns: (1fr, 62pt, 62pt, 58pt),
    align: (
      left + horizon,
      center + horizon,
      center + horizon,
      right + horizon,
    ),
    inset: cell-inset(),
    stroke: ruled(),
    heads([], [City's crown], [Permanent], [Coins]),

    [Move into an empty city], crown(size: icon), [], [tax value],
    [Beat a free city's guards#ours], crown(size: icon), [], [tax value],
    [Take a city from a player#ours],
    crown(size: icon),
    crown(size: icon),
    [none],

    [Buy a crown card], [], crown(size: icon), [pay 10],
  )
  #rows(
    open: true,
    (
      [City's crown],
      [Goes to the player who takes the city, or to the supply if guards do. Rome has 2],
    ),
    (
      [Permanent#ours],
      [Yours for the rest of the game. Get one a round by taking a city, and one by buying a card],
    ),
    (
      [Keep track],
      [Move your war banner for every crown you gain or lose. Take one of the other player's spare footmen for each permanent crown from a city],
    ),
    ([Bonus tile], [Goes with the city's crown]),
  )
  #part[Losing and winning]
  #rows(
    (
      [No cities],
      [You're out at the end of the round. With a permanent crown, you get one more round to take a city, but you can't tax until you do],
    ),
    (
      [Winning#ours],
      [9 crowns at the end of a round, or 11 with two players. After round 6, the most crowns],
    ),
    (
      [Ties],
      [Most territories, then most coins. The First Player Marker counts as 10 coins],
    ),
  )
]

#sheet("Guards", [Free cities], mark: "griffin", ours: true)[
  #lead[N][obody owns a free city. Its guards follow the card you turned over at the start of the round.]
  #rows(
    open: true,
    ([Tax or Spend], [Add 2 footmen to each free city, up to 4 units]),
    ([Fortify], [Add 1 cavalry to each one with under 4 units]),
    (
      [Split Expand, Siege Assault],
      [Raid the leader. If they can't, add footmen as above],
    ),
  )
  #v(2pt)
  Empty cities get units too. Cities in a dispute don't.
  #part[Raids]
  #v(3pt)
  #strip(
    (
      (27, "other", [leader], run(("footman", 2), side: "def")),
      (42, "yours", [free city], run(("footman", 4))),
      (31, "other", [leader], run(("footman", 3), side: "def")),
    ),
    below: 6pt,
    move(31.7, 21.8, ok: true, mark: 0.9),
    move(64.3, 72.5, ok: false, mark: 0.9),
  )
  #captions(
    (27, [3 beats 2]),
    (42, [1 guard stays]),
    (31, [3 and 3 is a tie]),
  )
  #rows(
    open: true,
    ([Leader], [Whoever has the most crowns, then most coins]),
    (
      [Guards],
      [One stays, and the rest raid a territory next door if they outnumber the leader's units there],
    ),
    ([Safe], [Castles and disputed territories]),
    (
      [Only one],
      [If more than one city could raid, choose the biggest raid, then a raid on a city, then the weakest defense],
    ),
    (
      [Battle],
      [Fight it with the others. Someone who isn't in it rolls for the guards, who lose footmen first],
    ),
  )
]

// ---------- what changed ----------

// The version, and how to see what changed since.
#let printing(game) = text(size: 8.5pt, fill: muted)[
  Version #version. For every change since, run #raw("mise run changes " + game + " " + version.split(" ").last().trim("+")).
]

#let change(what, was, now) = (strong(what), was, now)
#let change-table(..cells) = grid(
  columns: (label-w + gap, 1fr, 1fr),
  inset: (x, y) => (
    ..cell-inset()(x, y),
    right: if x == 1 { 8pt } else { 0pt },
  ),
  stroke: ruled(),
  heads([], [Official, 3 players], [Ours]),
  ..cells,
)
#sheet("Changes", [What we changed], mark: "scroll")[
  #change-table(
    ..change([Spare army], [Mercenaries, by bid], [Guards in the free cities]),
    ..change([Second city], [You pick it], [You're dealt it]),
    ..change(
      [Starting units],
      [5 footmen a city],
      [Mixed units, on #see("Setup")],
    ),
    ..change([Take a city], [Its crown], [Its crown, plus a permanent one]),
    ..change(
      [To win],
      [8 crowns],
      [9, or 11 with two players, or the most after round 6],
    ),
    ..change([Cards back], [After round 4], [After round 3]),
    ..change([General Attack], [3 dice against 2], [5 dice against 3]),
    ..change([Siege Assault], [Siege Weapons], [Siege Weapons or archers]),
    ..change([Archers], [Roll in their own battle], [Can support a battle too]),
  )
  #part[Variants]
  These aren't in the game unless you tick them on #see("Round").
  #v(3pt)
  #rows(..variants.map(i => (i.name, i.at("short", default: i.rule))))
  #v(1pt)
  #printing("risk-europe")
  #text(
    size: 8pt,
    fill: muted,
  )[Icons: game-icons.net, CC BY 3.0, by Lorc, Delapouite, Cathelineau, Skoll, and HeavenlyDog, changed]
]
