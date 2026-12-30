// The page setup and the parts of a teach. Low-ink discipline: hairline rules, no
// filled bars, grayscale plus at most one accent.
//
// Everything is written once, as one body in one order. In print it runs down
// half-letter pages, which scripts/build.sh folds into a booklet. On the iPad the
// same body runs through two landscape columns. docs/outputs.md has the reasons.

// "print" or "ipad", set by scripts/build.sh. A sheet should rarely need to ask.
#let ipad = sys.inputs.at("target", default: "print") == "ipad"
// The date and commit a sheet was built from, such as "2027-01-02 a1b2c3d".
#let version = sys.inputs.at("version", default: "draft")
// For pages without a footer: set page(foreground: corner-version).
#let corner-version = place(
  bottom + right,
  dx: -0.3in,
  dy: -0.27in,
  text(size: 7pt, fill: luma(45%), version),
)

#let accent = luma(0%)
#let muted = luma(45%)
#let hairline = 0.5pt + luma(60%)

#let beat-counter = counter("beat")

// The mark for a house rule: an H on a small shield. Typing ° in a teach prints it.
#let house(size: 9pt) = box(
  width: size,
  // Shorter than the shield, so a mark doesn't push its line down.
  height: size * 0.66,
  move(dy: -size * 0.2, box(width: size, height: size, {
    let p(x, y) = (x * size, y * size)
    place(curve(
      fill: white,
      stroke: size * 0.085 + accent,
      curve.move(p(0.08, 0.06)),
      curve.line(p(0.92, 0.06)),
      curve.line(p(0.92, 0.5)),
      curve.quad(p(0.88, 0.82), p(0.5, 0.97)),
      curve.quad(p(0.12, 0.82), p(0.08, 0.5)),
      curve.close(),
    ))
    place(center + horizon, dy: -size * 0.05, text(
      font: "Libertinus Serif",
      size: size * 0.72,
      weight: "bold",
      style: "normal",
      fill: accent,
      top-edge: "cap-height",
      bottom-edge: "baseline",
    )[H])
  })),
)

#let house-number = _ => "°"

// Home printers leave a quarter inch blank, so print stays 0.38in from the edge.
#let sheet-page = if ipad {
  (
    width: 9in,
    height: 6.3in,
    columns: 2,
    margin: (x: 0.36in, top: 0.3in, bottom: 0.55in),
  )
} else {
  (
    width: 5.5in,
    height: 8.5in,
    margin: (inside: 0.46in, outside: 0.38in, top: 0.39in, bottom: 0.58in),
  )
}
#let column-gap = 24pt
// How wide one column is, for pictures that need to know.
#let column-w = if ipad { (9in - 0.72in - column-gap) / 2 } else { 4.66in }

// Starts the second column on the iPad, so a topic stays with its picture. Print
// ignores it.
#let next-column = if ipad { colbreak(weak: true) }

// Names a page. Names are the tabs on the iPad, and what `see` points to.
#let tab(name) = [#metadata(name)<tab>]
#let see(name) = context {
  let found = query(<tab>).find(t => t.value == name)
  if found == none { return [page ?] }
  link(found.location())[page #found.location().page()]
}
#let tabs = context {
  let all = query(<tab>)
  let open = all.filter(t => t.location().page() <= here().page()).last()
  set text(size: 9.5pt)
  grid(
    columns: (1fr,) * all.len(),
    ..all.map(t => link(t.location(), box(
      width: 100%,
      inset: (top: 6pt),
      stroke: (top: if t == open { 2pt + accent } else { hairline }),
      align(center)[#text(
          size: 7.5pt,
          fill: muted,
        )[#t.location().page()] #if t == open {
          strong(t.value)
        } else {
          t.value
        }],
    )))
  )
}
#let page-footer(title) = context {
  let number = text(size: 11pt, strong(counter(page).display()))
  let stamp = text(size: 7.5pt, fill: muted)[#title #h(6pt) #version]
  if ipad and query(<tab>).len() > 1 { tabs } else if calc.even(
    here().page(),
  ) [#number #h(1fr) #stamp] else [#stamp #h(1fr) #number]
}

// The pages themselves, shared by every teach and booklet.
#let paper(title: none, size: 9.5pt, body) = {
  set page(..sheet-page, footer-descent: 8pt, footer: page-footer(title))
  set columns(gutter: column-gap)
  set text(font: "Libertinus Serif", size: size)
  body
  context [#metadata(counter(page).final().first())<pages>]
}

#let teach-sheet(title: none, meta: none, legend: false, body) = {
  show: paper.with(title: title, size: if ipad { 11pt } else { 9.5pt })
  show "°": house()
  // Moves a table to the next column whole, so its header is never alone.
  show table: set block(breakable: false) if ipad
  // As a footnote, the mark stands in for the number.
  show footnote.where(numbering: house-number): it => link(
    it.location(),
    h(2pt, weak: true) + house(size: 7.5pt),
  )
  show footnote.entry: it => if it.note.numbering == house-number {
    house(size: 7.5pt) + h(4pt) + it.note.body
  } else {
    it
  }
  set par(justify: false, leading: 0.55em)
  set table(stroke: (x, y) => if y == 0 {
    (bottom: hairline)
  } else {
    (top: 0pt)
  })

  block(below: 2pt, text(size: 15pt, weight: "bold", title))
  if meta != none {
    block(above: 4pt, below: 6pt, text(size: 8pt, fill: muted, meta))
  }
  if legend {
    block(
      above: 2pt,
      below: 8pt,
      text(size: 7.5pt, fill: muted)[
        *bold* beat, phrase it your way · "quotes" said close to verbatim ·
        [brackets] done, not said · [labels] branch, read the line that applies ·
        ° house convention, see footnote
      ],
    )
  }
  line(length: 100%, stroke: hairline)
  tab("Teach")
  body
}

