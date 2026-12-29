// Drawn cards, icons, and arrows for reference.typ. Colors match the printed cards.
#let ink = rgb("#1f2328")
#let orange = rgb("#f0561d")
#let red = rgb("#c81e2b")
#let gold = rgb("#f2b51d")
#let blue = rgb("#2f7fc1")
#let slate = rgb("#5b7083")
#let green = rgb("#3faf6e")
#let quiet = luma(38%)
#let faint = luma(94%)

#let shape(size, fill, ..pts) = place(top + left, polygon(
  fill: fill,
  ..pts.pos().map(((x, y)) => (x * size, y * size)),
))
#let burst(size, fill) = shape(
  size,
  fill,
  ..range(16).map(i => {
    let r = if calc.even(i) { 0.5 } else { 0.33 }
    let a = i * 22.5deg + if calc.even(i) { 14deg } else { 0deg }
    (0.5 + r * calc.cos(a), 0.5 + r * calc.sin(a))
  }),
)
#let skull(size, fill: white) = {
  place(top + left, dx: 0.27 * size, dy: 0.22 * size, circle(
    radius: 0.23 * size,
    fill: fill,
  ))
  place(top + left, dx: 0.36 * size, dy: 0.55 * size, rect(
    width: 0.28 * size,
    height: 0.2 * size,
    fill: fill,
  ))
  for x in (0.33, 0.53) {
    place(top + left, dx: x * size, dy: 0.37 * size, circle(
      radius: 0.07 * size,
      fill: ink,
    ))
  }
}
#let banner = ((0, 0.18), (0.5, 0), (1, 0.18), (1, 1), (0.5, 0.82), (0, 1))
#let shield = (
  (0, 0.15),
  (0.5, 0),
  (1, 0.15),
  (0.95, 0.65),
  (0.5, 1),
  (0.05, 0.65),
)
#let heart = (
  (0.2, 0.05),
  (0.5, 0.2),
  (0.8, 0.05),
  (1, 0.35),
  (0.5, 1),
  (0, 0.35),
)
#let credit = (
  (0.18, 0.05),
  (0.5, 0.15),
  (0.82, 0.05),
  (1, 0.35),
  (0.7, 0.6),
  (0.66, 1),
  (0.34, 1),
  (0.3, 0.6),
  (0, 0.35),
)
#let trainer = (
  (0.4, 0),
  (1, 0.5),
  (0.4, 1),
  (0.4, 0.7),
  (0, 0.7),
  (0, 0.3),
  (0.4, 0.3),
)

// n is a number, or "skull" for the danger level.
#let ic-full(kind, n: none, size: 14pt) = box(
  width: size,
  height: size,
  baseline: 22%,
  {
    if kind == "damage" { burst(size, orange) }
    if kind == "boss" {
      burst(size, red)
      place(center + horizon, circle(radius: 0.29 * size, fill: ink))
    }
    if kind == "action" { shape(size, ink, ..banner) }
    if kind == "armor" { shape(size, slate, ..shield) }
    if kind == "defense" {
      place(circle(radius: size / 2, fill: slate))
    }
    if kind == "health" { shape(size, red, ..heart) }
    if kind == "credit" { shape(size, gold, ..credit) }
    if kind == "train" { shape(size, red, ..trainer) }
    if kind == "skull" {
      place(circle(radius: size / 2, fill: ink))
      skull(size)
    }
    if kind == "remove" {
      place(rect(width: size, height: size, radius: 2pt, fill: green))
      place(center + horizon, text(
        size: size * 0.95,
        weight: "bold",
        fill: white,
        sym.times,
      ))
    }
    if kind == "swap" {
      place(rect(width: size, height: size, radius: 2pt, fill: blue))
      place(center + horizon, text(
        size: size * 0.8,
        weight: "bold",
        fill: white,
        sym.arrow.cw,
      ))
    }
    if kind == "turn" {
      place(rect(
        width: size,
        height: size,
        radius: 2pt,
        fill: white,
        stroke: 1.2pt + green,
      ))
      place(center + horizon, text(
        size: size * 0.8,
        weight: "bold",
        fill: red,
        sym.arrow.cw,
      ))
    }
    if n == "skull" { skull(size) } else if n != none {
      place(center + horizon, text(
        size: size * 0.62,
        weight: "bold",
        fill: if kind == "credit" { ink } else { white },
        number-type: "lining",
        str(n),
      ))
    }
  },
)

