// Art for the Risk: Europe panels. Marks are drawn on a 24 x 24 grid and scaled.
//
// Reading code, the same on every panel:
//   black shield = attacker, white shield = defender
//   solid die = hit, pale dashed die = miss, white die = not judged yet
// Shape and fill carry the meaning. The red only reinforces it.

#let ink = luma(12%)
#let paper = white
#let hot = rgb("#9e1b16")
#let faint = luma(55%)
#let wash = luma(90%)

// ---------- drawing core ----------

// Parts: ("poly", points, smooth) · ("dot", centre, radius) · ("line", points, width)
#let _path(points, s, closed: true, smooth: false, ..style) = {
  let p = points.map(((x, y)) => (x * s, y * s))
  let n = p.len()
  let mid(a, b) = ((a.at(0) + b.at(0)) / 2, (a.at(1) + b.at(1)) / 2)
  let segs = if smooth and closed {
    (curve.move(mid(p.at(n - 1), p.at(0))),)
    range(n).map(i => curve.quad(p.at(i), mid(p.at(i), p.at(calc.rem(
      i + 1,
      n,
    )))))
  } else if smooth {
    (curve.move(p.at(0)),)
    range(1, n - 1).map(i => curve.quad(
      p.at(i),
      if i == n - 2 { p.at(n - 1) } else { mid(p.at(i), p.at(i + 1)) },
    ))
  } else {
    (curve.move(p.at(0)),)
    p.slice(1).map(q => curve.line(q))
  }
  if closed { segs.push(curve.close()) }
  place(top + left, curve(..style, ..segs))
}

#let _part(part, s, paint, grow) = {
  let join(t) = (paint: paint, thickness: t, cap: "round", join: "round")
  if part.at(0) == "poly" {
    _path(
      part.at(1),
      s,
      smooth: part.at(2, default: false),
      fill: paint,
      stroke: if grow > 0 { join(2 * grow * s) } else { none },
    )
  } else if part.at(0) == "dot" {
    let (x, y) = part.at(1)
    let r = part.at(2) + grow
    place(top + left, dx: (x - r) * s, dy: (y - r) * s, circle(
      radius: r * s,
      fill: paint,
    ))
  } else {
    _path(
      part.at(1),
      s,
      closed: false,
      smooth: part.at(3, default: false),
      stroke: join((part.at(2) + 2 * grow) * s),
    )
  }
}

// Solid figures are one ink shape with paper details. Outlined figures grow
// every part in ink, then lay the paper shape on top, so no seams show.
#let _figure(parts, details, size, solid, tone: ink) = {
  let s = size / 24
  box(width: size, height: size, {
    for p in parts { _part(p, s, tone, if solid { 0.35 } else { 0.75 }) }
    if not solid { for p in parts { _part(p, s, paper, -0.05) } }
    for d in details { _part(d, s, if solid { paper } else { tone }, 0) }
  })
}

// ---------- units ----------

// Figures from game-icons.net (CC BY 3.0, credits in sources.md).
#let _icons = toml("icons.toml")
#let _svg(size, body) = image(
  bytes(
    "<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 512 512'>"
      + body
      + "</svg>",
  ),
  format: "svg",
  width: size,
)
#let _shield = "M40 20 H472 V280 C472 400 370 470 256 505 C142 470 40 400 40 280 Z"

// The figure alone. kind: "footman" | "archer" | "cavalry" | "siege" | "crown" | "swords"
#let figure-of(kind, size: 17pt, tone: ink) = _svg(
  size,
  "<path fill='" + tone.to-hex() + "' d='" + _icons.at(kind) + "'/>",
)

// A unit on its side's shield: black for the attacker, white for the defender.
#let unit(kind, side: "atk", size: 17pt, tone: ink) = {
  let (field, figure) = if side == "atk" {
    (tone, paper)
  } else {
    (paper, tone)
  }
  _svg(
    size,
    "<path fill='"
      + field.to-hex()
      + "' stroke='"
      + tone.to-hex()
      + "' stroke-width='26' d='"
      + _shield
      + "'/><g transform='translate(76 34) scale(0.70)'><path fill='"
      + figure.to-hex()
      + "' d='"
      + _icons.at(kind)
      + "'/></g>",
  )
}
#let footman = unit.with("footman")
#let archer = unit.with("archer")
#let cavalry = unit.with("cavalry")
#let siege = unit.with("siege")
#let crown = figure-of.with("crown")
#let swords = figure-of.with("swords")

