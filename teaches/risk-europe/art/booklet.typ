// The free cities rules as 12 half-letter pages, one topic to a spread. The same
// pages come out in reading order, or two to a side for a folded booklet.
#import "../../../template/teach.typ": hairline, muted
#import "art.typ": (
  at, badge, castle, crown, figure-of, gold, hit-faces, hot, ink, mid, paper,
  wash,
)
#import "panels.typ": (
  archers-map, battle-loop, blanks, moves-map, raid-map, start-cities, tax-map,
)

#let (page-w, page-h) = (5.5in, 8.5in)
// Home printers leave a quarter inch blank, so nothing sits closer than 0.3in.
#let (outer, inner) = (0.38in, 0.46in)
#let body-w = page-w - outer - inner

#let topics = (
  start: ([Start], rgb("#5b4a3a"), 2),
  orders: ([Orders], gold, 4),
  battle: ([Battle], hot, 6),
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

#let front = box(width: page-w, height: page-h, {
  at(inner, 0.4in, box(width: body-w, height: page-h - 0.8in, {
    align(center, {
      v(14pt)
      text(size: 34pt, strong[Risk: Europe])
      v(-20pt)
      text(size: 17pt, fill: gold, strong[with free cities])
      v(2pt)
      crown(size: 118pt)
      v(-8pt)
      text(size: 20pt, strong[First to 9 crowns wins])
      v(-10pt)
      text(size: 12pt)[11 with two players. After round 6, most crowns wins.]
    })
    v(8pt)
    line(length: 100%, stroke: hairline)
    v(2pt)
    text(size: 14pt, strong[Four ways to get a crown])
    v(-3pt)
    table(
      columns: (auto, 1fr),
      [*Claim*], [Move into an empty city],
      [*Beat guards*], [Win a battle for a free city],
      [*Conquer*],
      [Take a player's city. You also keep an extra crown for good, up to one a round],

      [*Buy*], [A crown card for 10 coins, up to one a round],
    )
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

#let setup = sheet(2, "start", [Set up])[
  #h[Lay out the box]
  + Set out the reserve (crowns, crown cards, castles, coins, and dice)
  + Give each player an army, its war banner, reminder card, and 8 order cards, plus 5 coins and 1 castle
  + Shuffle the 8 order cards of a spare army face down. That army guards the free cities

  Now read the next page aloud, before anyone picks a city.

  #h[Everyone gets two cities]
  + Hide coins in your fist and reveal together. The highest bid pays, takes the First Player Marker, and goes first. Everyone else keeps their coins. Ties roll off
  + In turn order, pick one gold-crown city each
  + Shuffle the bonus tiles of the other gold-crown cities and deal everyone 1. They get that city too

  #shrink(start-cities(mixed: true))

  #enum(
    start: 4,
    [Take the bonus tile and the tax value in coins for each of your cities],
    [Set your war banner to your crowns. Rome counts as 2],
    [Put 3 footmen and 1 cavalry of the spare army in each gold-crown city nobody got. Black-crown cities start empty],
  )

  #note[*Two players:* get three cities each, so deal 2 tiles. Take 2 castles for your first two cities. The fourth army stays in the box.]
]

#let aloud = sheet(3, "start", [Read this aloud])[
  #set text(size: 13pt)
  #set par(spacing: 0.95em)
  *We're rival monarchs, and whoever has nine crowns at the end of a round wins.* With two of us it's eleven. If nobody's got there by the end of round six, we stop and most crowns wins.

  Most crowns come from cities. You can claim an empty one or fight somebody for theirs. If you take a city from one of us in battle, you also keep an extra crown for good. You can also buy a crown card for ten coins, and nobody can ever take that away from you.

  We all have the same eight order cards. Each round you pick two in secret and stack them face down. We go around playing the top cards, then go around again for the bottom ones. After that, those two are gone until we take our cards back after round three.

  Every card has two orders on it, and you do one of them. Some are tax or spend, and the rest are expand or manoeuvre. Expand is how you attack or claim new land. Manoeuvre moves your army around land you already have.

  You can't swap your cards once they're down, so if you want to tax and then spend that money, tax has to be on top.

  When you attack someone, you just move in and wait. We fight all the battles at the end of the round.

  That extra army guards the cities nobody owns. We turn over its card before we pick ours, so you'll see a raid on the leader coming.

  #note[Next, pick cities. Page 11 shows what each one gives you. Play round 1 for real, and don't explain battles until you have one.]
]

#let orders = sheet(4, "orders", [Your eight cards])[
  Pick two a round. Do one order on each, plus the bonus if it has one, before or after the order.

  #table(
    columns: (20pt, 1fr, auto),
    table.header([], [*Do one*], [*And the bonus*]),
    [*2*], [Tax or Spend], [],
    [*1*], [Tax or Spend], [King Me],
    [*2*], [Expand or Manoeuvre], [Fortify],
    [*1*], [Expand or Manoeuvre], [Siege Assault],
    [*2*], [Split Expand or Manoeuvre], [],
  )

  #h[King Me]
  Take the First Player Marker. If nobody takes it from you, you pick the order of battles and start the next round.

  #h[Fortify]
  Add 3 footmen to one of your cities, or 4 to one of your castle territories. In a dispute, only the defender can.

  #h[Siege Assault]
  Fire from one of your territories at one enemy neighbor, with all the Siege Weapons there *or* all the archers.

  #let row(kind, name, n, need) = (
    figure-of(kind, size: 28pt),
    name,
    blanks(n, size: 20pt),
    hit-faces(need, size: 20pt, gap: 1.5pt),
  )
  #grid(
    columns: (30pt, 1fr, auto, auto),
    column-gutter: 10pt,
    row-gutter: 5pt,
    align: horizon,
    ..row("siege", [*Siege* \ 2 dice each], 2, 3),
    ..row("archer", [*Archers* \ 1 die each], 1, 5),
  )

  - Each hit removes a unit. That player doesn't roll, but picks what to lose
  - You can't fire across the sea, from a dispute, or into one
  - Whoever fired can still fight this round
]