// Small icons sit inside a line of text without pushing the lines apart.
#let ic(kind, n: none, size: 14pt) = if size > 15pt {
  ic-full(kind, n: n, size: size)
} else {
  box(width: size, height: 8pt, place(
    bottom,
    dy: (size - 8pt) / 2,
    ic-full(kind, n: n, size: size),
  ))
}

#let keywords = (
  Taunt: rgb("#3f9f2f"),
  Fast: rgb("#4565b5"),
  Rage: red,
  Terror: ink,
  Crazed: rgb("#a83295"),
)
#let kw(name, extra: "") = box(
  fill: keywords.at(name),
  inset: (x: 4pt, y: 2pt),
  outset: (y: 1pt),
  radius: 2pt,
  text(size: 8.5pt, weight: "bold", fill: white, name + extra),
)

#let frame(w, h, body, stroke: 0.9pt + ink, fill: white) = box(
  width: w,
  height: h,
  radius: 4pt,
  stroke: stroke,
  fill: fill,
  clip: true,
  body,
)
#let core(name, kind, cost, body, w: 76pt, h: 88pt) = frame(w, h, {
  place(top + left, dx: 5pt, dy: 6pt, box(width: w - 26pt, {
    set par(leading: 0.3em)
    text(size: 8.5pt, weight: "bold", name)
  }))
  place(top + right, dx: -4pt, dy: 4pt, ic("action", n: cost, size: 16pt))
  place(top + left, dy: 34pt, box(
    width: 100%,
    height: 13pt,
    fill: if kind == "ally" { blue } else { gold },
    align(center + horizon, text(
      size: 8pt,
      weight: "bold",
      fill: if kind == "ally" { white } else { ink },
      if kind == "ally" { "ALLY" } else { "TACTIC" },
    )),
  ))
  place(top + left, dy: 47pt, box(
    width: 100%,
    height: h - 47pt,
    inset: 3pt,
    align(center + horizon, text(size: 8.5pt, body)),
  ))
})
#let threat(
  name,
  values,
  tag: none,
  bonus: none,
  hurt: 0,
  w: 104pt,
  h: 62pt,
) = frame(w, h, fill: faint, {
  place(top + left, box(
    width: 100%,
    height: 14pt,
    fill: ink,
    inset: (x: 5pt),
    align(left + horizon, text(
      size: 8.5pt,
      weight: "bold",
      fill: white,
      name,
    )),
  ))
  place(top + left, dx: 5pt, dy: 20pt, values)
  if tag != none { place(top + right, dx: -4pt, dy: 20pt, tag) }
  if bonus != none {
    place(bottom + left, dx: 5pt, dy: -5pt, text(size: 8pt)[defeated: #bonus])
  }
  if hurt > 0 {
    place(bottom + right, dx: -4pt, dy: -3pt, text(
      size: 8pt,
      fill: orange,
      weight: "bold",
    )[#hurt damage on it])
  }
})
#let node(w, h, title, body, fill: white, dash: none) = box(
  width: w,
  height: h,
  radius: 4pt,
  fill: fill,
  inset: 5pt,
  stroke: (paint: ink, thickness: 1pt, dash: dash),
  align(center + horizon, {
    set par(leading: 0.4em, spacing: 0.4em)
    text(size: 10pt, weight: "bold", title)
    if body != none {
      linebreak()
      text(size: 8.5pt, body)
    }
  }),
)
#let at(x, y, body) = place(top + left, dx: x, dy: y, body)
#let arrow(..pts, paint: ink) = {
  let p = pts.pos()
  for i in range(p.len() - 1) {
    place(top + left, line(
      start: p.at(i),
      end: p.at(i + 1),
      stroke: 1.4pt + paint,
    ))
  }
  let (x1, y1) = p.at(-2)
  let (x2, y2) = p.at(-1)
  let a = calc.atan2((x2 - x1).pt(), (y2 - y1).pt())
  let tip(d, s) = (
    x2 - 7pt * calc.cos(a + d) * s,
    y2 - 7pt * calc.sin(a + d) * s,
  )
  place(top + left, polygon(
    fill: paint,
    (x2, y2),
    tip(28deg, 1),
    tip(-28deg, 1),
  ))
}
#let num(n) = box(baseline: 22%, circle(radius: 7pt, fill: red, align(
  center + horizon,
  text(size: 9pt, weight: "bold", fill: white, str(n)),
)))
