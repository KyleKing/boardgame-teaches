// The free cities rules as 12 half-letter pages, one topic to a spread. The same
// pages come out in reading order, or two to a side for a folded booklet.
#import "../../../template/teach.typ": hairline, muted
#import "art.typ": (
  at, badge, castle, crown, figure-of, gold, hit-faces, hot, ink, mid, paper,
  swords, unit, wash,
)
#import "panels.typ": (
  archers-map, battle-loop, blanks, moves-map, raid-map, start-cities, tax-map,
)

#let (page-w, page-h) = (5.5in, 8.5in)
// Home printers leave a quarter inch blank, so nothing sits closer than 0.3in.
#let (outer, inner) = (0.38in, 0.46in)
#let body-w = page-w - outer - inner

#let topics = (
  start: ([Setup], rgb("#5b4a3a"), 2),
  orders: ([Orders], gold, 4),
  battle: ([Battles], hot, 6),
  map: ([Map], rgb("#3f6b4f"), 8),
  crowns: ([Crowns], rgb("#4c4f7d"), 10),
)

#let shrink(body) = scale(
  body-w / 374.4pt * 100%,
  origin: top + left,
  reflow: true,
  body,
)
#let h(body) = block(above: 13pt, below: 6pt, sticky: true, context text(
  size: 13pt,
  fill: state("tone", ink).get(),
  strong(body),
))
#let note(body) = block(
  width: 100%,
  fill: wash,
  radius: 4pt,
  inset: 8pt,
  above: 10pt,
  below: 10pt,
  body,
)

// The pages are fixed boxes, so stop the build when one overflows.
#let room = page-h - 0.32in - 60pt - 0.45in
#let fits(title, body) = context {
  let tall = measure(block(width: body-w, body)).height
  assert(
    tall <= room,
    message: repr(title) + " is too tall by " + repr(tall - room),
  )
  body
}

// A page with the topic tabs across the top. The tabs are links on a screen.
#let sheet(n, topic, title, body) = box(width: page-w, height: page-h, {
  let tone = topics.at(topic).at(1)
  let left-side = calc.even(n)
  let x = if left-side { outer } else { inner }
  at(x, 0.32in, box(width: body-w, grid(
    columns: (1fr,) * topics.len(),
    column-gutter: 3pt,
    ..topics
      .pairs()
      .map(((key, (name, color, first))) => link(label("p" + str(first)), box(
        width: 100%,
        height: 17pt,
        radius: 3pt,
        fill: if key == topic { color } else { none },
        stroke: 0.7pt + if key == topic { color } else { luma(75%) },
        align(center + horizon, text(
          size: 9.5pt,
          weight: if key == topic { "bold" } else { "regular" },
          fill: if key == topic { paper } else { muted },
          name,
        )),
      )))
  )))
  at(x, 0.32in + 28pt, text(size: 21pt, fill: tone, strong(title)))
  at(x, 0.32in + 60pt, box(
    width: body-w,
    height: page-h - 0.32in - 60pt - 0.4in,
    {
      state("tone", ink).update(tone)
      set par(leading: 0.52em, spacing: 0.8em)
      fits(title, body)
    },
  ))
  place(
    if left-side { bottom + left } else { bottom + right },
    dx: if left-side {
      outer
    } else {
      -outer
    },
    dy: -0.3in,
    text(size: 9pt, fill: muted, str(n)),
  )
})

#let step(n, name, what) = (
  badge(n, size: 22pt),
  [#text(size: 14.5pt, strong(name)) \ #what],
)

#let units(..groups, size: 23pt) = box(baseline: 30%, {
  let all = groups
    .pos()
    .map(((kind, n)) => range(n).map(_ => figure-of(kind, size: size)))
    .flatten()
  grid(columns: all.len(), column-gutter: 1pt, ..all)
})
#let coins-of(n) = box(baseline: 30%, circle(
  radius: 11pt,
  fill: rgb("#f7dd93"),
  stroke: 1.1pt + gold,
  align(center + horizon, text(size: 13pt, number-type: "lining", strong(n))),
))
// A crown on a gold tile is one nobody can take back.
#let kept(size: 25pt) = box(
  baseline: 30%,
  width: size,
  height: size,
  radius: 4pt,
  fill: gold,
  align(center + horizon, crown(size: size * 0.8, tone: paper)),
)
#let lost(size: 25pt) = box(baseline: 30%, crown(size: size))

