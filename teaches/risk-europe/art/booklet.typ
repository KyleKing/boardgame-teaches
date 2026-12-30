// The look of the Risk booklets: labels, tables, territories, and battle pictures.
// The rules are in free-cities.typ and solo.typ, and the page setup is in
// template/teach.typ.
//
// One system for every page:
//   labels sit in a fixed left column, rules in the right, pictures run full width
//   units are always shields: black is you or the attacker, white is the other side
//   a crown is a crown, a tick is allowed, a cross is not
//   a block arrow moves units, a thin arrow shoots
//   tan land belongs to the black units, gold is crowns and coins, red is a hit
//   an H on a shield marks a rule we changed
// The medieval parts come from theme.typ: titles, initials, emblems, and rules.
#import "../../../template/teach.typ": (
  column-w, hairline, house, muted, paper, see, tab,
)
#import "art.typ": (
  arrow, at, away, block-arrow, castle, crown, die, gold, hit-faces, hot, ink,
  mid, nope, tick, unit, wash,
)
#import "panels.typ": stripes
#import "theme.typ": achievement, display, double-rule, emblem, initial, numeral

// ---------- the grid ----------

#let label-w = 82pt
#let gap = 10pt
#let small = 10pt
#let icon = 20pt

// Every table hangs from a line: the page title's, a section's, or its own
// hairline when it is open. Gaps come from insets, not gutters, so the lines run
// unbroken, and the space above a line allows for letters that hang below.
#let (over, under) = (9pt, 7.5pt)
#let ruled(open: false) = (x, y) => if y > 0 or open { (top: hairline) }
#let cell-inset(open: false, icons: false) = (x, y) => (
  top: if y > 0 or open { if icons { 6.5pt } else { under } } else { 0pt },
  bottom: if icons { 6.5pt } else { over },
)

// Rows of a label and its rule, split by hairlines.
#let rows(open: false, ..items) = grid(
  columns: (label-w + gap, 1fr),
  inset: (x, y) => (
    ..cell-inset(open: open)(x, y),
    right: if x == 0 { gap } else { 0pt },
  ),
  stroke: ruled(open: open),
  ..items.pos().map(((label, body)) => (strong(label), body)).flatten(),
)
// Small gray column titles, repeated when the table runs into a second column.
#let heads(..names) = grid.header(..names
  .pos()
  .map(t => text(size: small, fill: muted, t)))
// Marks a rule we changed, after its name.
#let ours = [#std.h(3pt)#house(size: 10pt)]
// The opening words of a page, after a decorated initial.
#let lead(below: 13pt, first, body) = block(above: 0pt, below: below, grid(
  columns: (33pt, 1fr),
  column-gutter: 5pt,
  align: horizon,
  initial(first), body,
))
// A section title with its own line.
#let part(body) = block(above: 18pt, below: under + 1pt, sticky: true, {
  block(below: 5pt, display(17pt, body))
  line(length: 100%, stroke: 0.9pt + ink)
})

// One page. The name is its tab, and `see` finds it by that name.
#let sheet(name, title, mark: none, ours: false, body) = {
  pagebreak(weak: true)
  place(top, scope: "parent", float: true, clearance: 11pt, box(
    width: 100%,
    height: 30pt,
    {
      place(box({
        set text(top-edge: "cap-height", bottom-edge: "baseline")
        display(29pt, title)
        if ours { std.h(8pt) + house(size: 19pt) }
      }))
      if mark != none {
        place(right, dy: -10pt, emblem(mark, size: 36pt))
      }
      place(dy: 28pt, double-rule)
    },
  ))
  tab(name)
  body
}

#let booklet(title: none, body) = {
  set document(title: title)
  show: paper.with(title: title, size: 11.5pt)
  set text(number-type: "lining")
  set par(leading: 0.5em, spacing: 0.75em)
  set grid.cell(breakable: false)
  body
  // Each sheet has to fit on its page, so stop the build when one runs over.
  context {
    let starts = query(<tab>).map(t => (t.value, t.location().page()))
    for (i, (name, page)) in starts.enumerate() {
      assert(page == i + 1, message: starts.at(i - 1).at(0) + " runs over")
    }
    let last = counter(page).final().first()
    assert(last <= starts.len(), message: "The last page runs over")
  }
}

// ---------- pieces ----------

// A run of units, or crowns and castles, on one baseline.
#let run(size: icon, side: "atk", ..groups) = {
  let one(kind) = if kind == "crown" {
    crown(size: size)
  } else if kind == "castle" {
    castle(side: side, size: size)
  } else {
    unit(kind, side: side, size: size)
  }
  let all = groups
    .pos()
    .map(((kind, n)) => range(n).map(_ => one(kind)))
    .flatten()
  grid(columns: all.len(), column-gutter: 2pt, align: horizon, ..all)
}
#let coin(v, r: 10.5pt) = box(width: 2 * r, height: 2 * r, {
  place(circle(radius: r, fill: rgb("#f7dd93"), stroke: 1.1pt + gold))
  place(center + horizon, text(
    size: 12pt,
    top-edge: "cap-height",
    bottom-edge: "baseline",
    strong(str(v)),
  ))
})

