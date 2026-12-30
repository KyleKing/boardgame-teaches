// outputs: ipad
#import "../../template/teach.typ": hairline, muted

// Letter pages, close to the shape of an iPad, with room for a Pencil.
#let register = toml("ideas.toml")
#let idea = id => register.ideas.find(i => i.id == id)

#set document(title: "Set a Watch test kit")
#set page(
  width: 8.5in,
  height: 11in,
  margin: (x: 0.55in, top: 0.5in, bottom: 0.55in),
  footer: context {
    set text(size: 9pt, fill: muted)
    [#link(<plan>)[Plan] #h(8pt) #link(<bench>)[Bench] #h(8pt) #link(
        <paths>,
      )[Paths] #h(8pt) #link(<finale>)[Finale] #h(8pt) #link(
        <game>,
      )[Game log] #h(8pt) #link(<verdicts>)[Verdicts] #h(8pt) #link(
        <notes>,
      )[Notes]]
    h(1fr)
    counter(page).display()
  },
)
#set text(font: "Libertinus Serif", size: 11.5pt)
#set par(leading: 0.55em)
#set table(stroke: hairline, inset: 6pt)
#show heading.where(level: 1): it => block(below: 9pt, text(
  size: 19pt,
  it.body,
))
#show heading.where(level: 2): it => block(above: 13pt, below: 7pt, text(
  size: 13pt,
  it.body,
))

