// Graphic references for the iPad pages. Content only: the caller owns the
// page, the title, and the footer. battle-loop and moves-map fill a page at
// 5.2in x 474pt. The rest sit in the text at full width.
#import "art.typ": *

#let W = 374.4pt
#let H = 474pt
#let t(size: 11.5pt, body) = text(size: size, body)
#let b(size: 14pt, body) = text(size: size, weight: "bold", body)
#let panel(tall: H, body) = block(width: W, height: tall, breakable: false, {
  set par(justify: false, leading: 0.5em, spacing: 0.6em)
  set text(size: 11.5pt)
  body
})
#let wide(x, y, w, body) = at(x, y, box(width: w, t(body)))
#let dice(size: 16pt, gap: 3pt, ..ds) = stack(dir: ltr, spacing: gap, ..ds
  .pos()
  .map(((v, s)) => die(v, state: s, size: size)))
#let blanks(n, size: 16pt) = dice(size: size, ..range(n).map(_ => (0, "plain")))
#let pill(x, y, w, body, tall: 26pt) = {
  at(x, y, rect(width: w, height: tall, radius: tall / 2, fill: ink))
  mid(x + w / 2, y + tall / 2, text(
    fill: paper,
    weight: "bold",
    size: 13pt,
    body,
  ))
}

// ---------- map pieces ----------

#let stripes = tiling(size: (7pt, 7pt), {
  place(rect(width: 7pt, height: 7pt, fill: paper))
  place(line(start: (0pt, 7pt), end: (7pt, 0pt), stroke: 1pt + luma(72%)))
})
#let land(kind, ..pts) = place(top + left, polygon(
  fill: (yours: wash, other: away, dispute: stripes).at(kind),
  stroke: (paint: ink, thickness: 1.3pt, join: "round"),
  ..pts.pos().map(((x, y)) => (x * 1pt, y * 1pt)),
))
#let tag(x, y, body) = mid(x, y, box(
  fill: paper,
  inset: (x: 3pt, y: 2.5pt),
  radius: 2pt,
  align(center, t(body)),
))
#let men(k, cols, side: "atk", size: 22pt, gap: 1pt) = army(
  ("footman", k),
  side: side,
  size: size,
  per-row: cols,
  gap: gap,
)

#let wave(x, y) = place(curve(
  stroke: 1.1pt + faint,
  curve.move((x, y)),
  curve.quad((x + 4pt, y - 5pt), (x + 8pt, y)),
  curve.quad((x + 12pt, y + 5pt), (x + 16pt, y)),
))
#let coin(x, y, v) = {
  mid(x, y, circle(radius: 11pt, fill: rgb("#f7dd93"), stroke: 1.1pt + gold))
  mid(x, y, b(size: 14pt, text(number-type: "lining", str(v))))
}

// ---------- setup ----------

// The two cities each player starts with. Only the first has the castle.
#let start-cities(mixed: false) = panel(tall: 108pt, {
  let one(x, name, fort) = {
    at(x, 0pt, b(size: 11.5pt, name))
    at(x, 15pt, box(width: 180pt, height: 64pt, {
      land(
        "yours",
        (1, 6),
        (56, 1),
        (112, 5),
        (108, 32),
        (113, 62),
        (54, 63),
        (4, 60),
      )
      land(
        "yours",
        (112, 5),
        (146, 1),
        (178, 6),
        (174, 34),
        (178, 60),
        (142, 63),
        (113, 62),
        (108, 32),
      )
      at(9pt, 7pt, crown(size: 23pt))
      if fort { at(10pt, 33pt, castle(size: 22pt)) }
      if mixed {
        let extra = if fort { (("siege", 1),) } else { () }
        at(37pt, 10pt, army(
          ("footman", 2),
          ("archer", 1),
          ("cavalry", 1),
          ..extra,
          size: 22pt,
          per-row: 3,
        ))
      } else {
        at(42pt, 8pt, men(3, 2, size: 23pt))
      }
      at(120pt, 20pt, men(2, 2, size: 23pt))
    }))
  }
  one(0pt, [First city, with your castle], true)
  one(194pt, if mixed [Dealt city] else [Second city, no castle], false)
  wide(
    0pt,
    85pt,
    W,
  )[#if mixed [Each city gets 1 crown, 4 footmen, 1 archer, and 1 cavalry. Your first also gets a Siege Weapon. Split them between the city and one neighbor that has no city.] else [Each city gets 1 crown. Split 5 footmen however you like between the city and one neighbor that has no city.]]
})