#let front = box(width: page-w, height: page-h, {
  at(inner, 0.4in, box(width: body-w, height: page-h - 0.8in, {
    align(center, {
      v(38pt)
      text(size: 38pt, strong[Risk: Europe])
      v(-20pt)
      text(size: 17pt, fill: gold, strong[House rules for 2 or 3 players])
      v(14pt)
      crown(size: 150pt)
      v(0pt)
      text(size: 21pt, strong[Get 9 crowns to win])
      v(-10pt)
      text(size: 13pt)[or 11 with two players]
      v(22pt)
      grid(
        columns: 5,
        column-gutter: 14pt,
        ..("footman", "archer", "cavalry", "siege").map(k => unit(
          k,
          size: 42pt,
        )),
        castle(size: 40pt),
      )
    })
    v(1fr)
    grid(
      columns: (1fr,) * topics.len(),
      column-gutter: 5pt,
      ..topics
        .values()
        .map(((name, color, first)) => link(label("p" + str(first)), box(
          width: 100%,
          fill: color,
          radius: 4pt,
          inset: (y: 7pt),
          align(center, text(
            fill: paper,
          )[*#name* \ #text(size: 10pt)[page #first]]),
        )))
    )
  }))
})

#let setup = sheet(2, "start", [Setup])[
  #h[Pieces]
  + Put the crowns, crown cards, castles, coins, and dice where everyone can reach them
  + Give each player an army with its war banner, reminder card, and 8 order cards, plus 5 coins and a castle
  + Shuffle the order cards of a spare army and put them face down. That army guards the free cities
  + Read page 3 aloud

  #h[Cities]
  + Everyone hides some coins in a fist and reveals them together. The highest bidder pays, takes the First Player Marker, and goes first. Roll dice to break a tie
  + In turn order, each player picks a city with a gold crown. Page 11 has their bonuses
  + Shuffle the bonus tiles of the other gold-crown cities and deal one to each player, who gets that city too

  #shrink(start-cities(mixed: true))

  #enum(
    start: 4,
    [Take the bonus tile and the tax value in coins for both cities],
    [Move your war banner up for each crown. Rome has two],
    [Put #units(("footman", 3), ("cavalry", 1), size: 17pt) from the spare army in every other gold-crown city. Cities with a black crown start empty],
  )

  #note[*With two players,* deal two tiles each. Take two castles, one for the city you picked and one for a city you were dealt.]
]

#let aloud = sheet(3, "start", [Read this aloud])[
  #set text(size: 13pt)
  #set par(spacing: 0.95em)
  *We're rival monarchs, and you win by having nine crowns at the end of a round,* or eleven if it's just two of us. If nobody has that many by the end of round six, whoever has the most wins.

  Most crowns come from cities. Some are empty and you can walk right in, and the rest you have to fight for. If you take a city from another player, you also get a crown that you keep even if you lose the city. You can buy crowns for ten coins too, and nobody can take those from you either.

  We all have the same eight order cards. Every round we each pick two in secret and stack them face down. We go around the table playing our top cards, and then around again for the bottom ones. You get your cards back after round three.

  Each card gives you a choice of two orders. Three of the cards let you tax or spend, and the others move your army. Expand takes you into new land, and Manoeuvre moves you around land you already have.

  You can't switch your cards once they're down, so if you want to tax and then spend that money, put tax on top.

  To attack someone, you just move in. The fighting waits until the end of the round, so you both have time to send help.

  The cities nobody owns have guards, and they get a card too. We turn it over before we pick ours, so you'll know if they're about to raid whoever's winning.

  #v(1fr)
  #text(
    size: 8pt,
    fill: muted,
  )[Icons: game-icons.net, CC BY 3.0, by Lorc, Cathelineau, Skoll, and HeavenlyDog, changed]
]