// A numbered beat: the spine of the teach. Title is said your own way.
// An explicit key opts out of the counter, for spines whose numbers are stable
// identifiers that expansion patches key against.
#let beat(title, body, key: none) = {
  if key == none { beat-counter.step() }
  block(above: 10pt, below: 4pt, sticky: true, {
    let label = if key == none { context beat-counter.display() } else { key }
    text(weight: "bold", size: 10.5pt)[#label ▸ #title]
  })
  body
}

// Verbatim line: said aloud, close to word for word.
#let say(body) = block(
  above: 6pt,
  below: 6pt,
  inset: (left: 8pt, y: 2pt),
  stroke: (left: 1pt + accent),
  text(style: "italic")["#body"],
)

// Physical action: done, not said.
#let do(body) = block(above: 4pt, below: 4pt, text(fill: muted)[[#body]])

// Conditional the teacher resolves at a glance: read one line, skip the rest.
#let branch(label, body) = block(above: 6pt, below: 6pt)[
  #text(weight: "bold")[[#label]] #body
]

// House convention, not in the rulebook. Marks the line and footnotes the why.
#let houserule(note) = footnote(numbering: house-number, note)

// Self-evident rule: a principle that collapses several edge cases.
#let rule(lead, body) = block(above: 7pt, below: 7pt)[*#lead* #body]

// Genuine exception, trigger-and-ruling form.
#let exception(trigger, ruling) = block(above: 6.5pt, below: 6.5pt)[
  *#trigger* #h(4pt) #sym.arrow.r #h(4pt) #ruling
]

// Unverified value: a visible gap beats a guess on a printed sheet.
#let gap(what) = text(fill: muted)[⟨check #what⟩]

// Labeled strategy signpost: payoff structure, never prescribed moves.
#let strategy(body) = block(
  breakable: false,
  above: 8pt,
  below: 8pt,
  inset: 8pt,
  stroke: hairline,
  {
    text(
      size: 7.5pt,
      fill: muted,
      tracking: 0.08em,
    )[STRATEGY SIGNPOST · payoff structure, not moves]
    v(2pt)
    body
  },
)

// Expansion patch keyed to a spine step: +4a insert, ~4 amend, =4 replace.
#let patch(key, body) = block(above: 8pt, below: 4pt)[
  #box(inset: (x: 4pt, y: 1pt), stroke: hairline, text(
    weight: "bold",
    size: 9pt,
    key,
  ))
  #h(4pt) #body
]

// Provenance: a table deserves to know what's official.
#let official = [◆ official]
#let fanmade = [◇ fan-made]
#let housemade = [° house rule]
#let ontrial = [°? house rule on trial]

#let section(title) = {
  block(above: 14pt, below: 8pt, sticky: true, {
    block(below: 5pt, text(weight: "bold", size: 11pt, title))
    line(length: 100%, stroke: hairline)
  })
}

#let new-sheet(label) = {
  pagebreak()
  // The tab is the first part of the label that isn't "Sheet 2".
  tab(if type(label) == str {
    label
  } else {
    let words = if label.has("text") {
      label.text
    } else {
      label.children.map(c => c.at("text", default: " ")).join()
    }
    let parts = words.split(regex(" · |, |:"))
    parts.find(p => p.match(regex("^(?i)sheet \\d")) == none)
  })
  beat-counter.update(0)
  block(below: 6pt, text(
    size: 8pt,
    fill: muted,
    tracking: 0.08em,
    upper(label),
  ))
}
