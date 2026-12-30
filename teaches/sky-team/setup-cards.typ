// One setup card per flight, four to a letter page. Cut along the dashes.
// One flight only: typst compile --root . --input code=SXM setup-cards.typ
// outputs: print
#let data = toml("flights.toml")
#let only = sys.inputs.at("code", default: none)

#import "../../template/teach.typ": corner-version
#set page(paper: "us-letter", margin: 0pt, foreground: corner-version)
#set text(font: "Libertinus Serif", size: 9.5pt)
#set par(leading: 0.5em)

#let colour-of = (
  Routine: "green",
  Exceptional: "yellow",
  Elite: "red",
  Heroic: "black",
)

// Where each module sits, on a 100 by 74 drawing. `at` is its box and `n` is
// where the step number goes.
#let spots = (
  kerosene: (at: (9, 14, 8, 46)),
  leak: (at: (9, 14, 8, 46)),
  intern: (at: (24, 66, 52, 7)),
  wind: (at: (81, 14, 16, 16)),
  headwind: (at: (81, 32, 16, 5)),
  ice: (at: (38, 44, 24, 9)),
  alarms: (at: (81, 40, 16, 20)),
  realtime: (at: (0, 64, 14, 9)),
  A: (at: (62, 0, 10, 12)),
  B: (at: (62, 0, 10, 12)),
  C: (at: (62, 0, 10, 12)),
  D: (at: (62, 0, 10, 12)),
  "5000": (at: (73, 5, 10, 6)),
  glide: (at: (40, 35, 20, 7)),
  belly: (at: (25, 24, 9, 24)),
)

#let u = 0.0365in
#let put(at, ..style, body) = place(
  dx: at.at(0) * u,
  dy: at.at(1) * u,
  rect(
    width: at.at(2) * u,
    height: at.at(3) * u,
    inset: 0pt,
    ..style,
    align(center + horizon, body),
  ),
)
#let ghost(at, body, radius: 1pt) = put(
  at,
  stroke: 0.4pt + luma(60%),
  radius: radius,
  text(size: 6pt, fill: luma(45%), body),
)
#let live(at, n, blocked: false) = put(
  at,
  fill: luma(90%),
  stroke: 1.4pt,
  radius: 1.5pt,
  text(size: 11pt, weight: "bold")[#n#if blocked [ #sym.times]],
)

#let panel(steps) = block(width: 100 * u, height: 74 * u, {
  // the panel itself, always the same, so players learn where things live
  put((22, 10, 56, 54), stroke: 0.7pt + luma(35%), radius: 3pt, [])
  ghost((28, 0, 10, 12), [track])
  ghost((62, 0, 10, 12), [alt.])
  ghost((40, 14, 20, 20), [Axis], radius: 10 * u)
  ghost((40, 35, 20, 7), [Engines])
  ghost((38, 44, 24, 9), [Brakes])
  ghost((25, 24, 9, 24), [Gear])
  ghost((66, 24, 9, 32), [Flaps])
  ghost((25, 55, 37, 7), [Coffee])
  for (i, m) in steps.enumerate() {
    live(spots.at(m).at, i + 2, blocked: m in ("glide", "belly"))
  }
  live((28, 0, 10, 12), 1)
})

#let card(f) = {
  let (box-name, level, code, name, modules, abilities) = f
  let mods = modules.map(m => data.module.at(m))
  let has-altitude = modules.any(m => m in ("A", "B", "C", "D"))
  block(
    width: 4.25in,
    height: 5.5in,
    inset: (x: 0.3in, y: 0.24in),
    breakable: false,
    {
      grid(
        columns: (auto, 1fr, auto),
        align: (left + bottom, left + bottom, right + bottom),
        column-gutter: 6pt,
        text(size: 24pt, weight: "bold", code),
        text(size: 11pt, name),
        text(
          size: 8.5pt,
          fill: luma(35%),
        )[#level, #colour-of.at(level) \ #box-name],
      )
      v(-4pt)
      line(length: 100%, stroke: 0.8pt)
      v(-2pt)
      align(center, panel(modules))
      v(-1pt)
      set text(size: 8.8pt)
      let step(n, body) = grid(
        columns: (11pt, 1fr),
        text(weight: "bold", str(n)), body,
      )
      let rows = ()
      rows.push(step(
        1,
        [#code track, #colour-of.at(level). Airplanes on its icons#if not has-altitude [. Altitude side: #colour-of.at(level) stripe]],
      ))
      for (i, m) in mods.enumerate() { rows.push(step(i + 2, m.do)) }
      if abilities > 0 {
        rows.push(step(
          sym.star.filled,
          [Choose #abilities ability #if abilities == 1 [card] else [cards] together],
        ))
      }
      stack(spacing: 4pt, ..rows)
      if mods.len() > 0 {
        v(-2pt)
        block(
          width: 100%,
          stroke: (left: 1.5pt),
          inset: (left: 6pt, y: 2pt),
          stack(
            spacing: 4pt,
            ..mods.map(m => m.say).dedup().map(s => emph(s)),
          ),
        )
      }
    },
  )
}

#let chosen = data.flights.filter(f => only == none or f.at(2) == only)
#for page-of in chosen.chunks(4) {
  grid(
    columns: (4.25in, 4.25in),
    rows: (5.5in, 5.5in),
    stroke: (thickness: 0.4pt, paint: luma(65%), dash: "dashed"),
    ..page-of.map(card)
  )
}