// One order card as it looks in your hand: the bonus on top, then the two orders.
#let order-card(count, bonus, first, second) = align(center, {
  box(width: 100%, height: 84pt, radius: 5pt, stroke: 1.1pt + ink, clip: true, {
    place(top, box(
      width: 100%,
      height: 24pt,
      fill: if bonus != none { gold } else { wash },
      align(center + horizon, text(size: 9.5pt, fill: paper, strong(bonus))),
    ))
    place(top, dy: 24pt, box(width: 100%, height: 60pt, inset: 2pt, align(
      center + horizon,
      {
        set par(leading: 0.35em, spacing: 0.35em)
        set text(size: 10pt)
        strong(first)
        parbreak()
        text(size: 9pt, fill: muted)[or]
        parbreak()
        strong(second)
      },
    )))
  })
  v(-7pt)
  text(size: 13pt, strong[× #count])
})

#let orders = sheet(4, "orders", [Order cards])[
  Choose one of the two orders on your card. If there's a bonus at the top, you get that too, before or after the order.

  #grid(
    columns: (1fr,) * 5,
    column-gutter: 5pt,
    order-card(2, none, [Tax], [Spend]),
    order-card(1, [King Me], [Tax], [Spend]),
    order-card(2, [Fortify], [Expand], [Manoeuvre]),
    order-card(1, [Siege Assault], [Expand], [Manoeuvre]),
    order-card(2, none, [Split Expand], [Manoeuvre]),
  )

  #h[King Me]
  Take the First Player Marker. Whoever has it at the end of the round chooses the order of battles and starts the next round.

  #h[Fortify]
  #grid(
    columns: (auto, auto, auto, 1fr, auto, auto, auto),
    column-gutter: 5pt,
    align: horizon,
    crown(size: 22pt),
    [city],
    units(("footman", 3)),
    align(center)[or],
    castle(size: 22pt),
    [castle],
    units(("footman", 4)),
  )
  Add footmen to one of your cities or castles, but not one you're attacking.

  #h[Siege Assault]
  Choose a territory of yours and an enemy territory next to it. Fire all your Siege Weapons there, or all your archers. The other player removes a unit for each hit and doesn't fire back.

  #let row(kind, name, n, need) = (
    figure-of(kind, size: 27pt),
    name,
    blanks(n, size: 19pt),
    hit-faces(need, size: 19pt, gap: 1.5pt),
  )
  #grid(
    columns: (30pt, 1fr, auto, auto),
    column-gutter: 10pt,
    row-gutter: 5pt,
    align: horizon,
    ..row("siege", [*Siege* \ 2 dice each], 2, 3),
    ..row("archer", [*Archers* \ 1 die each], 1, 5),
  )

  You can't fire across the sea, or if either territory is in dispute. Units that fire can still fight this round.
]

#let coins = sheet(5, "orders", [Tax and Spend])[
  #h[Tax]
  Choose a city and collect its tax value, plus the tax value of every city connected to it and 1 coin for every other connected territory. Land borders and dashed sea lines both connect.

  #shrink(tax-map())

  A disputed territory has a battle in it. It pays nothing and blocks the connection, so here you'd tax one side or the other.

  #h[Spend]
  #let price(icon, n, what) = align(center)[
    #box(icon) \
    #coins-of(str(n)) \
    #text(size: 10.5pt, what)
  ]
  #grid(
    columns: (1fr,) * 6,
    price(figure-of("footman", size: 32pt), 1, [Footman]),
    price(figure-of("archer", size: 32pt), 2, [Archer]),
    price(figure-of("cavalry", size: 32pt), 3, [Cavalry]),
    price(figure-of("siege", size: 32pt), 10, [Siege]),
    price(crown(size: 32pt), 10, [Crown card]),
    price(castle(size: 32pt), 12, [Castle]),
  )

  Buy anything you can afford, but only one crown card a round. New units go in your cities, or in territories where you have a castle. A castle can go in any territory you control that doesn't have one. Nothing you buy can go into a disputed territory.

  #note[If an army doesn't fit on the map, leave one unit there and put the rest next to the board, with a cord between them.]
]

