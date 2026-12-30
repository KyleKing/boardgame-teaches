// Teach sheet template. Low-ink discipline: hairline rules, no filled bars,
// grayscale plus at most one accent. Panels are half-letter so a duplex
// letter sheet imposes to a half-fold booklet. The same source also makes an iPad
// page, 9 by 6.3 in landscape with two columns. docs/outputs.md has the reasons.

// "print" or "ipad". scripts/build.sh sets both of these.
#let ipad = sys.inputs.at("target", default: "print") == "ipad"
// The date and commit a sheet was built from, such as "2027-01-02 a1b2c3d".
#let version = sys.inputs.at("version", default: "draft")
#let (ipad-w, ipad-h) = (9in, 6.3in)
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

// Tabs along the bottom of an iPad page. Every page marked with `tab` gets one.
#let tab(name) = [#metadata(name)<tab>]
#let tabs(size: 10pt) = context {
  let all = query(<tab>)
  if all.len() < 2 { return }
  let here = here().page()
  let open = all.filter(t => t.location().page() <= here).last(default: none)
  set text(size: size, fill: accent)
  grid(
    columns: (1fr,) * all.len(),
    ..all.map(t => link(t.location(), box(
      width: 100%,
      inset: (y: 5pt),
      stroke: (top: if t == open { 2pt + accent } else { hairline }),
      align(center, if t == open { strong(t.value) } else { t.value }),
    )))
  )
}

#let teach-sheet(title: none, meta: none, legend: false, body) = {
  let stamp = context {
    set text(size: if ipad { 8pt } else { 7pt }, fill: muted)
    title
    h(1fr)
    version
    h(12pt)
    counter(page).display()
  }
  set page(
    width: 5.5in,
    height: 8.5in,
    margin: (x: 0.45in, y: 0.5in),
    footer: stamp,
  ) if not ipad
  set page(
    width: ipad-w,
    height: ipad-h,
    margin: (x: 0.4in, top: 0.35in, bottom: 0.6in),
    columns: 2,
    footer-descent: 6pt,
    footer: {
      tabs()
      v(1fr)
      stamp
      v(8pt)
    },
  ) if ipad
  set columns(gutter: 0.35in)
  set text(font: "Libertinus Serif", size: if ipad { 11pt } else { 9.5pt })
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
  tab[Teach]
  body
  context [#metadata(counter(page).final().first())<pages>]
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
