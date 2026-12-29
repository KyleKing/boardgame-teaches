// The house rules as 12 half-letter pages. The same pages come out in reading
// order, or two to a side for a folded booklet.
//
// One system for every page:
//   labels sit in a fixed left column, rules in the right, pictures run full width
//   units are always shields: black is you or the attacker, white is the other side
//   a crown is a crown, a tick is allowed, a cross is not
//   a block arrow moves units, a thin arrow shoots
//   tan land belongs to the black units, gold is crowns and coins, red is a hit
#import "../../../template/teach.typ": hairline, muted
#import "art.typ": (
  arrow, at, away, block-arrow, castle, crown, die, gold, hit-faces, hot, ink,
  mid, nope, tick, unit, wash,
)
#import "panels.typ": stripes

// ---------- the grid ----------

#let (page-w, page-h) = (5.5in, 8.5in)
// Home printers leave a quarter inch blank, so nothing sits closer than 0.38in.
#let (outer, inner) = (0.38in, 0.46in)
#let body-w = page-w - outer - inner
#let (top, foot) = (0.42in, 0.4in)
#let label-w = 82pt
#let gap = 10pt
#let small = 10pt
#let icon = 24pt

// Gaps come from insets, not gutters, so the hairlines run unbroken. The first
// row has no space above, so every page starts at the same height.
#let ruled = (x, y) => if y > 0 { (top: hairline) }
#let cell-inset(v) = (x, y) => (top: if y > 0 { v } else { 0pt }, bottom: v)

// Rows of a label and its rule, split by hairlines.
#let rows(..items) = grid(
  columns: (label-w + gap, 1fr),
  inset: cell-inset(7.5pt),
  stroke: ruled,
  ..items.pos().map(((label, body)) => (strong(label), body)).flatten(),
)
#let lead(body) = block(above: 0pt, below: 15pt, body)
#let part(body) = block(above: 19pt, below: 11pt, text(
  size: 13.5pt,
  strong(
    body,
  ),
))
#let see(n) = link(label("p" + str(n)))[page #n]

// The pages are fixed boxes, so stop the build when one overflows.
#let head-h = 38pt
#let sheet(n, title, body) = box(width: page-w, height: page-h, {
  let left-side = calc.even(n)
  let x = if left-side { outer } else { inner }
  let room = page-h - top - head-h - foot - 14pt
  at(x, top, box(width: body-w, {
    set text(top-edge: "cap-height", bottom-edge: "baseline")
    text(size: 22pt, strong(title))
  }))
  at(x, top + 23pt, line(length: body-w, stroke: 1.2pt + ink))
  at(x, top + head-h, box(width: body-w, height: room, context {
    let tall = measure(block(width: body-w, body)).height
    assert(
      tall <= room,
      message: repr(title) + " is too tall by " + repr(tall - room),
    )
    body
  }))
  place(
    if left-side { bottom + left } else { bottom + right },
    dx: if left-side { outer } else { -outer },
    dy: -foot + 6pt,
    link(<p1>, text(size: small, fill: muted, str(n))),
  )
})

// ---------- pieces ----------

// A run of units, or crowns and castles, on one baseline.
#let run(size: icon, side: "atk", ..groups) = {
  let one(kind) = if kind == "crown" {
    crown(size: size)
  } else if kind == "castle" {
    castle(side: side, size: size)
  } else {
    unit(kind, side: side, size: size)
  }
  let all = groups
    .pos()
    .map(((kind, n)) => range(n).map(_ => one(kind)))
    .flatten()
  grid(columns: all.len(), column-gutter: 2pt, align: horizon, ..all)
}
#let coin(v, r: 10.5pt) = box(width: 2 * r, height: 2 * r, {
  place(circle(radius: r, fill: rgb("#f7dd93"), stroke: 1.1pt + gold))
  place(center + horizon, text(
    size: 12pt,
    top-edge: "cap-height",
    bottom-edge: "baseline",
    strong(str(v)),
  ))
})