// ---------- tax ----------

#let tax-map() = panel(tall: 100pt, {
  let cut = (1, 82, 146, 228, 292, 373)
  let kinds = ("yours", "yours", "dispute", "yours", "yours")
  let mids = range(5).map(i => (cut.at(i) + cut.at(i + 1)) / 2 * 1pt)
  for i in range(5) {
    let (l, r) = (cut.at(i), cut.at(i + 1))
    land(
      kinds.at(i),
      (l, 5),
      ((l + r) / 2, 1),
      (r, 5),
      (r + if i < 4 { 4 } else { 0 }, 32),
      (r, 65),
      ((l + r) / 2, 69),
      (l, 65),
      (l + if i > 0 { 4 } else { 0 }, 32),
    )
  }
  for (i, name) in ([city], [land], [disputed], [land], [city]).enumerate() {
    tag(mids.at(i), 55pt, name)
  }
  for (i, v) in ((0, 4), (1, 1), (2, 0), (3, 1), (4, 3)) {
    let side = if i in (0, 4) { 14pt } else if i == 2 { 16pt } else { 0pt }
    coin(mids.at(i) + side, 26pt, v)
  }
  mid(mids.at(0) - 15pt, 25pt, crown(size: 25pt))
  mid(mids.at(4) - 15pt, 25pt, crown(size: 25pt))
  mid(mids.at(2) - 14pt, 26pt, swords(size: 25pt))
  for (l, r, v) in ((3pt, 143pt, 4 + 1), (231pt, 371pt, 1 + 3)) {
    place(curve(
      stroke: 1.3pt + ink,
      curve.move((l, 74pt)),
      curve.line((l, 80pt)),
      curve.line((r, 80pt)),
      curve.line((r, 74pt)),
    ))
    mid((l + r) / 2, 91pt, b[#v coins])
  }
  mid(187pt, 91pt, t[or])
})

// ---------- siege assault ----------

#let siege-row() = panel(tall: 37pt, {
  at(0pt, 0pt, siege(size: 36pt))
  at(47pt, 0pt, blanks(2, size: 22pt))
  mid(70.5pt, 32pt, t[2 dice each])
  at(116pt, 0pt, hit-faces(3, size: 22pt, gap: 2pt))
  mid(187pt, 32pt, text(fill: hot, weight: "bold", size: 14pt)[3 or more])
})

// ---------- battle loop ----------

