// A reference card for each player, in place of the reminder cards in the box.
// Four to a landscape letter page. Cut along the dashed lines.
// outputs: print
#import "../../template/teach.typ": hairline, muted, version
#import "art/art.typ": castle, crown, hit-faces, ink, unit
#import "art/booklet.typ": coin
#import "art/theme.typ": display, numeral

#let (w, h) = (5.5in, 4.25in)
#let small = 9.5pt
#set document(title: "Risk: Europe reference cards")
#set page(width: 2 * w, height: 2 * h, margin: 0pt)
#set text(font: "Libertinus Serif", size: 11.5pt, number-type: "lining")
#set par(leading: 0.45em, spacing: 0.6em)

#let head(note: none, body) = block(below: 0pt, width: 100%, {
  block(below: 5pt, {
    display(17pt, body)
    std.h(1fr)
    text(size: small, fill: muted, note)
  })
  line(length: 100%, stroke: 0.9pt + ink)
})
#let lines(columns, align, ..cells) = grid(
  columns: columns,
  align: align,
  rows: 19pt,
  stroke: (x, y) => if y > 0 { (top: hairline) },
  ..cells
)

#let round = {
  head[The round]
  let steps = (
    [Turn over the free cities' card],
    [Choose two order cards],
    [Play the top cards],
    [Play the bottom cards],
    [Play the free cities' card],
    [Fight the battles],
  )
  lines(
    (24pt, 1fr),
    left + horizon,
    ..steps
      .enumerate()
      .map(((i, s)) => (numeral(i + 1, size: 16pt), s))
      .flatten(),
    numeral(7, size: 16pt),
    [Count crowns, and 9 wins],
  )
}

#let costs = {
  head[Costs]
  let price(icon, name, n) = (icon, name, coin(n, r: 8pt))
  lines(
    (24pt, 1fr, auto),
    (left + horizon, left + horizon, right + horizon),
    ..price(unit("footman", size: 17pt), [Footman], 1),
    ..price(unit("archer", size: 17pt), [Archer], 2),
    ..price(unit("cavalry", size: 17pt), [Cavalry], 3),
    ..price(unit("siege", size: 17pt), [Siege Weapon], 10),
    ..price(castle(size: 16pt), [Castle], 12),
    ..price(crown(size: 17pt), [Crown card], 10),
    [],
    grid.cell(colspan: 2, align: right + horizon, text(
      size: small,
      fill: muted,
    )[one crown card a round]),
  )
}

#let battles = {
  head(
    note: [remove losses after each rank, and repeat until one side is gone],
  )[Battles]
  let rank(n, kind, name, dice, hits) = [
    #grid(
      columns: (22pt, 1fr),
      align: horizon,
      unit(kind, size: 18pt), [*#n #name*],
    )
    #v(-1pt)
    #text(size: small, dice)
    #v(-1pt)
    #hits
  ]
  v(6pt)
  grid(
    columns: (1fr, 1fr, 1fr, 1.3fr),
    column-gutter: 10pt,
    rank(1, "siege", [Siege], [2 dice each], hit-faces(
      3,
      size: 11pt,
      gap: 1pt,
    )),
    rank(2, "archer", [Archers], [1 die each], hit-faces(
      5,
      size: 11pt,
      gap: 1pt,
    )),
    rank(3, "cavalry", [Cavalry], [1 die each], hit-faces(
      3,
      size: 11pt,
      gap: 1pt,
    )),
    rank(
      4,
      "footman",
      [General],
      [Attacker up to 5 dice],
      text(size: small)[Defender up to 3 dice \ Defender wins ties],
    ),
  )
}

#let card = box(width: w, height: h, inset: (x: 0.36in, y: 0.27in), {
  grid(
    columns: (1fr, 138pt),
    column-gutter: 20pt,
    round, costs,
  )
  v(8pt)
  battles
  place(bottom, text(
    size: small,
    fill: muted,
  )[Cards back after round 3. Most crowns wins after round 6. Two players need 11 crowns. #std.h(1fr) #text(size: 7pt, version)])
})

#grid(
  columns: 2,
  card, card,
  card, card,
)
#let cut = (paint: luma(65%), thickness: 0.6pt, dash: "dashed")
#place(top + left, dx: w, line(angle: 90deg, length: 2 * h, stroke: cut))
#place(top + left, dy: h, line(length: 2 * w, stroke: cut))
