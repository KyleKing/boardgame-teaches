#import "../../template/teach.typ": hairline, muted

#let tok(c, size: 13pt) = box(
  width: size,
  height: size,
  stroke: 0.6pt + luma(30%),
  radius: 50%,
  inset: 0pt,
  align(center + horizon, text(size: 7pt, weight: "bold", c)),
)

#let row(..t) = stack(dir: ltr, spacing: 2pt, ..t.pos().map(tok))

#let cap(body) = text(size: 7.5pt, fill: muted, body)

// Stack heights score: tree 1/3/7. Bottom to top, left to right.
#let tree-stacks = grid(
  columns: (1fr, 1fr, 1fr),
  gutter: 6pt,
  align(center)[#row(
      "Br",
      "Br",
      "Gn",
    ) \ #cap[7 · leaves top, any depth up to 3]],
  align(center)[#row("Br", "Gn") \ #cap[3]],
  align(center)[#row("Br", "Br") \ #cap[0 · no leaves yet]],
)

// A building scores only with 3+ different top colours around it.
#let building-grid = {
  let cell(c, hl: false) = box(
    width: 20pt,
    height: 20pt,
    stroke: if hl { 1.2pt } else { 0.5pt + luma(60%) },
    align(center + horizon, text(
      size: 8pt,
      weight: if hl { "bold" } else { "regular" },
      c,
    )),
  )
  align(center, stack(
    dir: ltr,
    spacing: 14pt,
    stack(
      dir: ttb,
      stack(dir: ltr, cell(""), cell("Gn"), cell("")),
      stack(dir: ltr, cell("Yl"), cell("Rd", hl: true), cell("")),
      stack(dir: ltr, cell(""), cell("Gy"), cell("")),
    ),
    align(
      horizon,
      cap[Rd on Br/Gy/Rd. Neighbours show Gn, Yl, Gy: \ three colours, 5 points. Two or fewer: 0.],
    ),
  ))
}

// River: only the shortest end-to-end path counts.
#let river-grid = {
  let cell(c) = box(
    width: 16pt,
    height: 16pt,
    stroke: 0.5pt + luma(70%),
    align(center + horizon, text(size: 7pt, c)),
  )
  align(center, stack(
    dir: ltr,
    spacing: 14pt,
    stack(
      dir: ttb,
      stack(dir: ltr, cell(""), cell("Bl"), cell("")),
      stack(dir: ltr, cell("Bl"), cell("Bl"), cell("Bl")),
      stack(dir: ltr, cell(""), cell("Bl"), cell("")),
    ),
    align(
      horizon,
      cap[Left to right is 3 long. The tokens above and below are off the shortest path: not counted.],
    ),
  ))
}
