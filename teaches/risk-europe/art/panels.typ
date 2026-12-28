// Graphic references for the iPad pages. Content only: the caller owns the
// page, the title, and the footer. Each function is 5.2in x 474pt,
// which leaves room for a 19pt heading on the 6 x 8in page.
#import "art.typ": *

#let W = 374.4pt
#let H = 474pt
#let t(size: 11.5pt, body) = text(size: size, body)
#let b(size: 14pt, body) = text(size: size, weight: "bold", body)
#let rule-line = 0.6pt + luma(60%)
#let panel(body) = block(width: W, height: H, breakable: false, {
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

// ---------- battle loop ----------

#let battle-loop() = panel({
  let x0 = 34pt
  let bw = W - x0 - 1pt
  let (roll, hit) = (x0 + 152pt, x0 + 208pt)
  let dim(body) = text(size: 10.5pt, fill: luma(40%), body)
  let station(y, n, kind, name, count, threshold) = {
    at(x0, y, rect(width: bw, height: 48pt, radius: 5pt, stroke: 0.9pt + ink))
    mid(x0, y + 24pt, badge(n, size: 28pt))
    at(x0 + 19pt, y + 4pt, figure-of(kind, size: 40pt))
    at(x0 + 67pt, y + 18pt, b(size: 15pt, name))
    mid(roll + 18pt, y + 16pt, blanks(count, size: 20pt))
    mid(roll + 18pt, y + 37pt, t[each])
    at(hit, y + 5pt, hit-faces(threshold, size: 20pt, gap: 1.5pt))
    at(hit, y + 29pt, box(width: 127pt, align(center, text(
      fill: hot,
      weight: "bold",
      size: 14pt,
    )[#threshold or more])))
  }
  let down(y, label: [take off losses, owner picks]) = {
    arrow((x0 + 39pt, y), (x0 + 39pt, y + 15pt), w: 2.2pt, head: 8pt)
    at(x0 + 52pt, y + 1.5pt, nope(size: 11pt))
    at(x0 + 67pt, y + 3pt, text(fill: hot, weight: "bold", size: 11.5pt, label))
  }

  // sides
  at(x0, 0pt, footman(size: 32pt))
  at(x0 + 37pt, 3pt, t[*Attacker* \ moved in])
  at(W - 33pt, 0pt, footman(side: "def", size: 32pt))
  at(W - 138pt, 3pt, box(width: 100pt, align(right, t[*Defender* \ was there])))
  mid(x0 + bw / 2, 9pt, swords(size: 20pt))
  mid(x0 + bw / 2, 27pt, t[*Both roll together*])

  // shortcut
  at(x0, 38pt, rect(width: bw, height: 20pt, radius: 4pt, stroke: (
    paint: ink,
    thickness: 0.9pt,
    dash: "dashed",
  )))
  mid(x0 + bw / 2 - 11pt, 48pt, box(
    t[*Only footmen on both sides?* Go straight to],
  ))
  mid(x0 + bw / 2 + 116pt, 48pt, badge(4, size: 16pt))

  at(x0 + 67pt, 64pt, dim[Rank])
  mid(roll + 18pt, 68pt, dim[Roll])
  mid(hit + 64pt, 68pt, dim[Each hit removes one unit])

  station(77pt, 1, "siege", [Siege], 2, 3)
  down(125pt)
  station(141pt, 2, "archer", [Archers], 1, 5)
  down(189pt)
  station(205pt, 3, "cavalry", [Cavalry], 1, 3)
  down(253pt)

  // rank 4
  let y = 269pt
  at(x0, y, rect(width: bw, height: 126pt, radius: 5pt, stroke: 1.8pt + ink))
  mid(x0, y + 24pt, badge(4, size: 28pt))
  at(x0 + 20pt, y + 7pt, b(size: 15pt)[General Attack])
  at(x0 + 132pt, y + 9.5pt, t[every unit you have left])
  let caps(x, side, ..rows) = {
    at(x, y + 28pt, footman(side: side, size: 32pt))
    for (i, (label, n)) in rows.pos().enumerate() {
      at(x + 39pt, y + 28pt + i * 14.5pt, t(label))
      at(x + 84pt, y + 25.5pt + i * 14.5pt, blanks(n, size: 13.5pt))
    }
  }
  caps(x0 + 19pt, "atk", ([3+ units], 3), ([2 units], 2), ([1 unit], 1))
  caps(x0 + 189pt, "def", ([2+ units], 2), ([1 unit], 1))
  let pair(x, label, a, d) = {
    at(x, y + 80pt, t(label))
    at(x + 43pt, y + 73pt, footman(size: 22pt))
    at(x + 66pt, y + 72pt, die(a.at(0), state: a.at(1), size: 23pt))
    mid(x + 96pt, y + 83pt, t[v])
    at(x + 103pt, y + 72pt, die(d.at(0), state: d.at(1), size: 23pt))
    at(x + 127pt, y + 73pt, footman(side: "def", size: 22pt))
  }
  pair(x0 + 19pt, [highest], (6, "hit"), (5, "miss"))
  pair(x0 + 181pt, [next], (4, "miss"), (4, "hit"))
  at(
    x0 + 19pt,
    y + 101pt,
    t[*Each pair: higher die hits. Tie goes to the defender.*],
  )
  at(x0 + 19pt, y + 113.5pt, t(size: 10.5pt)[Ignore a die with no partner.])

  // loop
  down(395pt, label: [take off losses])
  pill(x0, 411pt, 176pt)[Both armies still there?]
  arrow(
    (x0, 424pt),
    (8pt, 424pt),
    (8pt, 101pt),
    (18pt, 101pt),
    w: 3.4pt,
    head: 10pt,
    sharp: true,
  )
  at(12pt, 407pt, b(size: 12pt)[Yes])
  mid(8pt, 262pt, rotate(-90deg, reflow: true, box(
    fill: paper,
    inset: (x: 5pt),
    b(size: 13pt)[Again from rank 1],
  )))
  arrow((x0 + 176pt, 424pt), (x0 + 207pt, 424pt), w: 3.4pt, head: 10pt)
  at(x0 + 181pt, 407pt, b(size: 12pt)[No])
  at(x0 + 212pt, 411pt, crown(size: 26pt))
  at(x0 + 243pt, 412pt, t[*Winner takes* land, \ city, and castle])

  at(0pt, 446pt, castle(side: "def", size: 25pt))
  wide(
    32pt,
    445pt,
    180pt,
  )[*Castle:* defender may reroll all their own dice in one rank, once each time through ranks 1 to 4.]
  mid(235pt, 458pt, figure-of("crown", size: 22pt, tone: faint))
  mid(235pt, 458pt, nope(size: 24pt))
  wide(
    252pt,
    445pt,
    122pt,
  )[*Both wiped out:* land is empty, crown goes to the reserve.]
})

// ---------- maps ----------

#let stripes = tiling(size: (7pt, 7pt), {
  place(rect(width: 7pt, height: 7pt, fill: paper))
  place(line(start: (0pt, 7pt), end: (7pt, 0pt), stroke: 1pt + luma(72%)))
})
#let land(kind, ..pts) = place(top + left, polygon(
  fill: (yours: wash, other: paper, dispute: stripes).at(kind),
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