#let coins = sheet(5, "orders", [Tax and spend])[
  #h[Tax]
  Pick one of your cities. Collect its tax value, the tax value of every city connected to it, and 1 coin for each other connected territory. Touching land and dashed sea lines connect.

  #shrink(tax-map())

  A disputed territory pays nothing and breaks the connection, so here you'd choose which side to tax.

  #h[Spend]
  #let price(icon, n, what) = align(center)[
    #box(icon) \
    #text(size: 19pt, strong(str(n))) \
    #text(size: 10.5pt, what)
  ]
  #grid(
    columns: (1fr, 1fr, 1fr, 1fr, 1fr, 1fr),
    price(figure-of("footman", size: 30pt), 1, [Footman]),
    price(figure-of("archer", size: 30pt), 2, [Archer]),
    price(figure-of("cavalry", size: 30pt), 3, [Cavalry]),
    price(figure-of("siege", size: 30pt), 10, [Siege]),
    price(crown(size: 30pt), 10, [Crown card]),
    price(castle(size: 30pt), 12, [Castle]),
  )

  - Buy as much as you can afford, but only one crown card a round
  - New units go in your cities and castle territories
  - A castle can go in any territory you control, one per territory
  - Nothing you buy can go into a dispute

  #note[*Army doesn't fit?* Leave 1 unit there, stand the rest beside the board, and run a cord between them.]
]

#let battle = sheet(6, "battle", [Fight a battle])[
  #v(4pt)
  #shrink(battle-loop(free: true))

  #note[*Short on dice?* Roll a rank in batches, but remove losses only after both sides finish that rank.]
]

#let archers = sheet(7, "battle", [Archers next door])[
  Your archers can roll in a battle from a territory of yours that touches it. A dashed sea line counts as touching.

  #v(4pt)
  #shrink(archers-map())

  #h[Who can roll]
  - 1 archer next door for each of your units in the battle. Count again each time you reach rank 2
  - They roll 1 die each and hit on 5 or more, like any archer
  - Each archer helps in one battle a round, and can't help if their own territory has a battle in it
  - At least 1 unit in their territory stays out of it

  #h[Who takes the hits]
  - When you take a hit in any rank, you can lose an archer who's helping in place of a unit in the battle
  - Archers next door don't count in the General Attack

  #h[When it ends]
  - The battle ends once a side has no units in the battle itself, even if it has archers next door
  - Archers next door don't move in if you win
]

#let moves = sheet(8, "map", [Move your army])[
  #v(4pt)
  #shrink(moves-map())
]

