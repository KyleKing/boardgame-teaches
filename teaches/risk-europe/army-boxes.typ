// One printed letter page with a box for each city, for armies that don't fit on
// the map. Tax values match scripts/risk-europe-sim.mjs. Kiev's is assumed.
// outputs: print
#import "../../template/teach.typ": muted, version
#import "art/art.typ": crown, ink

#set document(title: "Risk: Europe army boxes")
#set page(
  width: 11in,
  height: 8.5in,
  margin: (x: 0.35in, y: 0.3in),
)
#set text(font: "Libertinus Serif", size: 12pt)
#set par(leading: 0.5em)

#let army-box(place, city: none, tax: none, crowns: 1) = box(
  width: 100%,
  height: 100%,
  stroke: 1.2pt + ink,
  radius: 5pt,
  inset: 7pt,
  {
    std.place(top + left, stack(
      spacing: 4pt,
      text(size: 15pt, strong(place)),
      if city != none { text(size: 10.5pt, fill: muted, city) },
    ))
    if tax != none {
      std.place(top + right, {
        range(crowns)
          .map(_ => box(baseline: 2pt, crown(size: 15pt)))
          .join(h(2pt))
        h(5pt)
        text(size: 13pt)[tax *#tax*]
      })
    }
    std.place(top + center, dy: 24pt, line(
      angle: 90deg,
      length: 100% - 24pt,
      stroke: (paint: luma(65%), thickness: 0.8pt, dash: "dashed"),
    ))
    std.place(bottom + left, text(size: 10pt, fill: muted)[owner])
    std.place(bottom + right, text(size: 10pt, fill: muted)[attacker])
  },
)

#grid(
  rows: (auto, 1fr),
  row-gutter: 8pt,
  [#text(size: 18pt, strong[Army boxes]) #h(8pt) If an army doesn't fit on the map, leave 1 unit there and stand the rest in its box. All of them still count as being in that territory. Attackers go on the right, with 1 unit left on the map too. #h(1fr) #text(size: 7pt, fill: muted, version)],
  grid(
    columns: (1fr,) * 4,
    rows: (1fr,) * 4,
    gutter: 7pt,
    army-box([England], city: [London], tax: 3),
    army-box([France], city: [Paris], tax: 3),
    army-box([Leon], city: [Madrid], tax: 3),
    army-box([Rome], tax: 4, crowns: 2),

    army-box([Saxony], city: [Berlin], tax: 4),
    army-box([Sweden], city: [Stockholm], tax: 3),
    army-box([Rusland], city: [Kiev], tax: 2),
    army-box([Turkey], city: [Constantinople], tax: 3),

    army-box([Algeria], tax: 3),
    army-box([Greece], tax: 2),
    army-box([Hungary], tax: 3),
    army-box([Ireland], tax: 2),

    army-box([Novgorod], tax: 4),
    army-box([Poland], tax: 2),
    army-box([Swabia], tax: 2),
    army-box([#box(width: 100pt, inset: (top: 13pt), line(
      length: 100%,
      stroke: 0.8pt,
    ))]),
  ),
)