#let moves-map() = panel({
  let cx = 194pt
  let cw = W - cx
  // the two orders
  block-arrow((1pt, 8pt), (32pt, 8pt), hollow: true)
  at(39pt, 1pt, b(size: 15pt)[Manoeuvre])
  wide(
    0pt,
    21pt,
    180pt,
  )[1 or 2 steps through your own land. Entering a dispute stops you. This is how both sides reinforce a fight. \ *Leave 1 in a city or castle.* Plain land may be emptied.]
  block-arrow((cx + 1pt, 8pt), (cx + 32pt, 8pt))
  at(cx + 39pt, 1pt, b(size: 15pt)[Expand])
  wide(
    cx,
    21pt,
    cw,
  )[1 step into *one* neighbor, empty or enemy. *Always leave 1 behind.* \ Can't enter your own land or a dispute. Use Manoeuvre.]

  at(0pt, 100pt, box(width: W, height: 208pt, {
    land(
      "yours",
      (1, 12),
      (34, 5),
      (66, 9),
      (70, 55),
      (64, 100),
      (72, 150),
      (66, 200),
      (26, 206),
      (2, 196),
      (6, 110),
    )
    land(
      "yours",
      (66, 9),
      (104, 3),
      (140, 9),
      (136, 58),
      (145, 98),
      (140, 132),
      (144, 168),
      (139, 201),
      (102, 207),
      (66, 200),
      (72, 150),
      (64, 100),
      (70, 55),
    )
    land(
      "yours",
      (140, 9),
      (186, 2),
      (250, 8),
      (257, 50),
      (249, 98),
      (255, 130),
      (214, 136),
      (180, 126),
      (140, 132),
      (145, 98),
      (136, 58),
    )
    land(
      "dispute",
      (140, 132),
      (180, 126),
      (214, 136),
      (255, 130),
      (261, 166),
      (253, 203),
      (192, 207),
      (139, 201),
      (144, 168),
    )
    land(
      "other",
      (250, 8),
      (304, 3),
      (372, 11),
      (368, 62),
      (373, 104),
      (316, 111),
      (249, 98),
      (257, 50),
    )
    land(
      "other",
      (249, 98),
      (316, 111),
      (373, 104),
      (370, 154),
      (373, 197),
      (316, 206),
      (253, 203),
      (261, 166),
      (255, 130),
    )
    tag(35pt, 26pt, [yours])
    tag(103pt, 26pt, [yours])
    tag(196pt, 19pt, [*you start here*])
    at(172pt, 34pt, men(4, 2, size: 25pt))
    block-arrow((164pt, 72pt), (90pt, 72pt), hollow: true)
    block-arrow((84pt, 72pt), (22pt, 72pt), hollow: true)
    tag(103pt, 96pt, [step 1])
    tag(35pt, 96pt, [step 2])
    block-arrow((198pt, 90pt), (198pt, 154pt), hollow: true)
    at(152pt, 150pt, men(1, 1, size: 25pt))
    at(222pt, 150pt, men(1, 1, side: "def", size: 25pt))
    mid(198pt, 170pt, swords(size: 20pt))
    tag(198pt, 193pt, [your dispute])
    tag(334pt, 28pt, [empty])
    block-arrow((230pt, 50pt), (312pt, 50pt))
    block-arrow((230pt, 78pt), (296pt, 142pt))
    mid(284pt, 82pt, box(fill: paper, inset: 2pt, b(size: 16pt)[or]))
    at(306pt, 130pt, men(2, 2, side: "def", size: 25pt))
    tag(314pt, 178pt, [enemy: battle at \ the end of the round])
  }))

  // split expand
  let y = 320pt
  at(0pt, y, b(size: 15pt)[Split Expand])
  wide(
    0pt,
    y + 19pt,
    180pt,
  )[1 step into *up to two* neighbors at once. Always leave 1 behind.]
  at(0pt, y + 52pt, box(width: 180pt, height: 112pt, {
    land(
      "yours",
      (1, 6),
      (48, 1),
      (92, 5),
      (97, 52),
      (90, 107),
      (44, 111),
      (4, 105),
    )
    land("other", (92, 5), (138, 1), (178, 6), (175, 54), (136, 57), (97, 52))
    land(
      "other",
      (97, 52),
      (136, 57),
      (175, 54),
      (178, 105),
      (136, 111),
      (90, 107),
    )
    at(14pt, 28pt, men(4, 2, size: 25pt))
    block-arrow((70pt, 43pt), (128pt, 28pt))
    block-arrow((70pt, 68pt), (128pt, 83pt))
    mid(152pt, 28pt, t[empty])
    at(139pt, 70pt, men(1, 1, side: "def", size: 25pt))
  }))

  // sea lines
  at(cx, y, b(size: 15pt)[Dashed sea lines])
  wide(cx, y + 19pt, cw)[count as borders for Expand, Manoeuvre, and Tax.]
  at(cx, y + 52pt, box(width: cw, height: 112pt, {
    land(
      "yours",
      (1, 8),
      (30, 2),
      (54, 14),
      (62, 40),
      (52, 66),
      (60, 92),
      (34, 109),
      (4, 102),
      (8, 54),
    )
    land(
      "other",
      (128, 4),
      (178, 8),
      (174, 56),
      (178, 104),
      (140, 110),
      (120, 88),
      (128, 60),
      (116, 34),
    )
    let wave(x, y) = place(curve(
      stroke: 1.1pt + faint,
      curve.move((x, y)),
      curve.quad((x + 4pt, y - 5pt), (x + 8pt, y)),
      curve.quad((x + 12pt, y + 5pt), (x + 16pt, y)),
    ))
    for (x, wy) in ((74, 14), (92, 26), (68, 88), (90, 100), (86, 76)) {
      wave(x * 1pt, wy * 1pt)
    }
    at(18pt, 41pt, men(1, 1, size: 27pt))
    at(138pt, 41pt, men(1, 1, side: "def", size: 27pt))
    place(line(start: (58pt, 54pt), end: (125pt, 54pt), stroke: (
      paint: ink,
      thickness: 2.4pt,
      dash: (5pt, 4pt),
    )))
  }))
})