#let castle(side: "atk", size: 24pt) = _figure(
  (
    (
      "poly",
      (
        (1, 23),
        (1, 3),
        (3.4, 3),
        (3.4, 5.4),
        (5, 5.4),
        (5, 3),
        (7.4, 3),
        (7.4, 11),
        (9.6, 11),
        (9.6, 9),
        (11, 9),
        (11, 11),
        (13, 11),
        (13, 9),
        (14.4, 9),
        (14.4, 11),
        (16.6, 11),
        (16.6, 3),
        (19, 3),
        (19, 5.4),
        (20.6, 5.4),
        (20.6, 3),
        (23, 3),
        (23, 23),
      ),
    ),
  ),
  (
    (
      "poly",
      (
        (9.6, 23),
        (9.6, 18),
        (10.6, 16.2),
        (12, 15.6),
        (13.4, 16.2),
        (14.4, 18),
        (14.4, 23),
      ),
    ),
    ("line", ((4.2, 9), (4.2, 11.6)), 1.2),
    ("line", ((19.8, 9), (19.8, 11.6)), 1.2),
  ),
  size,
  side == "atk",
)

// ---------- marks ----------

#let tick(size: 12pt, tone: ink) = _figure(
  (("line", ((3, 13), (9, 20), (21, 4)), 3.4),),
  (),
  size,
  true,
  tone: tone,
)
#let nope(size: 12pt, tone: hot) = _figure(
  (("line", ((4, 4), (20, 20)), 2.6), ("line", ((20, 4), (4, 20)), 2.6)),
  (),
  size,
  true,
  tone: tone,
)

// A lost unit: greyed, with a cross through it.
#let lost(kind, side: "atk", size: 17pt) = box(width: size, height: size, {
  place(top + left, unit(kind, side: side, size: size, tone: if side == "atk" {
    luma(60%)
  } else {
    luma(50%)
  }))
  place(top + left, nope(size: size))
})

// ---------- dice ----------

#let _pips = (
  (),
  ((2, 2),),
  ((1, 1), (3, 3)),
  ((1, 1), (2, 2), (3, 3)),
  ((1, 1), (3, 1), (1, 3), (3, 3)),
  ((1, 1), (3, 1), (2, 2), (1, 3), (3, 3)),
  ((1, 1), (3, 1), (1, 2), (3, 2), (1, 3), (3, 3)),
)

// value 1 to 6, or 0 for a die not rolled yet. state: "plain" | "hit" | "miss" | "slot"
#let die(value, state: "plain", size: 16pt) = {
  let look = (
    plain: (fill: paper, edge: 0.055 * size + ink, pip: ink),
    hit: (fill: hot, edge: 0.055 * size + hot, pip: paper),
    miss: (
      fill: paper,
      edge: (paint: faint, thickness: 0.045 * size, dash: "densely-dotted"),
      pip: faint,
    ),
    slot: (
      fill: none,
      edge: (paint: faint, thickness: 0.8pt, dash: "dashed"),
      pip: faint,
    ),
  ).at(state)
  box(width: size, height: size, {
    place(center + horizon, rect(
      width: size * 0.92,
      height: size * 0.92,
      radius: size * 0.17,
      fill: look.fill,
      stroke: look.edge,
    ))
    if value == 0 {
      place(center + horizon, text(
        size: size * 0.7,
        weight: "bold",
        fill: look.pip,
      )[?])
    }
    let r = size * 0.095
    for (x, y) in _pips.at(value) {
      let at(n) = size * (0.5 + (n - 2) * 0.25) - r
      place(top + left, dx: at(x), dy: at(y), circle(radius: r, fill: look.pip))
    }
  })
}