// A strip of territories. Labels sit at the top of each cell, and everything
// else is centred on one line. kind: "yours" | "other" | "dispute" | "sea"
#let strip-h = 54pt
#let line-y = 34pt
#let strip(below: 14pt, cells, ..marks) = block(above: 5pt, below: below, box(
  width: body-w,
  height: strip-h,
  {
    let x = 0pt
    for (w, kind, label, what) in cells {
      let w = w / 100 * body-w
      if kind == "sea" {
        place(dx: x, dy: strip-h - 9pt, line(length: w, stroke: (
          paint: ink,
          thickness: 2pt,
          dash: (4pt, 3pt),
        )))
      } else {
        at(x, 0pt, rect(
          width: w,
          height: strip-h,
          fill: (yours: wash, other: away, dispute: stripes).at(kind),
          stroke: 1.1pt + ink,
        ))
      }
      mid(x + w / 2, 10.5pt, box(
        fill: if kind == "dispute" { white },
        inset: (x: 3pt),
        text(
          size: small,
          top-edge: "ascender",
          bottom-edge: "descender",
          label,
        ),
      ))
      if what != none { mid(x + w / 2, line-y, what) }
      x += w
    }
    for m in marks.pos() { m }
  },
))
// Positions in a strip, in percent of its width.
#let px(p) = p / 100 * body-w
#let move(a, b, ok: none, mark: 0.8) = {
  block-arrow((px(a), line-y), (px(b), line-y), w: 6pt, head: 13pt)
  if ok != none {
    mid(px(a + (b - a) * mark), line-y - 14pt, if ok {
      tick(size: 13pt)
    } else {
      nope(size: 12pt)
    })
  }
}
#let shoot(a, b) = arrow((px(a), line-y), (px(b), line-y), w: 1.8pt, head: 8pt)
#let captions(..cells) = block(above: 0pt, below: 15pt, grid(
  columns: cells.pos().map(((w, _)) => w / 100 * body-w),
  align: center,
  ..cells.pos().map(((_, body)) => text(size: small, body)),
))

// Who rolls, how many dice, and which faces hit.
#let ranks(..items) = {
  let numbered = items.pos().first().at(0) != none
  grid(
    columns: if numbered { (22pt,) } + (40pt, 1fr, auto),
    align: horizon,
    inset: cell-inset(6pt),
    stroke: ruled,
    ..items
      .pos()
      .map(((n, kind, name, note, need)) => {
        if n != none { (text(size: 15pt, strong(n)),) }
        (
          unit(kind, size: 30pt),
          [*#name* \ #note],
          hit-faces(need, size: 18pt, gap: 2pt),
        )
      })
      .flatten(),
  )
}

// ---------- 1: the round ----------