#let battle = sheet(6, "battle", [Battles])[
  #v(4pt)
  #shrink(battle-loop(free: true))

  #note[If you run out of dice, roll in batches, and don't remove any losses until both sides have finished that rank.]
]

#let archers = sheet(7, "battle", [Supporting archers])[
  Your archers can roll in a battle from a territory next to it. They can also support across a dashed sea line.

  #v(4pt)
  #shrink(archers-map())

  #h[Who can support]
  - You can have one supporting archer for each of your units in the battle, so you can use fewer as you lose units
  - Each territory they support from has to keep at least one unit out of the fight
  - An archer can only support one battle a round, and none if their own territory is in dispute

  #h[During the battle]
  - They roll with the archers in rank 2, but not in the General Attack
  - When you take a hit, you can remove a supporting archer in place of a unit in the battle
  - You lose once you have no units left in the battle, even if you still have supporting archers
  - If you win, they stay where they are
]

#let moves = sheet(8, "map", [Expand and Manoeuvre])[
  #v(4pt)
  #shrink(moves-map())
]

#let cities = sheet(9, "map", [Free cities])[
  Nobody owns a free city. The guards there do what their card says, after everyone has played both of theirs.

  #table(
    columns: (92pt, 56pt, 1fr),
    align: horizon,
    [*Tax or Spend*], units(("footman", 2)), [in each free city, up to 4 units],

    [*Fortify*], units(("cavalry", 1)), [in each one with under 4 units],

    [*Split Expand* or \ *Siege Assault*],
    align(center, swords(size: 25pt)),
    [They raid the leader. If they can't, add 2 footmen as above],
  )

  Empty cities get units too, but cities in dispute don't.

  #h[Raids]
  The leader has the most crowns, or the most coins if that's tied. Guards raid when they'd outnumber the units next to them, after leaving one guard behind.

  #v(2pt)
  #shrink(raid-map())
  #v(-4pt)

  - They can't raid a castle or a disputed territory
  - Only one city raids. If more than one could, choose the biggest raid, then a raid on a city, then the weakest defense
  - Fight the raid with the other battles. Someone who isn't in it rolls for the guards, who lose footmen first
]

#let winning = sheet(10, "crowns", [Crowns])[
  #h[Getting crowns]
  #table(
    columns: (1fr, auto, auto),
    align: (left + horizon, center + horizon, center + horizon),
    column-gutter: 0pt,
    [Move into an empty city], lost(), coins-of([+]),
    [Beat the guards in a free city], lost(), coins-of([+]),
    [Take a city from a player], [#lost() #kept()], [no coins],
    [Buy a crown card], kept(), [#coins-of([10])],
  )
  #grid(
    columns: (auto, 1fr),
    column-gutter: 8pt,
    row-gutter: 6pt,
    align: horizon,
    lost(), [comes with the city. Rome has two],
    kept(),
    [is permanent. You can get one a round by taking a city, and one by buying a card],

    coins-of([+]), [is the tax value of the city],
  )

  Move your war banner up for every crown, and take the city's bonus tile if it has one. When you get a permanent crown for a city, keep one of the other player's spare footmen to remember it.

  #h[Losing a city]
  Move your war banner back. The crown and bonus tile go to the player who took the city, or to the reserve if it was a raid.

  If you end a round with no cities, you're out. If you have a permanent crown, you get one more round to take a city, but you can't tax until you do.

  #h[Winning]
  You win with nine crowns at the end of a round, or eleven with two players. After round 6, the most crowns wins. If that's tied, count territories and then coins, with the First Player Marker worth 10 coins.
]