#let moves-rulings() = panel({
  let cx = 194pt
  let cw = W - cx

  // enemy castle
  at(0pt, 0pt, b(size: 15pt)[Enemy castle])
  at(0pt, 19pt, t[Bring a Siege Weapon.])
  at(0pt, 36pt, box(width: 180pt, height: 82pt, {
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

  // unowned castle
  at(cx, 0pt, b(size: 15pt)[Unowned castle])
  at(cx, 19pt, t[Any unit can claim it.])
  at(cx, 36pt, box(width: cw, height: 82pt, {
    land(
      "other",
      (102, 4),
      (140, 1),
      (178, 6),
      (174, 42),
      (178, 76),
      (138, 81),
      (100, 77),
      (105, 40),
    )
    at(120pt, 20pt, castle(side: "def", size: 42pt))
    at(6pt, 28pt, men(1, 1, size: 28pt))
    block-arrow((40pt, 43pt), (114pt, 43pt))
    at(62pt, 17pt, tick(size: 19pt))
  }))

  // leaving a dispute
  let y = 134pt
  at(0pt, y, b(size: 15pt)[Leaving a dispute])
  at(0pt, y + 21pt, box(width: 180pt, height: 80pt, {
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
    y + 106pt,
    182pt,
  )[*Attacker:* never. \ *Defender:* may Expand out. As many must stay as there are attackers.]

  // supply line
  at(cx, y, b(size: 15pt)[A dispute cuts your tax])
  at(cx, y + 21pt, box(width: cw, height: 82pt, {
    let cut = (1, 39, 72, 108, 141, 179)
    let kinds = ("yours", "yours", "dispute", "yours", "yours")
    for i in range(5) {
      let (l, r) = (cut.at(i), cut.at(i + 1))
      land(
        kinds.at(i),
        (l, 4),
        ((l + r) / 2, 1),
        (r, 4),
        (r + if i < 4 { 3 } else { 0 }, 28),
        (r, 53),
        ((l + r) / 2, 55),
        (l, 53),
        (l + if i > 0 { 3 } else { 0 }, 28),
      )
    }
    at(11pt, 6pt, crown(size: 19pt))
    at(151pt, 6pt, crown(size: 19pt))
    mid(91.5pt, 17pt, swords(size: 21pt))
    for (x, v) in ((21pt, 4), (56pt, 1), (91pt, 0), (126pt, 1), (161pt, 3)) {
      mid(x, 40pt, circle(radius: 9.5pt, fill: paper, stroke: 1.1pt + ink))
      mid(x, 40pt, text(
        size: 13pt,
        weight: "bold",
        number-type: "lining",
        str(v),
      ))
    }
    for (l, r, v) in ((2pt, 70pt, 4 + 1), (111pt, 178pt, 1 + 3)) {
      place(curve(
        stroke: 1.3pt + ink,
        curve.move((l, 59pt)),
        curve.line((l, 64pt)),
        curve.line((r, 64pt)),
        curve.line((r, 59pt)),
      ))
      mid((l + r) / 2, 74pt, b(size: 13pt)[#v coins])
    }
    mid(90.5pt, 74pt, t[or])
  }))
  wide(
    cx,
    y + 106pt,
    cw,
  )[Pick one city. Tax only the land connected to it. A dispute pays 0 and breaks the link.]

  // siege assault
  let z = 291pt
  at(0pt, z, rect(width: W, height: 144pt, radius: 6pt, stroke: 1.2pt + ink))
  at(9pt, z + 8pt, b(size: 15pt)[Siege Assault])
  at(107pt, z + 11pt, t[bonus action, with your order])
  at(10pt, z + 34pt, siege(size: 42pt))
  at(60pt, z + 33pt, blanks(2, size: 26pt))
  at(60pt, z + 63pt, t[each])
  at(134pt, z + 33pt, hit-faces(3, size: 23pt, gap: 2pt))
  at(134pt, z + 60pt, box(width: 148pt, align(center, text(
    fill: hot,
    weight: "bold",
    size: 15pt,
  )[3 or more])))
  block-arrow((287pt, z + 45pt), (308pt, z + 45pt))
  at(313pt, z + 32pt, army(
    ("footman", 1),
    ("footman", 1, "lost"),
    side: "def",
    size: 26pt,
    gap: 2pt,
  ))
  wide(
    10pt,
    z + 85pt,
    208pt,
  )[All Siege Weapons in *one* of your territories hit *one* enemy neighbor by land. They roll nothing back and pick their losses.]
  at(232pt, z + 91pt, barred(size: 30pt))
  wide(
    270pt,
    z + 85pt,
    100pt,
  )[across the sea, \ from a dispute, \ into a dispute]

  // in a dispute
  at(0pt, 446pt, swords(size: 32pt))
  wide(
    42pt,
    447pt,
    W - 42pt,
  )[*In a dispute:* nothing is bought or built there, and no third army enters. The defender can still Fortify.]
})