#let front = box(width: page-w, height: page-h, {
  at(inner, top, box(width: body-w, height: page-h - top - foot, {
    set text(top-edge: "cap-height", bottom-edge: "baseline")
    grid(
      columns: (1fr, auto),
      align: (left + bottom, right + bottom),
      text(size: 33pt, strong[Risk: Europe]), crown(size: 40pt),
    )
    v(3pt)
    text(size: 13pt)[House rules for 2 or 3 players]
    v(4pt)
    line(length: 100%, stroke: 1.2pt + ink)
    v(6pt)
    set text(top-edge: "ascender", bottom-edge: "descender")
    set par(leading: 0.18em)
    text(
      size: 13.5pt,
    )[*Have 9 crowns at the end of a round to win,* or 11 with two players. After round 6, whoever has the most wins.]
    v(6pt)
    let step(n, name, body, page: none) = (
      text(size: 15pt, strong(str(n))),
      [*#name* \ #body],
      if page != none { text(size: small, fill: muted, see(page)) },
    )
    grid(
      columns: (22pt, 1fr, auto),
      align: (left, left, right),
      inset: (y: 7pt),
      stroke: (top: hairline),
      ..step(
        1,
        [Turn over a card for the free cities],
        [The guards play it in step 5, so you can plan around it],
      ),
      ..step(
        2,
        [Choose two order cards],
        [Stack them face down, with the one you'll play first on top],
      ),
      ..step(
        3,
        [Play the top cards],
        [Start with the First Player Marker and go clockwise],
        page: 4,
      ),
      ..step(
        4,
        [Play the bottom cards],
        [Keep the same order, even if the marker moved],
      ),
      ..step(
        5,
        [Play the free cities' card],
        [Add guards, or raid the leader],
        page: 11,
      ),
      ..step(
        6,
        [Fight the battles],
        [Whoever has the marker chooses the order],
        page: 6,
      ),
      ..step(
        7,
        [Count crowns],
        [If nobody has won, start again from step 1],
        page: 10,
      ),
    )
    v(1fr)
    // Where the hand resets and the game stops.
    grid(
      columns: (1fr,) * 6,
      stroke: 0.9pt + ink,
      ..range(1, 7).map(r => box(width: 100%, height: 42pt, align(
        center + horizon,
        {
          text(size: 15pt, strong(str(r)))
          linebreak()
          text(
            size: small,
            if r == 1 [round] else if r == 3 [cards back] else if r
              == 6 [last one] else { sym.space.nobreak },
          )
        },
      )))
    )
  }))
})

// ---------- 2 and 3: setup ----------

#let setup = sheet(2, [Setup])[
  #rows(
    (
      [Each player],
      [An army with its war banner, reminder card, and 8 order cards, plus 5 coins and a castle],
    ),
    (
      [Guards],
      [Shuffle the order cards of a spare army and put them face down],
    ),
    ([Teach], [Read page 3 aloud]),
    (
      [First player],
      [Hide coins in your fist and reveal them together. The highest bidder pays, takes the First Player Marker, and goes first. Roll off ties],
    ),
    (
      [First city],
      [In turn order, pick a city with a gold crown. The bonuses are on #see(9)],
    ),
    (
      [Second city],
      [Shuffle the bonus tiles of the other gold-crown cities and deal one each. With two players, deal two each],
    ),
    (
      [Collect],
      [The bonus tile and the tax value in coins for each of your cities. Move your war banner to your number of crowns],
    ),
  )
  #part[What goes in each city]
  #grid(
    columns: (label-w + gap, 1fr),
    align: horizon,
    inset: (y: 5.5pt),
    stroke: ruled,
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

#let aloud = sheet(3, [Read this aloud])[
  #rows(
    (
      [Winning],
      [We're rival monarchs, and you win by having nine crowns at the end of a round, or eleven if it's just two of us. If nobody has that many after round six, whoever has the most wins.],
    ),
    (
      [Crowns],
      [Most crowns come from cities. Some are empty and you can walk right in, and the rest you have to fight for. If you take a city from another player, you also get a crown that you keep even if you lose the city. You can buy crowns for ten coins too.],
    ),
    (
      [Cards],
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
      [Guards],
      [The cities nobody owns have guards, and they get a card too. We turn it over before we pick ours, so you'll see a raid coming.],
    ),
  )
]

// ---------- 4 and 5: orders and moving ----------

// One kind of order card, drawn as many times as you have it.
#let order-card(count, first, second, bonus) = {
  let (w, tall, off) = (58pt, 74pt, 5pt)
  box(width: w + off, height: tall + off, {
    for i in range(count).rev() {
      at(i * off, off - i * off, rect(
        width: w,
        height: tall,
        radius: 4pt,
        fill: white,
        stroke: 1.1pt + ink,
      ))
    }
    at(0pt, off, box(width: w, height: tall, {
      set text(size: 9.6pt)
      set par(leading: 0.35em)
      if bonus != none {
        place(std.top, box(
          width: 100%,
          height: 27pt,
          stroke: (bottom: 0.8pt + ink),
          align(center + horizon, strong(bonus)),
        ))
      }
      let y = if bonus != none { 27pt } else { 0pt }
      place(std.top, dy: y, box(width: 100%, height: tall - y, align(
        center + horizon,
        [#first \ #text(fill: muted)[or] \ #second],
      )))
    }))
  })
}

