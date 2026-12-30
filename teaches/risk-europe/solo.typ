// Rival kingdoms for the free cities rules: play alone against two, or fill an
// empty seat. A house rule on trial. The rivals are COURT and RULERS in
// scripts/risk-europe-sim.mjs, so change both together.
// Seven pages, so the printed booklet has a blank back. The two pages you use on a
// rival's turn face each other, and the rulers can be cut out without losing a rule.
#import "../../template/teach.typ": hairline, ipad, muted
#import "art/art.typ": arrow, at, castle, gold, ink, mid, unit, wash
#import "art/booklet.typ": (
  body-w, book, captions, cell-inset, coin, gap, label-w, lead, part, rows,
  ruled, run, see, sheet, small, strip,
)
#import "art/theme.typ": arms, display, double-rule, numeral

// ---------- 1: setup ----------

#let setup = sheet(1, [Rival kingdoms], name: [Setup], mark: "throne")[
  #lead[P][lay alone against two rivals, or with two people and one rival. Rivals can win. Use the booklet's rules for three players, and change only what's here.]
  #rows(
    open: true,
    (
      [Each rival],
      [An army, 5 coins, a castle, and its 8 order cards, shuffled face down],
    ),
    (
      [Rulers],
      [Shuffle the four ruler cards from #see(7) and deal one to each rival. The ruler changes one rule],
    ),
    ([First player], [Draw a color at random. Nobody bids]),
    (
      [First city],
      [A rival takes Rome, or the free gold city with the highest tax value],
    ),
    (
      [The rest],
      [Deal the second cities, place the units and guards, and collect coins as usual. A rival's units all start in its cities],
    ),
  )
][
  #part[Difficulty]
  #let level(name, price, one, two) = (strong(name), price, one, two)
  #grid(
    columns: if ipad {
      (60pt, 1fr, 46pt, 46pt)
    } else {
      (label-w + gap, 1fr, 62pt, 62pt)
    },
    align: (left + horizon, left + horizon, center + horizon, center + horizon),
    inset: cell-inset(),
    stroke: ruled(),
    [],
    text(size: small, fill: muted)[A rival buys a crown card],
    text(size: small, fill: muted)[Alone],
    text(size: small, fill: muted)[Two people],
    ..level([Easy], [Never], [50%], [79%]),
    ..level([Normal], [With 15 coins or more], [29%], [62%]),
    ..level([Hard], [With 10 coins or more], [24%], [56%]),
    ..level(
      [Cruel],
      [With 10 or more, and each of its cities starts with 2 extra footmen],
      [17%],
      [49%],
    ),
  )
  #v(2pt)
  The card still costs 10. The percentages are how often a person won in 1,500 simulated games, and even odds are 33% and 67%. Nobody has played this at a table yet.
]

// ---------- 2: the round and battles ----------

