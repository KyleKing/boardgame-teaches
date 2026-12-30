// The medieval look of the booklet, the reference cards, and the rival kingdoms.
// Everything is line art, so it stays cheap to print. Color fills are pale tints.
#import "../../../template/teach.typ": hairline
#import "art.typ": _icons, _shield, _svg, gold, ink, paper, wash

// Pirata One, for titles and numerals only. It lives in template/fonts.
#let display(size, body, ..style) = text(
  font: ("Pirata One", "Libertinus Serif"),
  size: size,
  ..style,
  body,
)

// An emblem drawn as an outline. kind: a name in icons.toml.
#let emblem(
  kind,
  size: 30pt,
  fill: wash,
  line: 0.7pt,
  tone: ink,
  flip: false,
) = {
  let w = line / size * 512
  _svg(
    size,
    "<g transform='translate(256 256) scale("
      + (if flip { "-0.95 0.95" } else { "0.95" })
      + ") translate(-256 -256)'><path fill='"
      + fill.to-hex()
      + "' stroke='"
      + tone.to-hex()
      + "' stroke-width='"
      + str(w)
      + "' stroke-linejoin='round' d='"
      + _icons.at(kind)
      + "'/></g>",
  )
}

// A shield with an emblem on it, inside a double edge.
#let arms(kind, size: 60pt, fill: paper) = box(width: size, height: size, {
  place(_svg(
    size,
    "<path fill='"
      + fill.to-hex()
      + "' stroke='"
      + ink.to-hex()
      + "' stroke-width='12' d='"
      + _shield
      + "'/><g transform='translate(25.6 23) scale(0.9)'><path fill='none' stroke='"
      + ink.to-hex()
      + "' stroke-width='5' d='"
      + _shield
      + "'/></g>",
  ))
  place(center + horizon, dy: -size * 0.03, emblem(kind, size: size * 0.6))
})

// Thick over thin, with a diamond at each end.
#let double-rule = block(above: 0pt, below: 0pt, width: 100%, height: 3.4pt, {
  let diamond = rotate(45deg, rect(width: 4pt, height: 4pt, fill: ink))
  place(std.top, line(length: 100%, stroke: 1.3pt + ink))
  place(std.top, dy: 2.8pt, line(length: 100%, stroke: 0.5pt + ink))
  place(left + horizon, dx: -2pt, diamond)
  place(right + horizon, dx: 2pt, diamond)
})

// The first letter of a page, in a frame of vines.
#let initial(letter, size: 33pt) = box(width: size, height: size, clip: true, {
  place(rect(width: size, height: size, fill: wash.lighten(45%)))
  place(center + horizon, emblem(
    "vines",
    size: size * 1.05,
    fill: wash.darken(6%),
    line: 0.35pt,
    tone: gold,
  ))
  place(rect(width: size, height: size, stroke: 1.2pt + ink))
  place(center + horizon, rect(
    width: size - 4.4pt,
    height: size - 4.4pt,
    stroke: 0.4pt + ink,
  ))
  place(center + horizon, display(
    size * 0.94,
    top-edge: "cap-height",
    bottom-edge: "baseline",
    stroke: 2.4pt + paper,
    letter,
  ))
  place(center + horizon, display(
    size * 0.94,
    top-edge: "cap-height",
    bottom-edge: "baseline",
    letter,
  ))
})

// A number on a small shield.
#let numeral(n, size: 20pt) = box(width: size, height: size, {
  place(_svg(
    size,
    "<path fill='"
      + wash.to-hex()
      + "' stroke='"
      + ink.to-hex()
      + "' stroke-width='28' d='"
      + _shield
      + "'/>",
  ))
  place(center + horizon, dy: -size * 0.04, display(
    size * 0.72,
    top-edge: "cap-height",
    bottom-edge: "baseline",
    str(n),
  ))
})

// Two griffins holding up the lion and the lily.
#let achievement(width, height: 78pt) = {
  let s = height * 0.86
  box(width: width, height: height, {
    place(center + bottom, box(width: s, height: s, {
      place(_svg(
        s,
        "<path fill='"
          + paper.to-hex()
          + "' stroke='"
          + ink.to-hex()
          + "' stroke-width='12' d='"
          + _shield
          + "'/><path fill='"
          + wash.to-hex()
          + "' d='M256 26 H466 V256 H256 Z M256 256 V498 C142 463 46 396 46 280 V256 Z'/><path fill='none' stroke='"
          + ink.to-hex()
          + "' stroke-width='6' d='M256 20 V505 M42 256 H470'/>",
      ))
      let q(dx, dy, kind, flip: false) = place(
        center + horizon,
        dx: dx * s,
        dy: dy * s,
        emblem(
          kind,
          size: s * 0.31,
          line: 0.5pt,
          fill: paper,
          flip: flip,
        ),
      )
      q(-0.2, -0.22, "lion", flip: true)
      q(0.2, -0.22, "lily")
      q(-0.17, 0.17, "lily")
      q(0.17, 0.17, "lion", flip: true)
    }))
    place(center + std.top, dy: -height * 0.06, _svg(
      height * 0.26,
      "<path fill='#f7dd93' stroke='"
        + gold.to-hex()
        + "' stroke-width='16' d='"
        + _icons.crown
        + "'/>",
    ))
    place(center + bottom, dx: -s * 0.98, emblem("griffin", size: s))
    place(center + bottom, dx: s * 0.98, emblem(
      "griffin",
      size: s,
      flip: true,
    ))
  })
}