#let cities = sheet(9, "map", [Free cities])[
  A free city is one that no player owns. The spare army guards it but never taxes, buys, or scores. Its card does this:

  #table(
    columns: (92pt, 1fr),
    [*Tax or Spend*], [Every free city gets 2 footmen, up to 4 units in all],
    [*Fortify*], [Every free city under 4 units gets 1 cavalry],
    [*Split Expand* or *Siege Assault*],
    [Raid whoever has the most crowns. If they can't, do the first line],
  )

  Empty cities fill up too. Skip any city with a battle in it.

  #h[How a raid works]
  + Find the player with the most crowns. If it's tied, most coins
  + Look for guards next to that player's land. All but 1 of them move, and only if the movers outnumber the units there
  + They can't raid a castle or a territory that already has a battle
  + Only one army raids. If several could go, send the biggest army. Then prefer a city, then the weakest target
  + Fight it with the other battles. A player who isn't in it rolls for the guards, who lose footmen first

  #v(3pt)
  #shrink(raid-map())
]

#let winning = sheet(10, "crowns", [Win and lose cities])[
  #h[Take a free city]
  - If it's empty, move in and claim it. If it's guarded, fight for it at the end of the round
  - Either way, you get a crown, its tax value in coins, and any bonus tile

  #h[Take a player's city]
  - Win it in battle, and you get its crown and any bonus tile, but no coins
  - You also gain a permanent crown, up to one a round. Move your war banner 1 extra space, and keep one of their spare footmen to mark it. Nobody can take it back

  #h[Lose a city]
  - Your war banner moves back, by 2 for Rome
  - If raiders take it, its crown and tile go to the reserve
  - If you have no cities at the end of a round, you're out, unless you own a crown card or a permanent crown. Then you get one more round to take a city back, but you can't tax until you do

  #h[End the game]
  - Nine or more crowns at the end of a round wins, or eleven with two players
  - If nobody has won after round 6, most crowns wins
  - If it's tied, most territories wins, then most coins. The First Player Marker counts as 10 coins
]

#let bonuses = sheet(11, "crowns", [City bonuses])[
  A tile you win during the game works from your next turn.

  #table(
    columns: (86pt, 1fr),
    [*London*], [2 free archers in London each time you collect its tax],
    [*Paris*],
    [1 free cavalry and 1 free footman in Paris each time you collect its tax],

    [*Madrid*], [4 free footmen in Madrid each time you collect its tax],
    [*Stockholm*],
    [4 coins each time you attack and win the battle. A Siege Assault doesn't count],

    [*Berlin*],
    [Castles cost you 9. After an Expand or Split Expand, you can Manoeuvre once the rest of your card is done],

    [*Constantinople*], [4 free footmen with each Siege Weapon you buy],
    [*Kiev*],
    [New units can go in any territory of yours connected to Kiev, unless it's in dispute],

    [*Rome*], [Counts as 2 crowns],
  )

  #h[What we changed]
  Free cities, permanent crowns, dealt cities, mixed starting armies, archers next door, archers in a Siege Assault, 5 dice against 3, cards back after round 3, 9 or 11 crowns, and stopping after round 6 are house rules nobody has tried yet. The rest is official.

  #v(1fr)
  #text(
    size: 8pt,
    fill: muted,
  )[Icons: game-icons.net, CC BY 3.0, by Lorc, Cathelineau, Skoll, and HeavenlyDog, changed]
]

#let back = box(width: page-w, height: page-h, {
  at(outer, 0.4in, box(width: body-w, height: page-h - 0.8in, {
    text(size: 25pt, strong[One round])
    v(2pt)
    grid(
      columns: (22pt, 1fr),
      column-gutter: 11pt,
      row-gutter: 17pt,
      ..step(
        1,
        [Turn over the free cities' card],
        [Everyone sees it before picking. You do it in step 5.],
      ),
      ..step(
        2,
        [Pick two cards],
        [Stack them face down, with the one you want to play first on top.],
      ),
      ..step(
        3,
        [Play the top cards],
        [Whoever has the First Player Marker starts, then go clockwise. Do one of the two orders, plus any bonus.],
      ),
      ..step(
        4,
        [Play the bottom cards],
        [Go around in the same order, even if the marker has moved.],
      ),
      ..step(5, [Do the free cities' card], [Page 9 says what it does.]),
      ..step(
        6,
        [Fight the battles],
        [Whoever has the marker now picks the order. Page 6 shows how. Move your war banners if a city changes hands.],
      ),
      ..step(
        7,
        [Count crowns],
        [Nine or more wins, or eleven with two players.],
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
  set document(title: "Risk: Europe with free cities")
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