#let orders = sheet(4, [Order cards])[
  #lead[Do one of the two orders. If the card has a bonus at the top, you get that too, before or after the order.]
  #grid(
    columns: (auto, 1fr, auto, 1fr, auto, 1fr, auto, 1fr, auto),
    order-card(2, [Tax], [Spend], none),
    [],
    order-card(1, [Tax], [Spend], [King Me]),
    [],
    order-card(2, [Expand], [Manoeuvre], [Fortify]),
    [],
    order-card(1, [Expand], [Manoeuvre], [Siege \ Assault]),
    [],
    order-card(2, [Split Expand], [Manoeuvre], none),
  )
  #part[Bonuses]
  #rows(
    (
      [King Me],
      [Take the First Player Marker. Whoever has it at the end of the round chooses the order of battles and starts the next round],
    ),
    (
      [Fortify],
      [Add 3 footmen to one of your cities, or 4 to a territory with your castle. You can't add them to a city or castle you're attacking],
    ),
    (
      [Siege Assault],
      [Pick a territory of yours and an enemy one that shares a land border. Fire all your Siege Weapons there, or all your archers. The enemy removes a unit for each hit and doesn't fire back],
    ),
  )
  #ranks(
    (none, "siege", [Siege Weapon], [2 dice each], 3),
    (none, "archer", [Archer], [1 die each], 5),
  )
  #v(2pt)
  You can't fire from a disputed territory or into one. Units that fire can still fight this round.
]

#let two(a, b) = run((a, 1), (b, 1))
// Attackers and defenders in one territory.
#let two-sides(a, d, gap: 6pt) = grid(
  columns: 2,
  column-gutter: gap,
  run(("footman", a)), run(("footman", d), side: "def"),
)
#let moves = sheet(5, [Moving])[
  #rows(
    (
      [Expand],
      [Move into one neighboring territory that's empty or an enemy's, and leave at least 1 unit behind. Split Expand can do both],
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
      [Move up to 2 steps through your own land. You can join a dispute of yours, but you stop there. Leave 1 unit in a city or castle],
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
  Dashed sea lines count as borders. The rulebook only says so for Manoeuvre and Tax, so for Expand it's our interpretation.
]

// ---------- 6 and 7: battles ----------

// The loop back to rank 1.
#let arrow-back = box(width: 16pt, height: 14pt, {
  arrow(
    (14pt, 1pt),
    (14pt, 9pt),
    (1pt, 9pt),
    w: 1.8pt,
    head: 8pt,
    sharp: true,
  )
})

// Sorted dice in columns, so each pair sits one above the other.
#let general-attack = {
  let (a, d) = ((6, 4, 3, 2, 1), (5, 4, 1))
  let won = (true, false, true)
  let face(v, i, mine) = die(v, size: 21pt, state: if i > 2 {
    "miss"
  } else if won.at(i) == mine {
    "hit"
  } else {
    "plain"
  })
  let note(body) = text(size: small, body)
  grid(
    columns: (label-w - icon, icon) + (21pt,) * 5 + (1fr,),
    column-gutter: (0pt, gap) + (5pt,) * 4 + (10pt,),
    row-gutter: 5pt,
    align: (left + horizon, right + horizon)
      + (center + horizon,) * 5
      + (left + horizon,),
    [Attacker],
    unit("footman", size: icon),
    ..a.enumerate().map(((i, v)) => face(v, i, true)),
    note[2 hits],

    [Defender],
    unit("footman", side: "def", size: icon),
    ..d.enumerate().map(((i, v)) => face(v, i, false)),
    [], [],
    note[1 hit, on the tie],
  )
}

