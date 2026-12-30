// A score sheet for one game of free-cities.typ, half a letter page. Prints two up.
// outputs: print
#import "../../template/teach.typ": corner-version, hairline, muted
#import "art/theme.typ": display

#set document(title: "Risk: Europe score sheet")
#set page(
  width: 11in,
  height: 8.5in,
  margin: (x: 0.4in, y: 0.4in),
  foreground: corner-version,
)
#set text(font: "Libertinus Serif", size: 12pt)

#let half = {
  display(27pt)[Score]
  v(-6pt)
  [Names go across the top. Count crowns after each round's last battle.]
  let note(body) = [\ #text(size: 9pt, fill: muted, body)]
  table(
    columns: (62pt, 1fr, 1fr, 1fr, 1fr, 1fr),
    rows: 31pt,
    align: center + horizon,
    stroke: 0.6pt + luma(60%),
    [Round], [Time], [], [], [], [Battles],
    [Start], [], [], [], [], [],
    ..range(1, 7)
      .map(r => (
        [#r #if r == 3 { note[cards back] } #if r == 6 { note[last round] }],
        [],
        [],
        [],
        [],
        [],
      ))
      .flatten(),
  )
  v(4pt)
  display(18pt)[Before everyone leaves]
  let ask(q, ..a) = (q, a.pos().join(std.h(16pt)))
  grid(
    columns: (170pt, 1fr),
    row-gutter: 13pt,
    ..ask([What was the slowest part?], [cards], [turns], [battles]),
    ..ask([Would you play it again?], [yes], [no]),
    ..ask([Did the raids matter?], [yes], [no]),
    ..ask([Were battles still tense?], [yes], [no]),
    ..ask([Did people want to attack?], [yes], [no]),
    ..ask([Was anyone left alone?], [yes], [no]),
  )
  v(3pt)
  [What would you change?]
}

#grid(
  columns: (1fr, 1fr),
  column-gutter: 0.8in,
  half, half,
)