#let tick = box(
  width: 13pt,
  height: 13pt,
  stroke: 0.8pt + luma(40%),
  radius: 2pt,
  baseline: 2pt,
)
#let small = body => text(size: 9.5pt, fill: muted, body)
#let write-in = width => box(width: width, line(
  length: 100%,
  stroke: hairline,
))
#let dots = height => block(
  width: 100%,
  height: height,
  stroke: hairline,
  radius: 3pt,
  clip: true,
  fill: tiling(size: (14pt, 14pt), place(center + horizon, circle(
    radius: 0.5pt,
    fill: luma(70%),
  ))),
)
#let box-for = (prompt, height) => block(
  breakable: false,
  above: 9pt,
)[*#prompt* #v(-4pt) #dots(height)]

= Test kit: is it still a slog? <plan>

Try each rule in the smallest piece of play that could kill it. *Stop as soon as a drop rule comes true.* Minutes are limits, not predictions. Steps 1 to 7 need only you. The rules are on `growth.typ`.

#table(
  columns: (auto, 1.3fr, auto, 2fr, 2fr),
  align: (center + horizon, left, center, left, left),
  table.header([], [*Step*], [*Limit*], [*Play*], [*Fix or drop if*]),
  tick,
  [#link(<bench>)[*1. Baseline*]],
  [20 min],
  [Three Lines, official rules],
  [Never. Without it, you can't tell whether a rule helped],

  tick,
  [#link(<bench>)[*2. Borrowed strength*]],
  [30 min],
  [The same three Lines in a row, then one Line of what you borrowed],
  [#idea("borrowed-strength").drop_if],

  tick,
  [#link(<bench>)[*3. Momentum*]],
  [25 min],
  [The same three Lines, with Momentum],
  [#idea("momentum").drop_if],

  tick,
  [#link(<paths>)[*4. Paths*]],
  [45 min],
  [One Line per path, without it and then with both sides],
  [You would always take it, or never],

  tick,
  [#link(<paths>)[*5. Two roads*]],
  [10 min],
  [Four pairs of Locations. No dice],
  [#idea("two-roads").drop_if],

  tick,
  [#link(<finale>)[*6. The finale*]],
  [40 min],
  [Three finales, with four paths],
  [You win all three, or lose all three],

  tick,
  [#link(<game>)[*7. Short night*] \ solo],
  [2 hours],
  [The whole short game, with whatever survived],
  [#idea("short-night").drop_if],

  tick,
  [#link(<game>)[*8. Co-op*] \ your group],
  [2 hours],
  [The same, after a teach],
  [One person makes every decision, or nobody wants to play again],
)

== What to test, and in what order

#for id in (
  "short-night",
  "spoils",
  "borrowed-strength",
  "momentum",
  "paths",
  "two-roads",
) {
  let i = idea(id)
  block(above: 7pt, below: 0pt)[*#i.name.* #i.why]
}
#v(12pt)

== Will it fit?

Setup and teach #write-in(0.8in) #h(4pt) + 5 rounds #sym.times minutes a round #write-in(0.6in) #h(4pt) = #write-in(0.8in)

#small[Measure minutes a round at step 7. One reviewer's nine-round solo games took 90 to 120 minutes, which is 10 to 13 a round.]

#pagebreak()
= 1 to 3. The bench <bench>

Four Adventurers with three chosen cards each, one of them exhausted. Fire on 7. Deal a Line of 6 from a shuffled deck without Summons. One Adventurer sits out as the camper, and the other three roll.

*Photograph the Line and write down the dice.* Play it, put everything back, and play it again with one thing changed. You know the Line the second time, so swap which version goes first. Copy this page for each rule: #tick Borrowed strength #h(6pt) #tick Momentum

#table(
  columns: (auto, 1.7fr, ..range(4).map(_ => 0.8fr), 1.5fr),
  rows: (auto, ..range(6).map(_ => 0.52in)),
  align: center + horizon,
  [*Line*],
  [*Dice*],
  [*Minutes*],
  [*Kills*],
  [*Cards lost*],
  [*To Horde*],
  [*Changed a choice?*],
  ..(
    [1, official],
    [1, with it],
    [2, with it],
    [2, official],
    [3, official],
    [3, with it],
  )
    .map(n => (n, [], [], [], [], [], []))
    .flatten(),
)

#small[A cleared Line is normal. One BGG regular expects to clear more than 8 in 10.]

#box-for(
  [When did you hold something back (a Creature, or 3 Momentum)? Why?],
  1.2in,
)
#box-for([Slowest part, and any "obviously" or "wait, what?"], 1.2in)

#pagebreak()
= 4. One Line per path <paths>

#small[Same bench. Play without the path, then with its gift and its answer. If you would always take the pair, make the answer stronger. If you never would, weaken it. Pathfinder's answer costs 1 Fire at the start of the Line. For Warlord, just count the 2 Horde cards as a cost.]

#table(
  columns: (1fr, 2.6fr, 0.7fr, 0.7fr, 1.5fr),
  rows: (auto, ..range(6).map(_ => 0.74in)),
  align: (left + horizon, left + horizon, center, center, left),
  [*Path*],
  [*Question*],
  [*Lost without*],
  [*Lost with*],
  [*Take it? always, sometimes, never*],
  ..register
    .paths
    .map(p => ([*#p.name*], text(size: 10pt, p.test), [], [], []))
    .flatten(),
)

= 5. Two roads

#small[Circle your choice at Fire 4, then at Fire 10. Cross out the row if it was obvious both times.]

#table(
  columns: (auto, 1fr, 1fr, 1.4fr),
  rows: (auto, ..range(4).map(_ => 0.45in)),
  align: center + horizon,
  [*Pair*],
  [*Creatures and Fire, left*],
  [*Creatures and Fire, right*],
  [*Fire 4, then Fire 10*],
  ..range(1, 5).map(n => ([#n], [], [], [])).flatten(),
)

#pagebreak()
= 6. Three finales <finale>

Everyone is on watch, with two ready cards and one exhausted. Give each Adventurer a different path, with all four answers in force. Put 4 Creatures in the Horde (6 with Warlord), and use a real Final Location.

*Before each one, write down whether you will win.*

#table(
  columns: (auto, 1fr, 1fr, 1fr, 1fr, 2fr),
  rows: (auto, ..range(3).map(_ => 0.72in)),
  align: center + horizon,
  [*Try*],
  [*Guess*],
  [*Result*],
  [*Minutes*],
  [*Cards ready*],
  [*The moment it turned*],
  ..range(1, 4).map(n => ([#n], [], [], [], [], [])).flatten(),
)

One or two wins in three is a fair start. After three wins, add 2 to the Horde. After three losses, drop the answer that hurt most.

#box-for([What could each Adventurer do that nobody else could?], 1.4in)
#box-for([Which answer did you forget?], 1in)
#box-for([Which path did you never use?], 1in)

#pagebreak()
= 7 and 8. Short night <game>

Date #write-in(1.2in) #h(6pt) Players #write-in(0.6in) #h(6pt) New to it #write-in(0.6in) #h(6pt) Rules in play #write-in(2in)

#small[Start a stopwatch as setup begins.]

#table(
  columns: (auto, 0.8fr, 1.1fr, 1.3fr, 0.9fr, 0.8fr, 0.8fr, 1.6fr),
  rows: (auto, ..range(6).map(_ => 0.52in)),
  align: center + horizon,
  [*Round*],
  [*Ends at*],
  [*Camper*],
  [*Path*],
  [*Line cleared*],
  [*Ready cards*],
  [*Horde*],
  [*Hardest choice*],
  ..([Setup], [1], [2], [3], [4], [Final])
    .map(n => (n, [], [], [], [], [], [], []))
    .flatten(),
)

Won or lost #write-in(0.8in) #h(8pt) Cards ready #write-in(0.6in) #h(8pt) Rules questions over 30 seconds #write-in(0.6in)

#box-for([When did you know you would win or lose?], 0.75in)
#box-for([Which cards caused the rules questions?], 0.95in)
#box-for([Best moment, and worst moment], 0.95in)
#box-for(
  [Would the table play this version again? What one thing would they change?],
  0.95in,
)

#pagebreak()
= Verdicts <verdicts>

Every idea so far, from `ideas.toml`. Tick a verdict and write why. The reasons are what stop you from testing it twice. Win rates come from a coarse model, so read them only against each other.

#let verdict = i => block(
  breakable: false,
  width: 100%,
  above: 0pt,
  below: 0pt,
  stroke: (top: hairline),
  inset: (y: 6pt),
)[
  #grid(
    columns: (1fr, 2.75in),
    column-gutter: 10pt,
    [
      *#i.name* #small[#i.source] \
      #text(
        size: 10pt,
      )[#i.rule \ _Drop it if:_ #i.drop_if \ #small[Evidence: #i.evidence]]
    ],
    [
      #text(size: 10pt)[#tick keep #h(9pt) #tick change #h(9pt) #tick drop]
      #v(-3pt)
      #dots(0.62in)
    ],
  )
]
#for (status, label) in (
  ("trial", [On trial, printed on the sheets]),
  ("idea", [Not tried yet]),
) {
  heading(level: 2, label)
  for i in register.ideas.filter(i => i.status == status) { verdict(i) }
}

#pagebreak()
== Retired, and why

#small[Circle one to argue for its return.]

#[
  #set text(size: 10pt)
  #table(
    columns: (1.3fr, 2fr, 2fr),
    stroke: (x, y) => (bottom: hairline),
    inset: 5pt,
    [*Idea*], [*Rule*], [*Why it's out*],
    ..register
      .ideas
      .filter(i => i.status == "retired")
      .map(i => ([*#i.name*], [#i.rule], [#i.evidence]))
      .flatten(),
  )
]

#pagebreak()
= Notes <notes>
#dots(9.2in)