#let turns = sheet(2, [Each round], name: [Round], mark: "quill")[
  #let step(n, name, body) = (numeral(n, size: 21pt), [*#name* \ #body])
  #grid(
    columns: (28pt, 1fr),
    align: horizon,
    inset: (x, y) => (top: if y > 0 { 6pt } else { 0pt }, bottom: 6pt),
    stroke: ruled(),
    ..step(
      1,
      [Turn over the free cities' card, and each rival's top card],
      [You see the first half of their round before you plan yours],
    ),
    ..step(
      2,
      [Choose your two order cards],
      [Each rival's second card stays face down until its turn],
    ),
    ..step(
      3,
      [Play the cards in turn order],
      [On a rival's turn, find its card on #see(4). If the card moves units, use #see(5)],
    ),
    ..step(
      4,
      [Finish the round as usual],
      [After round 3, shuffle all 8 of a rival's cards again],
    ),
  )
][
  #part[What a rival ignores]
  A rival doesn't use city bonuses, except the 2 crowns in Rome. It scores crowns, gets permanent ones, and can be knocked out the same way you can.
]

// ---------- 3: battles ----------

#let battles = sheet(
  3,
  [Battles with a rival],
  name: [Battles],
  mark: "swords",
)[
  #rows(
    (
      [Rolling],
      [Someone who isn't in the battle rolls for the rival. Alone, you roll for everyone],
    ),
    (
      [Losses],
      [It loses footmen first, then archers, cavalry, and Siege Weapons],
    ),
    (
      [Archers next door],
      [Every one that's allowed to support does. It gives one up only to save its last unit in the battle],
    ),
    (
      [Castle],
      [It rerolls the first rank where fewer than two thirds of its dice hit, or a third for archers. In the General Attack, it rerolls if its best die is lower than yours],
    ),
    (
      [First Player Marker],
      [If a rival has it, roll to see which battle comes first],
    ),
  )
][
  #part[What to expect]
  #rows(
    (
      [Length],
      [5 rounds and 8 or 9 battles in a simulated game alone. We haven't timed one],
    ),
    (
      [Hardest rulers],
      [You win 25% of games against two Bankers or two Warlords, 28% against two Foxes, and 33% against two Masons, all on Normal],
    ),
    (
      [Your edge],
      [The simulated player never looks at a rival's face-up card. You can, so expect to do a little better],
    ),
    (
      [If it's unclear],
      [Do what hurts you most, and write down the question],
    ),
  )
]

// ---------- 4: what each card does ----------

#let card-row(count, name, does) = (
  [#display(15pt, name) \ #text(size: small, fill: muted)[#count in the deck]],
  does,
)
#let orders = sheet(4, [A rival's card], name: [Its card], mark: "scroll")[
  #lead(
    below: 10pt,
  )[I][ts *front city* is the one next to the strongest enemy army. Guards count as enemies, and #see(5) shows how to count strength.]
  #grid(
    columns: (label-w + gap, 1fr),
    inset: cell-inset(open: true),
    stroke: ruled(open: true),
    ..card-row(2, [Tax or Spend])[
      *Tax* wherever it collects the most. Buy a crown card if it has enough coins for the difficulty. \
      Then, if the enemy next to its front city is stronger than that city, *spend* the rest there. If not, it saves.
    ],
    ..card-row(1, [King Me])[
      Take the marker. *Tax*, then *spend* everything in its front city. It doesn't buy a crown card.
    ],
    ..card-row(2, [Fortify])[
      Add 3 footmen to its front city, or 4 with a castle. Then *move once*.
    ],
    ..card-row(1, [Siege Assault])[
      With no Siege Weapon on the map, add one to its strongest army for free. If it has one, *fire* if it can. \
      Then *move once*.
    ],
    ..card-row(2, [Split Expand])[
      *Move twice*. Choose the second move after finishing the first.
    ],
  )
][
  #part[Spending]
  #grid(
    columns: (auto, auto, 1fr),
    column-gutter: 10pt,
    align: horizon,
    run(("cavalry", 1), ("archer", 1), ("footman", 1)),
    coin(6),
    [Buy this set until it can't, and then footmen],
  )
  #part[Firing]
  #rows(
    (
      [Target],
      [A city owned by whoever has the most crowns, then another player's city, then anything else in range],
    ),
    (
      [From],
      [Where it hits hardest. Use its Siege Weapons there, unless it has more than 4 archers for each one],
    ),
  )
]

// ---------- 5: moving ----------

#let ladder = {
  let (x0, bw) = (13pt, body-w - 13pt)
  let (tall, step) = if ipad { (43pt, 12pt) } else { (38pt, 13pt) }
  let y(n) = (n - 1) * (tall + step)
  let items = (
    (
      [An empty city],
      [The most crowns, then the highest tax value],
    ),
    (
      [An enemy city it can beat],
      [Whoever has the most crowns, then as above. Free cities last],
    ),
    (
      [Empty land next to a city it doesn't own],
      [Any one],
    ),
    (
      [Enemy land next to one, that it can beat],
      [Any one],
    ),
    (
      [Nothing to take, so Manoeuvre],
      [Its strongest army with no enemy next to it goes up to 2 steps, to its own territory facing the strongest enemy],
    ),
  )
  box(width: body-w, height: y(5) + tall + 8pt, {
    for (i, (name, note)) in items.enumerate() {
      let n = i + 1
      let h = if n == 5 { tall + 8pt } else { tall }
      at(x0, y(n), rect(
        width: bw,
        height: h,
        radius: 5pt,
        stroke: (if n == 5 { 1.6pt } else { 0.9pt }) + ink,
      ))
      mid(x0, y(n) + h / 2, numeral(n, size: 25pt))
      at(x0 + 21pt, y(n), box(width: bw - 28pt, height: h, align(
        horizon,
        [*#name* \ #text(size: small, note)],
      )))
      if n < 5 {
        arrow(
          (x0 + 34pt, y(n) + tall),
          (x0 + 34pt, y(n) + tall + step - 0.5pt),
          w: 1.8pt,
          head: 7pt,
        )
        at(x0 + 46pt, y(n) + tall + 2.5pt, text(
          size: small,
          top-edge: "cap-height",
          bottom-edge: "baseline",
        )[if it can't])
      }
    }
  })
}
#let moving = sheet(
  5,
  [Where a rival moves],
  name: [Moving],
  mark: "cavalry",
)[
  #lead(
    below: 9pt,
  )[G][o down the list and do the first thing one of its armies can do. If several can, send the strongest. Roll for ties.]
  #ladder
][
  #part[Strength]
  #grid(
    columns: (1fr,) * 5,
    row-gutter: 5pt,
    align: center + horizon,
    unit("footman", size: 27pt),
    unit("archer", size: 27pt),
    unit("cavalry", size: 27pt),
    unit("siege", size: 27pt),
    castle(size: 25pt),

    display(17pt)[1],
    display(17pt)[2],
    display(17pt)[2],
    display(17pt)[3],
    display(17pt)[+2],
  )
  #v(3pt)
  #rows(
    open: true,
    (
      [Who goes],
      [All but 2 units from a city, or all but 1 from anywhere else. The weakest units stay. Armies in a dispute don't move],
    ),
    (
      [Can beat],
      [The units that go are at least 2 stronger than everyone defending, with 2 more for a castle. A castle also needs a Siege Weapon],
    ),
  )
]

// ---------- 6: a worked example ----------

#let practice = sheet(6, [A practice turn], name: [Practice], mark: "tent")[
  #lead(
    below: 10pt,
  )[T][he rival holds Paris and plays Fortify. Next door are a free city and some empty land that borders it.]
  #strip(
    below: 5pt,
    (
      (
        31,
        "other",
        [free city],
        run(
          size: if ipad { 17pt } else { 21pt },
          side: "def",
          ("footman", 3),
          ("cavalry", 1),
        ),
      ),
      (
        48,
        "yours",
        [Paris],
        run(
          size: if ipad { 17pt } else { 21pt },
          ("footman", 4),
          ("archer", 1),
          ("cavalry", 1),
        ),
      ),
      (21, "other", [empty], none),
    ),
  )
  #captions(
    (31, [strength 5]),
    (48, [strength 8]),
    (21, []),
  )
][
  #let step(n, name, body) = (numeral(n, size: 21pt), [*#name* \ #body])
  #grid(
    columns: (28pt, 1fr),
    align: horizon,
    inset: (y: 5.5pt),
    stroke: ruled(open: true),
    ..step(
      1,
      [Fortify],
      [Paris is its front city, so 3 footmen go there],
    ),
    ..step(
      2,
      [Who can go],
      [2 footmen stay. The other 5 footmen, 1 archer, and 1 cavalry are worth 9],
    ),
    ..step(
      3,
      [Down the list],
      [No empty city is next door. The free city is worth 5, and 9 is at least 2 more, so it attacks],
    ),
  )
  #v(2pt)
  Without the 3 footmen, only 6 could go. That's 1 short, so it would take the empty land.
  #part[Our games]
  #let line = ([], [], [], [], [])
  #grid(
    columns: (1fr, 1.3fr, 1.7fr, 1.3fr, 0.8fr),
    inset: (x, y) => (y: if y == 0 { 4pt } else { 10pt }),
    stroke: ruled(),
    ..([Date], [Difficulty], [Rulers], [Who won], [Time]).map(t => text(
      size: small,
      fill: muted,
      t,
    )),
    ..line, ..line, ..line,
    grid.cell(colspan: 5, []),
  )
]