// free: the house rules, with archers next door and a 5 against 3 General Attack.
#let battle-loop(free: false) = panel({
  let x0 = 34pt
  let bw = W - x0 - 1pt
  let (roll, hit) = (x0 + 152pt, x0 + 208pt)
  let dim(body) = text(size: 11.5pt, fill: luma(40%), body)
  let station(y, n, kind, name, count, threshold) = {
    at(x0, y, rect(width: bw, height: 45pt, radius: 5pt, stroke: 0.9pt + ink))
    mid(x0, y + 22.5pt, badge(n, size: 28pt))
    at(x0 + 19pt, y + 2.5pt, figure-of(kind, size: 40pt))
    at(x0 + 67pt, y + 17pt, b(size: 15pt, name))
    mid(roll + 18pt, y + 14.5pt, blanks(count, size: if count > 2 {
      14pt
    } else {
      20pt
    }))
    mid(roll + 18pt, y + 34.5pt, if count == 1 {
      t[1 die each]
    } else {
      t[#count dice each]
    })
    at(hit, y + 4.5pt, hit-faces(threshold, size: 20pt, gap: 1.5pt))
    at(hit, y + 28pt, box(width: 127pt, align(center, text(
      fill: hot,
      weight: "bold",
      size: 14pt,
    )[#threshold or more])))
  }
  let down(y) = {
    arrow((x0 + 39pt, y), (x0 + 39pt, y + 15pt), w: 2.2pt, head: 8pt)
    at(x0 + 52pt, y + 1.5pt, nope(size: 11pt))
    at(x0 + 67pt, y + 3pt, t[Remove the losses])
  }

  // sides
  at(x0, 0pt, footman(size: 32pt))
  at(x0 + 37pt, 3pt, t[*Attacker* \ moved in])
  at(W - 33pt, 0pt, footman(side: "def", size: 32pt))
  at(W - 138pt, 3pt, box(width: 100pt, align(right, t[*Defender* \ was there])))
  mid(x0 + bw / 2, 16pt, align(
    center,
    t[Both sides roll at once. \ Each side picks its own losses.],
  ))

  // shortcut
  at(x0, 38pt, rect(width: bw, height: 20pt, radius: 4pt, stroke: (
    paint: ink,
    thickness: 0.9pt,
    dash: "dashed",
  )))
  mid(x0 + bw / 2 - 11pt, 48pt, box(
    if free [#t[If nobody can roll in ranks 1 to 3, go to]] else [#t[If both sides only have footmen, go straight to]],
  ))
  mid(x0 + bw / 2 + 111pt, 48pt, badge(4, size: 16pt))

  at(x0 + 67pt, 63.8pt, dim[Rank])
  mid(roll + 18pt, 68pt, dim[Roll])
  mid(hit + 64pt, 68pt, dim[Each hit removes one unit])

  station(77pt, 1, "siege", [Siege], 2, 3)
  down(122pt)
  station(138pt, 2, "archer", [Archers], 1, 5)
  down(183pt)
  if free {
    at(hit - 24pt, 186pt, link(<p7>, t[*Archers next door* can roll too]))
  }
  station(199pt, 3, "cavalry", [Cavalry], 1, 3)
  down(244pt)

  // rank 4
  let y = 260pt
  at(x0, y, rect(width: bw, height: 135pt, radius: 5pt, stroke: 1.8pt + ink))
  mid(x0, y + 24pt, badge(4, size: 28pt))
  at(x0 + 20pt, y + 7pt, b(size: 15pt)[General Attack])
  at(x0 + 132pt, y + 9.5pt, t[Count every unit you have left])
  let caps(x, side, ..rows) = {
    at(x, y + 27pt, footman(side: side, size: 32pt))
    for (i, (label, n)) in rows.pos().enumerate() {
      at(x + 39pt, y + 27pt + i * 14.5pt, t(label))
      at(x + 84pt, y + 24.5pt + i * 14.5pt, blanks(n, size: 14.4pt))
    }
  }
  if free {
    for (x, side, n) in ((19pt, "atk", 5), (189pt, "def", 3)) {
      at(x0 + x, y + 29pt, footman(side: side, size: 32pt))
      at(x0 + x + 39pt, y + 30pt, t[1 die a unit, up to #n])
      at(x0 + x + 39pt, y + 45pt, blanks(n, size: 14.4pt))
    }
  } else {
    caps(x0 + 19pt, "atk", ([3+ units], 3), ([2 units], 2), ([1 unit], 1))
    caps(x0 + 189pt, "def", ([2+ units], 2), ([1 unit], 1))
  }
  let pair(dy, label, a, d, result) = {
    at(x0 + 19pt, y + dy + 5pt, t(label))
    at(x0 + 77pt, y + dy, footman(size: 22pt))
    at(x0 + 101pt, y + dy, die(a.at(0), state: a.at(1), size: 22pt))
    at(x0 + 128pt, y + dy, die(d.at(0), state: d.at(1), size: 22pt))
    at(x0 + 152pt, y + dy, footman(side: "def", size: 22pt))
    at(x0 + 186pt, y + dy + 5pt, result)
  }
  pair(72pt, [Highest], (6, "hit"), (5, "miss"), t[*6 beats 5, attacker hits*])
  pair(96pt, [Next], (4, "miss"), (4, "hit"), t[*4 ties 4, defender hits*])

  at(
    x0 + 19pt,
    y + 121pt,
    t[Settle each pair this way. Ignore any die without a partner.],
  )

  // loop
  down(395pt)
  pill(x0, 411pt, 164pt)[Both armies still there?]
  arrow(
    (x0, 424pt),
    (8pt, 424pt),
    (8pt, 99.5pt),
    (18pt, 99.5pt),
    w: 3.4pt,
    head: 10pt,
    sharp: true,
  )
  at(12pt, 407pt, b(size: 12pt)[Yes])
  mid(8pt, 260pt, rotate(-90deg, reflow: true, box(
    fill: paper,
    inset: (x: 5pt),
    b(size: 13pt)[Again from rank 1],
  )))
  arrow((x0 + 164pt, 424pt), (x0 + 195pt, 424pt), w: 3.4pt, head: 10pt)
  at(x0 + 169pt, 407pt, b(size: 12pt)[No])
  at(x0 + 200pt, 411pt, crown(size: 26pt))
  at(x0 + 232pt, 411pt, t[The winner gets the \ land, city, and castle])

  at(0pt, 445pt, castle(side: "def", size: 25pt))
  wide(
    32pt,
    444pt,
    184pt,
  )[With a castle, the defender can reroll all of their dice in one rank, once each time through ranks 1 to 4.]
  mid(231pt, 457pt, figure-of("crown", size: 22pt, tone: faint))
  mid(231pt, 457pt, nope(size: 24pt))
  wide(
    247pt,
    444pt,
    127pt,
  )[If both armies die, the land is empty. The crown goes to the reserve.]
})

// ---------- moves ----------

// Archers beside a battle: two may help the attacker, one the defender.
#let archers-map() = panel(tall: 146pt, {
  land(
    "yours",
    (1, 8),
    (60, 2),
    (124, 7),
    (118, 60),
    (126, 104),
    (62, 110),
    (4, 103),
  )
  land(
    "dispute",
    (124, 7),
    (190, 1),
    (252, 8),
    (257, 56),
    (250, 105),
    (188, 110),
    (126, 104),
    (118, 60),
  )
  land(
    "other",
    (252, 8),
    (314, 2),
    (373, 9),
    (369, 58),
    (372, 104),
    (310, 110),
    (250, 105),
    (257, 56),
  )
  tag(62pt, 18pt, [attacker's land])
  tag(188pt, 18pt, [the battle])
  tag(312pt, 18pt, [defender's land])
  at(14pt, 34pt, army(
    ("footman", 1),
    ("archer", 3),
    size: 25pt,
    per-row: 2,
    gap: 2pt,
  ))
  at(140pt, 46pt, men(2, 1, size: 25pt, gap: 2pt))
  at(212pt, 46pt, men(2, 1, side: "def", size: 25pt, gap: 2pt))
  mid(188pt, 72pt, swords(size: 20pt))
  at(334pt, 34pt, army(
    ("footman", 1),
    ("archer", 1),
    side: "def",
    size: 25pt,
    per-row: 1,
    gap: 2pt,
  ))
  block-arrow((74pt, 60pt), (134pt, 60pt), hollow: true)
  block-arrow((326pt, 60pt), (243pt, 60pt), hollow: true)
  wide(
    0pt,
    119pt,
    176pt,
  )[*2 dice.* 2 footmen in the battle let 2 archers roll. The third can't.]
  wide(
    198pt,
    119pt,
    176pt,
  )[*1 die.* 1 archer rolls, and the footman stays out of it.]
})

// Four guards: one stays, and three only move against a smaller army.
#let raid-map() = panel(tall: 124pt, {
  land(
    "yours",
    (1, 8),
    (60, 3),
    (120, 7),
    (115, 46),
    (121, 84),
    (60, 89),
    (3, 84),
  )
  land(
    "other",
    (120, 7),
    (187, 2),
    (254, 7),
    (258, 46),
    (252, 84),
    (187, 89),
    (121, 84),
    (115, 46),
  )
  land(
    "yours",
    (254, 7),
    (314, 3),
    (373, 8),
    (369, 46),
    (372, 84),
    (314, 89),
    (252, 84),
    (258, 46),
  )
  tag(60pt, 17pt, [your 2 units])
  tag(187pt, 17pt, [free city])
  tag(313pt, 17pt, [your 3 units])
  at(17pt, 38pt, men(2, 2, size: 25pt))
  at(149pt, 38pt, men(3, 3, side: "def", size: 25pt))
  mid(187pt, 74pt, footman(side: "def", size: 20pt))
  at(280pt, 38pt, men(3, 3, size: 25pt))
  block-arrow((144pt, 50pt), (76pt, 50pt))
  block-arrow((232pt, 50pt), (274pt, 50pt))
  mid(250pt, 50pt, barred(size: 25pt))
  mid(60pt, 104pt, t[*Raid.* 3 outnumber 2])
  mid(187pt, 104pt, t[1 guard always stays])
  mid(313pt, 104pt, t[*No raid.* It's a tie])
})

#let moves-map() = panel({
  let cx = 194pt
  let cw = W - cx
  // the two orders
  block-arrow((1pt, 8pt), (32pt, 8pt), hollow: true)
  at(39pt, 2pt, b[Manoeuvre])
  wide(
    0pt,
    21pt,
    182pt,
  )[Move up to 2 steps through your own land. You can move into your own dispute, but you stop there. Cities and castles must keep 1 unit.]
  block-arrow((cx + 1pt, 8pt), (cx + 32pt, 8pt))
  at(cx + 39pt, 2pt, b[Expand])
  wide(
    cx,
    21pt,
    cw,
  )[Move 1 step into a neighbor that's empty or an enemy's. Always leave 1 unit behind. You can't Expand into your own land or a dispute.]

  at(0pt, 90pt, box(width: W, height: 208pt, {
    land(
      "yours",
      (1, 14),
      (30, 6),
      (54, 14),
      (60, 52),
      (52, 96),
      (58, 128),
      (34, 146),
      (4, 136),
      (8, 74),
    )
    land(
      "yours",
      (94, 12),
      (122, 4),
      (156, 9),
      (152, 58),
      (161, 98),
      (156, 132),
      (160, 168),
      (155, 201),
      (118, 207),
      (90, 196),
      (96, 158),
      (86, 116),
      (94, 62),
    )
    land(
      "yours",
      (156, 9),
      (200, 2),
      (256, 8),
      (263, 50),
      (255, 98),
      (261, 130),
      (224, 136),
      (192, 126),
      (156, 132),
      (161, 98),
      (152, 58),
    )
    land(
      "dispute",
      (156, 132),
      (192, 126),
      (224, 136),
      (261, 130),
      (267, 166),
      (259, 203),
      (204, 207),
      (155, 201),
      (160, 168),
    )
    land(
      "other",
      (256, 8),
      (304, 3),
      (372, 11),
      (368, 62),
      (373, 104),
      (316, 111),
      (255, 98),
      (263, 50),
    )
    land(
      "other",
      (255, 98),
      (316, 111),
      (373, 104),
      (370, 154),
      (373, 197),
      (316, 206),
      (259, 203),
      (267, 166),
      (261, 130),
    )
    for (x, wy) in (
      (66, 24),
      (68, 150),
      (8, 164),
      (40, 172),
      (66, 190),
      (16, 194),
    ) {
      wave(x * 1pt, wy * 1pt)
    }
    place(line(start: (56pt, 112pt), end: (88pt, 112pt), stroke: (
      paint: ink,
      thickness: 2.4pt,
      dash: (5pt, 3.5pt),
    )))
    tag(31pt, 30pt, [yours])
    tag(124pt, 26pt, [yours])
    tag(208pt, 19pt, [*you start here*])
    at(182pt, 34pt, men(4, 2, size: 25pt))
    block-arrow((174pt, 72pt), (108pt, 72pt), hollow: true)
    block-arrow((101pt, 72pt), (18pt, 72pt), hollow: true)
    tag(124pt, 96pt, [step 1])
    tag(31pt, 96pt, [step 2])
    block-arrow((208pt, 90pt), (208pt, 154pt), hollow: true)
    at(166pt, 150pt, men(1, 1, size: 25pt))
    at(226pt, 150pt, men(1, 1, side: "def", size: 25pt))
    mid(208pt, 170pt, swords(size: 20pt))
    tag(208pt, 193pt, [your dispute])
    tag(334pt, 28pt, [empty])
    block-arrow((240pt, 50pt), (314pt, 50pt))
    block-arrow((240pt, 78pt), (300pt, 142pt))
    mid(326pt, 84pt, box(fill: paper, inset: 2pt, align(center)[
      #b(size: 14pt)[or] \ #t[both, if it's a \ Split Expand]
    ]))
    at(306pt, 130pt, men(2, 2, side: "def", size: 25pt))
    tag(319pt, 176pt, [enemy: battle \ this round])
  }))
  wide(
    0pt,
    305pt,
    W,
  )[Dashed sea lines count as borders for all of this. The rulebook only says so for your own land, so Expand across the sea is our reading.]

  // enemy castle
  let y = 347pt
  at(0pt, y, b[Enemy castle])
  at(0pt, y + 18pt, box(width: 180pt, height: 82pt, {
    land(
      "other",
      (118, 4),
      (150, 1),
      (178, 6),
      (174, 42),
      (178, 76),
      (148, 81),
      (116, 77),
      (121, 40),
    )
    at(130pt, 6pt, castle(side: "def", size: 36pt))
    at(136pt, 48pt, men(1, 1, side: "def", size: 25pt))
    at(0pt, 8pt, men(2, 2, size: 26pt))
    block-arrow((58pt, 21pt), (110pt, 21pt))
    mid(80pt, 21pt, barred(size: 27pt))
    at(0pt, 48pt, army(("siege", 1), ("footman", 1), size: 26pt))
    block-arrow((58pt, 61pt), (128pt, 61pt))
    at(74pt, 37pt, tick(size: 19pt))
  }))

  // leaving a dispute
  at(cx, y, b[Leaving a dispute])
  at(cx, y + 18pt, box(width: 180pt, height: 80pt, {
    land(
      "dispute",
      (36, 4),
      (80, 1),
      (136, 5),
      (139, 40),
      (134, 75),
      (80, 79),
      (37, 74),
      (33, 38),
    )
    at(43pt, 13pt, men(2, 1, size: 25pt, gap: 4pt))
    at(75pt, 13pt, men(2, 1, side: "def", size: 25pt, gap: 4pt))
    at(106pt, 13pt, men(2, 1, side: "def", size: 25pt, gap: 4pt))
    block-arrow((40pt, 40pt), (1pt, 40pt))
    mid(20pt, 40pt, barred(size: 25pt))
    block-arrow((133pt, 40pt), (178pt, 40pt))
    at(146pt, 11pt, tick(size: 19pt))
  }))
  wide(
    0pt,
    y + 103pt,
    182pt,
  )[You need a Siege Weapon to attack it. If nobody owns the castle, any unit can claim it.]
  wide(
    cx,
    y + 103pt,
    cw,
  )[Only the defender can Expand out. They have to leave as many units as the attacker has there.]
})