#let battle = sheet(6, [Battles])[
  #lead[Both sides roll a rank at the same time. Then each side chooses which units to lose, one for every hit. Red dice are hits.]
  #ranks(
    ([1], "siege", [Siege Weapons], [2 dice each], 3),
    ([2], "archer", [Archers], [1 die each, plus #link(<p7>)[supporters]], 5),
    ([3], "cavalry", [Cavalry], [1 die each], 3),
  )
  #block(above: 7pt, below: 8pt, line(length: 100%, stroke: hairline))
  #grid(
    columns: (22pt, 1fr),
    text(size: 15pt, strong[4]),
    [*General Attack.* Every unit left rolls 1 die, up to 5 dice for the attacker and 3 for the defender. Pair them off from the highest down. The higher die hits, and the defender wins ties.],
  )
  #v(1pt)
  #general-attack
  #v(1pt)
  #block(above: 7pt, below: 8pt, line(length: 100%, stroke: hairline))
  #grid(
    columns: (22pt, 1fr),
    align: horizon,
    arrow-back,

    [*If both sides still have units, start again at rank 1*],
  )
  #v(9pt)
  #rows(
    ([Winner], [Gets the territory, with its city and castle]),
    (
      [Nobody left],
      [The territory is empty, and any crown goes back to the supply],
    ),
    (
      [Castle],
      [The defender can reroll all their dice in one rank, once each time through the ranks],
    ),
    (
      [Out of dice],
      [Roll in batches, and remove units once both sides finish the rank],
    ),
  )
]

#let archers = sheet(7, [Supporting archers])[
  #lead[Archers can roll in a battle from a territory of yours next to it, or across a dashed sea line.]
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

// ---------- 8 and 9: money ----------

#let bracket(w, body) = box(width: w / 100 * body-w, height: 23pt, {
  let (l, r) = (4pt, w / 100 * body-w - 4pt)
  place(curve(
    stroke: 1.1pt + ink,
    curve.move((l, 0pt)),
    curve.line((l, 5pt)),
    curve.line((r, 5pt)),
    curve.line((r, 0pt)),
  ))
  mid(w / 200 * body-w, 15pt, strong(body))
})

#let coins = sheet(8, [Tax and Spend])[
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
    box(width: 0.2 * body-w, height: 23pt, mid(0.1 * body-w, 15pt)[or]),
    bracket(40, [4 coins]),
  ))
  Land borders and dashed sea lines connect. A disputed territory pays nothing and breaks the connection, so here you'd choose a side.
  #v(9pt)
  #rows(([Spend], [Buy as much as you can afford]))
  #v(3pt)
  #let price(what, n, name) = (what, coin(n), text(size: small, name))
  #let goods = (
    price(unit("footman", size: 30pt), 1, [Footman]),
    price(unit("archer", size: 30pt), 2, [Archer]),
    price(unit("cavalry", size: 30pt), 3, [Cavalry]),
    price(unit("siege", size: 30pt), 10, [Siege]),
    price(castle(size: 28pt), 12, [Castle]),
    price(crown(size: 30pt), 10, [Crown card]),
  )
  #grid(
    columns: (1fr,) * 6,
    row-gutter: 5pt,
    align: center + horizon,
    ..range(3).map(i => goods.map(g => g.at(i))).flatten(),
  )
  #v(10pt)
  #rows(
    ([Units], [Go in your cities, or in territories with your castle]),
    ([Castles], [Go in any territory of yours without one]),
    ([Crown cards], [One a round, and nobody can take it from you]),
    ([Disputes], [Nothing you buy can go into a disputed territory]),
  )
]

#let bonuses = sheet(9, [City bonuses])[
  #lead[A bonus starts on the turn after you take the city.]
  #let row(city, when, get) = (strong(city), when, get)
  #grid(
    columns: (label-w + gap, 1fr, 4 * icon + 6pt),
    align: left + horizon,
    inset: cell-inset(8pt),
    stroke: ruled,
    text(size: small, fill: muted)[City],
    text(size: small, fill: muted)[When you],
    text(size: small, fill: muted)[You get],
    ..row([London], [Tax London], run(("archer", 2))),
    ..row([Paris], [Tax Paris], run(("cavalry", 1), ("footman", 1))),
    ..row([Madrid], [Tax Madrid], run(("footman", 4))),
    ..row(
      [Constantinople],
      [Buy a Siege Weapon],
      run(("footman", 4)),
    ),
    ..row([Stockholm], [Attack and win the battle], pad(left: 1.5pt, coin(4))),
    ..row([Berlin], [Buy a castle], [it for 9 coins]),
    ..row([], [Expand or Split Expand], [a Manoeuvre after]),
    ..row([Rome], [Own it], run(("crown", 2))),
    strong[Kiev],
    grid.cell(
      colspan: 2,
    )[Your new units can go in any territory connected to Kiev that isn't disputed],
  )
  #v(4pt)
  The units from London, Paris, and Madrid go in that city.
]