// ---------- 7: the rulers ----------

#let (card-w, card-h) = (2.3in, 3.45in)
#let cut = (paint: luma(60%), thickness: 0.6pt, dash: "dashed")
#let ruler(kind, name, motto, rule) = if ipad {
  grid(
    columns: (84pt, 1fr),
    column-gutter: 12pt,
    align: horizon,
    arms(kind, size: 80pt),
    [
      #display(20pt, name) \
      #text(size: small, style: "italic", motto) \
      #rule
    ],
  )
} else {
  box(
    width: card-w,
    height: card-h,
    stroke: cut,
    inset: 8pt,
    {
      place(rect(
        width: 100%,
        height: 100%,
        radius: 6pt,
        stroke: 1.2pt + ink,
      ))
      place(center + horizon, rect(
        width: 100% - 6pt,
        height: 100% - 6pt,
        radius: 4pt,
        stroke: 0.4pt + ink,
      ))
      set align(center)
      block(inset: (x: 11pt, top: 14pt), stack(
        spacing: 9pt,
        arms(kind, size: 88pt),
        display(23pt, top-edge: "cap-height", bottom-edge: "baseline", name),
        text(size: small, style: "italic", motto),
        line(length: 100%, stroke: 0.5pt + ink),
        rule,
      ))
    },
  )
}
#let court = (
  ruler("chest", [The Banker], [Everything has a price])[
    Buys a crown card with 11 coins on Normal, and for only 6 on Hard or Cruel. Leave out on Easy
  ],
  ruler("lion", [The Warlord], [Fortune favors the bold])[
    Attacks when its strength is equal to the defenders' or higher
  ],
  ruler("tower", [The Mason], [Stone outlasts kings])[
    Starts with a castle in both cities, and leaves 3 units in a city when it moves
  ],
  ruler("fox", [The Fox], [Why storm a gate that's open?])[
    Attacks the weakest city it can beat, whoever owns it
  ],
)
#let rulers = sheet(
  7,
  [Rulers],
  mark: "lion",
  if ipad {
    grid(row-gutter: 18pt, ..court.slice(0, 2))
  } else {
    grid(columns: 2, ..court)
  },
  if ipad { grid(row-gutter: 18pt, ..court.slice(2)) },
)

#book(
  title: "Risk: Europe rival kingdoms",
  (setup, turns, battles, orders, moving, practice, rulers),
)