// A strip of territories. Labels sit at the top of each cell, and everything
// else is centred on one line. kind: "yours" | "other" | "dispute" | "sea"
#let strip-h = 54pt
#let line-y = 34pt
#let strip(below: 12pt, cells, ..marks) = block(above: 5pt, below: below, box(
  width: column-w,
  height: strip-h,
  {
    let x = 0pt
    for (w, kind, label, what) in cells {
      let w = w / 100 * column-w
      if kind == "sea" {
        place(dx: x, dy: strip-h - 9pt, line(length: w, stroke: (
          paint: ink,
          thickness: 2pt,
          dash: (4pt, 3pt),
        )))
      } else {
        at(x, 0pt, rect(
          width: w,
          height: strip-h,
          fill: (yours: wash, other: away, dispute: stripes).at(kind),
          stroke: 1.1pt + ink,
        ))
      }
      mid(x + w / 2, 10.5pt, box(
        fill: if kind == "dispute" { white },
        inset: (x: 3pt),
        text(
          size: small,
          top-edge: "ascender",
          bottom-edge: "descender",
          label,
        ),
      ))
      if what != none { mid(x + w / 2, line-y, what) }
      x += w
    }
    for m in marks.pos() { m }
  },
))
// Positions in a strip, in percent of its width.
#let px(p) = p / 100 * column-w
#let move(a, b, ok: none, mark: 0.8) = {
  block-arrow((px(a), line-y), (px(b), line-y), w: 6pt, head: 13pt)
  if ok != none {
    mid(px(a + (b - a) * mark), line-y - 14pt, if ok {
      tick(size: 13pt)
    } else {
      nope(size: 12pt)
    })
  }
}
#let shoot(a, b) = arrow((px(a), line-y), (px(b), line-y), w: 1.8pt, head: 8pt)
#let captions(..cells) = block(above: 0pt, below: 15pt, grid(
  columns: cells.pos().map(((w, _)) => w / 100 * column-w),
  align: center,
  ..cells.pos().map(((_, body)) => text(size: small, body)),
))

// Who fires, how many dice, and which faces hit.
#let shots(..items) = grid(
  columns: (40pt, 1fr, auto),
  align: horizon,
  inset: cell-inset(open: true, icons: true),
  stroke: ruled(open: true),
  ..items
    .pos()
    .map(((kind, name, note, need)) => (
      unit(kind, size: 30pt),
      [*#name* \ #note],
      hit-faces(need, size: 18pt, gap: 2pt),
    ))
    .flatten(),
)
// Two units, or attackers and defenders, in one territory.
#let two(a, b) = run((a, 1), (b, 1))
#let two-sides(a, d, gap: 6pt) = grid(
  columns: 2,
  column-gutter: gap,
  run(("footman", a)), run(("footman", d), side: "def"),
)
#let bracket(w, body) = box(width: w / 100 * column-w, height: 23pt, {
  let (l, r) = (4pt, w / 100 * column-w - 4pt)
  place(curve(
    stroke: 1.1pt + ink,
    curve.move((l, 0pt)),
    curve.line((l, 5pt)),
    curve.line((r, 5pt)),
    curve.line((r, 0pt)),
  ))
  mid(w / 200 * column-w, 15pt, strong(body))
})

// ---------- pictures ----------

// One kind of order card, drawn as many times as you have it.
#let order-card(count, first, second, bonus) = {
  let (w, tall, off) = (58pt, 82pt, 5pt)
  box(width: w + off, height: tall + off, {
    for i in range(count).rev() {
      at(i * off, off - i * off, rect(
        width: w,
        height: tall,
        radius: 4pt,
        fill: white,
        stroke: 1.1pt + ink,
      ))
    }
    at(0pt, off, box(width: w, height: tall, {
      set text(size: 9.6pt, top-edge: "cap-height", bottom-edge: "baseline")
      set par(leading: 0.4em)
      let band = 25pt
      if bonus != none {
        place(std.top, rect(
          width: w,
          height: band,
          radius: (top: 4pt),
          fill: wash,
          stroke: 1.1pt + ink,
          align(center + horizon, {
            set par(leading: 0.22em)
            display(10.8pt, bonus)
          }),
        ))
      }
      // The two orders sit either side of a line broken by "or".
      let y0 = if bonus != none { band } else { 0pt }
      let split = (y0 + tall) / 2
      place(dx: 6pt, dy: split, line(length: w - 12pt, stroke: 0.7pt + ink))
      mid(w / 2, split, box(fill: white, inset: (x: 3pt, y: 1pt), text(
        size: 8.5pt,
        [or],
      )))
      let off-center = (tall - y0) / 4
      mid(w / 2, split - off-center, first)
      mid(w / 2, split + off-center, second)
    }))
  })
}