#let bonuses = sheet(11, "crowns", [City bonuses])[
  A city's bonus starts on the turn after you take it.

  #let gain(city, what) = ([*#city*], what)
  #h[Free units in the city when you tax it]
  #table(
    columns: (92pt, 1fr),
    align: horizon,
    ..gain([London], units(("archer", 2))),
    ..gain([Paris], units(("cavalry", 1), ("footman", 1))),
    ..gain([Madrid], units(("footman", 4))),
  )

  #h[When you do something else]
  #table(
    columns: (92pt, 1fr, auto),
    align: horizon,
    [*Stockholm*], [Attack and win a battle], coins-of([4]),
    [*Constantinople*], [Buy a Siege Weapon], units(("footman", 4)),
    [*Berlin*], [Buy a castle for 9 coins], castle(size: 23pt),
    [], table.cell(colspan: 2)[Manoeuvre after an Expand or Split Expand],
  )

  #h[All the time]
  #table(
    columns: (92pt, 1fr),
    align: horizon,
    [*Kiev*],
    [New units can go in any territory connected to Kiev that isn't in dispute],

    [*Rome*], [#lost() #lost()],
  )

  #v(1fr)
  #note[*House rules we haven't tried yet:* free cities, permanent crowns, dealt cities, the starting armies, supporting archers, archers in a Siege Assault, 5 dice against 3, cards back after round 3, 9 or 11 crowns, and 6 rounds.]
]

#let back = box(width: page-w, height: page-h, {
  at(outer, 0.4in, box(width: body-w, height: page-h - 0.8in, {
    text(size: 25pt, strong[The round])
    v(2pt)
    grid(
      columns: (22pt, 1fr),
      column-gutter: 11pt,
      row-gutter: 19pt,
      ..step(
        1,
        [Turn over a card for the free cities],
        [It happens in step 5, so you can plan around it.],
      ),
      ..step(
        2,
        [Choose two order cards],
        [Stack them face down, with the one you'll play first on top.],
      ),
      ..step(
        3,
        [Play the top cards],
        [Start with the First Player Marker and go clockwise.],
      ),
      ..step(
        4,
        [Play the bottom cards],
        [Keep the same order, even if the marker moved.],
      ),
      ..step(5, [Follow the free cities' card], [See page 9.]),
      ..step(
        6,
        [Fight the battles],
        [Whoever has the marker chooses the order. See page 6.],
      ),
      ..step(
        7,
        [Count crowns],
        [Nine wins the game, or eleven with two players.],
      ),
    )
    v(1fr)
    // Where the hand resets and the game stops.
    grid(
      columns: (1fr,) * 6,
      column-gutter: 4pt,
      ..range(1, 7).map(r => box(
        width: 100%,
        height: 45pt,
        radius: 4pt,
        fill: if r in (3, 6) { wash },
        stroke: 0.8pt + ink,
        align(center + horizon, {
          text(size: 15pt, strong(str(r)))
          if r == 3 { linebreak() + text(size: 8.5pt)[cards back] }
          if r == 6 { linebreak() + text(size: 8.5pt)[last round] }
        }),
      ))
    )
  }))
})

#let sheets = (
  front,
  setup,
  aloud,
  orders,
  coins,
  battle,
  archers,
  moves,
  cities,
  winning,
  bonuses,
  back,
)

// folded: two pages to a side, ordered so 3 sheets nest into one booklet.
#let booklet(folded: false) = {
  set document(title: "Risk: Europe house rules")
  set page(
    width: if folded { 2 * page-w } else { page-w },
    height: page-h,
    margin: 0pt,
  )
  set text(font: "Libertinus Serif", size: 12.5pt)
  set enum(spacing: 0.7em)
  set list(spacing: 0.6em)
  set table(
    stroke: (x, y) => if y > 0 { (top: hairline) },
    inset: (x, y) => (left: if x == 0 { 0pt } else { 8pt }, right: 0pt, y: 5pt),
  )
  let put(i) = [#sheets.at(i)#label("p" + str(i + 1))]
  let count = sheets.len()
  if folded {
    range(calc.quo(count, 2))
      .map(side => {
        let (low, high) = (side, count - 1 - side)
        // Fronts have the later page on the left. Backs have it on the right.
        let (l, r) = if calc.even(side) { (high, low) } else { (low, high) }
        grid(
          columns: (page-w, page-w),
          put(l), put(r),
        )
      })
      .join(pagebreak())
  } else {
    range(count).map(put).join(pagebreak())
  }
}