// All six faces with the hits solid: "3+" without reading "3+".
#let hit-faces(threshold, size: 15pt, gap: 2pt) = stack(
  dir: ltr,
  spacing: gap,
  ..range(1, 7).map(n => die(n, size: size, state: if n >= threshold {
    "hit"
  } else {
    "miss"
  })),
)

// ---------- layout helpers ----------

// Put body with its top left corner at (x, y) in the enclosing box.
#let at(x, y, body) = place(top + left, dx: x, dy: y, body)
// Put body centred on (x, y).
#let mid(x, y, body) = place(top + left, dx: x, dy: y, place(
  center + horizon,
  body,
))

// Arrow through points (lengths). Smooth bends unless sharp is set.
#let arrow(..pts, w: 1.6pt, tone: ink, dash: none, head: 7pt, sharp: false) = {
  let p = pts.pos()
  let (x1, y1) = p.at(-2)
  let (x2, y2) = p.at(-1)
  let a = calc.atan2((x2 - x1).pt(), (y2 - y1).pt())
  let tip = (x2, y2)
  let back(l, o) = (
    x2 - l * calc.cos(a) - o * calc.sin(a),
    y2 - l * calc.sin(a) + o * calc.cos(a),
  )
  let q = p.slice(0, -1) + (back(head * 0.8, 0pt),)
  let unitless = q.map(((x, y)) => (x.pt(), y.pt()))
  _path(
    unitless,
    1pt,
    closed: false,
    smooth: not sharp and q.len() > 2,
    stroke: (paint: tone, thickness: w, dash: dash, join: "round"),
  )
  place(top + left, polygon(fill: tone, tip, back(head, head * 0.55), back(
    head,
    -head * 0.55,
  )))
}

// Numbered rank badge.
#let badge(n, size: 22pt) = box(width: size, height: size, {
  place(circle(radius: size / 2, fill: ink))
  place(center + horizon, text(
    fill: paper,
    weight: "bold",
    size: size * 0.64,
    top-edge: "cap-height",
    bottom-edge: "baseline",
    number-type: "lining",
    str(n),
  ))
})

// A small army: row(("footman", 3), ("archer", 1), side: "def")
#let army(..groups, side: "atk", size: 17pt, gap: 1pt, per-row: 6) = {
  let all = groups
    .pos()
    .map(g => range(g.at(1)).map(_ => {
      if g.at(2, default: none) == "lost" {
        lost(g.at(0), side: side, size: size)
      } else {
        unit(g.at(0), side: side, size: size)
      }
    }))
    .flatten()
  grid(columns: calc.min(per-row, calc.max(1, all.len())), gutter: gap, ..all)
}

// Straight block arrow. Solid = Expand, hollow = Manoeuvre.
#let block-arrow(from, to, w: 7pt, head: 15pt, hollow: false) = {
  let ((x1, y1), (x2, y2)) = (from, to)
  let a = calc.atan2((x2 - x1).pt(), (y2 - y1).pt())
  let len = (
    calc.sqrt(calc.pow((x2 - x1).pt(), 2) + calc.pow((y2 - y1).pt(), 2)) * 1pt
  )
  let q(l, o) = (
    x1 + l * calc.cos(a) - o * calc.sin(a),
    y1 + l * calc.sin(a) + o * calc.cos(a),
  )
  let n = len - head * 0.85
  place(top + left, polygon(
    fill: if hollow { paper } else { ink },
    stroke: (paint: ink, thickness: 1.4pt, join: "round"),
    q(0pt, -w / 2),
    q(n, -w / 2),
    q(n, -head / 2),
    q(len, 0pt),
    q(n, head / 2),
    q(n, w / 2),
    q(0pt, w / 2),
  ))
}

// Barred circle: not allowed. The red cross stays reserved for dead units.
#let barred(size: 22pt) = box(width: size, height: size, {
  let t = size * 0.13
  let r = size / 2 - t / 2
  let d = r * 0.7071
  place(center + horizon, circle(radius: r, fill: paper, stroke: t + ink))
  place(top + left, line(
    start: (size / 2 - d, size / 2 - d),
    end: (size / 2 + d, size / 2 + d),
    stroke: t + ink,
  ))
})