// Sorted dice in columns, so each pair sits one above the other.
#let general-attack = {
  let (a, d) = ((6, 4, 3, 2, 1), (5, 4, 1))
  let dice = 18pt
  let won = (true, false, true)
  let face(v, i, mine) = die(v, size: dice, state: if i > 2 {
    "miss"
  } else if won.at(i) == mine {
    "hit"
  } else {
    "plain"
  })
  grid(
    columns: (icon,) + (dice,) * 5 + (1fr,),
    column-gutter: (10pt,) + (5pt,) * 4 + (12pt,),
    row-gutter: 5pt,
    align: (x, y) => if x == 6 { left + horizon } else { center + horizon },
    unit("footman", size: icon),
    ..a.enumerate().map(((i, v)) => face(v, i, true)),
    text(size: small)[*Attacker* \ up to 5 dice],
    unit("footman", side: "def", size: icon),
    ..d.enumerate().map(((i, v)) => face(v, i, false)),
    [], [],
    text(size: small)[*Defender* \ up to 3 dice],
  )
}

// The ranks as a flow chart, with the loop back to rank 1 down the left side.
#let battle-flow = {
  let (x0, rail) = (32pt, 5pt)
  let bw = column-w - x0
  let (tall, step, last) = (38pt, 16pt, 107pt)
  let y(n) = (n - 1) * (tall + step)
  let box-at(n, h, weight, body) = {
    at(x0, y(n), rect(width: bw, height: h, radius: 5pt, stroke: weight + ink))
    mid(x0, y(n) + tall / 2, numeral(n, size: 25pt))
    at(x0 + 20pt, y(n), box(width: bw - 30pt, height: h, body))
  }
  let station(n, kind, name, note, need) = box-at(n, tall, 0.9pt, align(
    horizon,
    grid(
      columns: (34pt, 1fr, auto),
      align: horizon,
      unit(kind, size: 26pt),
      [*#name* \ #text(size: small, note)],
      hit-faces(need, size: 14.5pt, gap: 2pt),
    ),
  ))
  let down(from) = {
    arrow(
      (x0 + 34.5pt, from),
      (x0 + 34.5pt, from + step - 0.5pt),
      w: 1.8pt,
      head: 7pt,
    )
    at(x0 + 60pt, from + step / 2 - 3.5pt, text(
      size: small,
      top-edge: "cap-height",
      bottom-edge: "baseline",
    )[remove losses])
  }
  let ask = y(4) + last + step
  let (pill-w, pill-h) = (136pt, 23pt)
  let mid-y = ask + pill-h / 2
  box(width: column-w, height: ask + pill-h, {
    station(1, "siege", [Siege Weapons], [2 dice each], 3)
    station(
      2,
      "archer",
      [Archers],
      [1 die, plus supporters],
      5,
    )
    station(3, "cavalry", [Cavalry], [1 die each], 3)
    for n in (1, 2, 3) { down(y(n) + tall) }
    box-at(4, last, 1.6pt, {
      set text(top-edge: "cap-height", bottom-edge: "baseline")
      v(10pt)
      [*General Attack*#ours #h(6pt) #text(size: small)[every unit rolls 1 die]]
      block(above: 9pt, below: 9pt, general-attack)
      text(
        size: small,
      )[Pair the dice off from the highest down. The higher die hits, and the defender wins ties.]
    })
    down(y(4) + last)
    // The question, the way back up, and the way out.
    at(x0, ask, rect(
      width: pill-w,
      height: pill-h,
      radius: pill-h / 2,
      fill: wash,
      stroke: 1.6pt + ink,
    ))
    mid(x0 + pill-w / 2, mid-y, [*Both sides still there?*])
    arrow(
      (x0, mid-y),
      (rail, mid-y),
      (rail, tall / 2),
      (x0 - 12pt, tall / 2),
      w: 2.2pt,
      head: 8pt,
      sharp: true,
    )
    mid((x0 + rail) / 2 + 2pt, mid-y - 8pt, text(size: small)[*yes*])
    let out = x0 + pill-w
    arrow((out, mid-y), (out + 27pt, mid-y), w: 2.2pt, head: 8pt)
    mid(out + 11pt, mid-y - 8pt, text(size: small)[*no*])
    at(out + 33pt, ask, box(width: column-w - out - 33pt, height: pill-h, align(
      horizon,
      text(
        size: small,
        [The battle is over],
      ),
    )))
  })
}