// ---------- 10 and 11: crowns and free cities ----------

#let winning = sheet(10, [Crowns])[
  #grid(
    columns: (1fr, 62pt, 62pt, 58pt),
    align: (
      left + horizon,
      center + horizon,
      center + horizon,
      right + horizon,
    ),
    inset: cell-inset(6.5pt),
    stroke: ruled,
    [],
    text(size: small, fill: muted)[City's crown],
    text(size: small, fill: muted)[Permanent],
    text(size: small, fill: muted)[Coins],

    [Move into an empty city], crown(size: icon), [], [tax value],
    [Beat a free city's guards], crown(size: icon), [], [tax value],
    [Take a city from a player], crown(size: icon), crown(size: icon), [none],
    [Buy a crown card], [], crown(size: icon), [pay 10],
  )
  #v(6pt)
  #rows(
    (
      [City's crown],
      [Goes to the player who takes the city, or to the supply if guards do. Rome has 2],
    ),
    (
      [Permanent],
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
      [Winning],
      [9 crowns at the end of a round, or 11 with two players. After round 6, the most crowns],
    ),
    (
      [Ties],
      [Most territories, then most coins. The First Player Marker counts as 10 coins],
    ),
  )
]

#let cities = sheet(11, [Free cities])[
  #lead[Nobody owns a free city. Its guards follow the card you turned over at the start of the round.]
  #rows(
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

// ---------- 12: what changed ----------

#let back = sheet(12, [What we changed])[
  #lead[For anyone who has played the official game. Everything else is the same, and nobody has tried these together yet.]
  #let row(what, was, now) = (strong(what), was, now)
  #grid(
    columns: (label-w + gap, 1fr, 1fr),
    column-gutter: 0pt,
    inset: (x, y) => (
      top: if y > 0 { 7.5pt } else { 0pt },
      bottom: 7.5pt,
      right: if x == 1 { 8pt } else { 0pt },
    ),
    stroke: ruled,
    [],
    text(size: small, fill: muted)[Official, 3 players],
    text(size: small, fill: muted)[Ours],
    ..row([Spare army], [Mercenaries, by bid], [Guards in the free cities]),
    ..row([Second city], [You pick it], [You're dealt it]),
    ..row(
      [Starting units],
      [5 footmen a city],
      [4 footmen, 1 archer, and 1 cavalry a city, plus a Siege Weapon],
    ),
    ..row(
      [Take a city],
      [Its crown],
      [Its crown, plus a permanent one],
    ),
    ..row(
      [To win],
      [8 crowns],
      [9, or 11 with two players, or the most after round 6],
    ),
    ..row([Cards back], [After round 4], [After round 3]),
    ..row([General Attack], [3 dice against 2], [5 dice against 3]),
    ..row(
      [Siege Assault],
      [Siege Weapons],
      [Siege Weapons or archers],
    ),
    ..row(
      [Archers],
      [Roll in their own battle],
      [Can support a battle too],
    ),
  )
  #part[Crowded territories]
  If an army doesn't fit, leave 1 unit on the map and put the rest next to the board, with a cord between them.
  #v(1fr)
  #text(
    size: 8pt,
    fill: muted,
  )[Icons: game-icons.net, CC BY 3.0, by Lorc, Cathelineau, Skoll, and HeavenlyDog, changed]
  #v(8pt)
]

#let sheets = (
  front,
  setup,
  aloud,
  orders,
  moves,
  battle,
  archers,
  coins,
  bonuses,
  winning,
  cities,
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
  set text(font: "Libertinus Serif", size: 11.5pt, number-type: "lining")
  set par(justify: false, leading: 0.5em, spacing: 0.75em)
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
