// outputs: ipad
#import "../../template/teach.typ": accent, hairline, muted

// Letter pages, close to the shape of an iPad, with room for a Pencil.
#let data = json("snapshots.json")
#let register = toml("ideas.toml")
#let idea = id => register.ideas.find(i => i.id == id)
#let seats = ("A", "B", "C", "D")

#set document(title: "Risk: Europe test kit")
#set page(
  width: 8.5in,
  height: 11in,
  margin: (x: 0.55in, top: 0.5in, bottom: 0.55in),
  footer: context {
    set text(size: 9pt, fill: muted)
    [#link(<plan>)[Plan] #h(8pt) #link(<free>)[Free cities] #h(8pt) #link(
        <bench>,
      )[Bench] #h(8pt) #link(
        <mid3>,
      )[Mid 3P] #h(8pt) #link(<mid4>)[Mid 4P] #h(8pt) #link(<end3>)[End 3P] #h(
        8pt,
      ) #link(<end4>)[End 4P] #h(8pt) #link(<game>)[Game log] #h(8pt) #link(
        <verdicts>,
      )[Verdicts] #h(8pt) #link(<notes>)[Notes]]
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
#let badge = (seat, size: 9pt) => box(
  width: size * 1.45,
  height: size * 1.45,
  radius: if seat == 3 { 1pt } else { 50% },
  fill: (luma(0%), luma(100%), luma(72%), luma(100%)).at(seat),
  stroke: 0.9pt + accent,
  baseline: 20%,
  align(center + horizon, text(
    size: size,
    weight: "bold",
    fill: if seat == 0 { white } else { black },
    seats.at(seat),
  )),
)

= Test kit: find the obvious problems first <plan>

For the free cities rules, solo play, loot dice, and camps, go to #link(<free>)[*Free cities*]. The rest of this page tests rules for the official game.

Try each rule in the smallest piece of play that could kill it. *Stop as soon as a drop rule comes true.* Minutes are limits, not predictions.

#table(
  columns: (auto, 1.25fr, auto, 2fr, 2fr),
  align: (center + horizon, left, center, left, left),
  table.header([], [*Step*], [*Limit*], [*Play*], [*Drop or change it if*]),
  tick,
  [#link(<bench>)[*1. Battle bench*] \ you, both sides],
  [15 min],
  [Three fights, each to the death and then with Withdraw],
  [Staying or going is obvious every time],

  tick,
  [#link(<mid3>)[*2. Midgame*] \ you, or your group],
  [30 min],
  [Rounds 3 and 4, as printed. Reset, then add one rule],
  [Plunder never changes who you attack],

  tick,
  [#link(<end3>)[*3. Endgame*] \ 2 or more people],
  [30 min],
  [Rounds 7 and 8. First, everyone writes down who will win],
  [Everyone names the same winner, and is right on two boards],

  tick,
  [*Regent check* \ you],
  [20 min],
  [Midgame with four. Seat D swaps its orders for a full Regent deck],
  [You stop to interpret the same card twice],

  tick,
  [#link(<game>)[*4. Half game*] \ your group],
  [60 min],
  [Setup, then rounds 1 to 4 and one coronation],
  [The opening or the teach confuses people],

  tick,
  [#link(<game>)[*5. Full game*] \ your group],
  [2 hours],
  [All eight rounds, with whatever survived],
  [It drags, or nobody wants to play again],
)

== The rules under test

#for id in ("two-coronations", "withdraw", "plunder", "conqueror") {
  let i = idea(id)
  block(above: 7pt, below: 0pt)[*#i.name.* #i.rule]
}

== Will it fit in two hours?

After step 3, work it out: #h(6pt) teach #box(width: 0.8in, line(length: 100%, stroke: hairline)) #h(4pt) + 8 #sym.times minutes a round #box(width: 0.8in, line(length: 100%, stroke: hairline)) #h(4pt) = #box(width: 0.8in, line(length: 100%, stroke: hairline))

With a 25 minute teach, you have just under 12 minutes a round.

== While you play

- Change one rule per replay, and photograph the board before you start
- Write down any moment someone says "obviously" or "wait, what?"
- On the iPad, the footer links jump between pages. Duplicate the file first, so you keep a clean copy

#pagebreak()
= 1. Battle bench <bench>

Footmen only, no castle. Play both sides. Tally the passes. Before each pass, mark *S* for stay or *G* for go, and circle any that took real thought.

#small[Withdraw: #idea("withdraw").rule For the bench, assume both sides have somewhere to go.]

#for (a, d, odds) in ((8, 5, 82), (5, 5, 51), (5, 8, 22)) {
  block(breakable: false, above: 14pt)[
    == #a against #d #h(6pt) #text(weight: "regular", size: 11pt)[the attacker wins #odds% to the death]
    #table(
      columns: (1.5fr, 2fr, 1fr, 1fr, 1fr),
      rows: (auto, 0.5in, 0.5in, 0.5in),
      align: (left + horizon, center, center, center, center),
      [],
      [*Passes, with S or G*],
      [*Attacker left*],
      [*Defender left*],
      [*Minutes*],

      [To the death], [], [], [], [],
      [With Withdraw], [], [], [], [],
      [Again, with Withdraw], [], [], [], [],
    )
  ]
}

#box-for([Was any choice hard? What made it hard?], 1in)
#v(6pt)
*Withdraw:* #h(10pt) #tick keep #h(14pt) #tick change #h(14pt) #tick drop

// Where each territory sits on the schematic, in tenths of the drawing.
#let spot = (
  Norway: (4.1, 0.2),
  Sweden: (5.6, 0.55),
  Finland: (7.4, 0.3),
  Scotland: (1.7, 1.15),
  Denmark: (4.6, 1.6),
  Estonia: (7.2, 1.35),
  Novgorod: (9.2, 1.0),
  Ireland: (0.45, 2.1),
  England: (2.0, 2.3),
  Wales: (0.9, 3.05),
  Lithuania: (6.9, 2.2),
  Smolensk: (9.3, 2.3),
  Friesland: (3.5, 2.75),
  Pomerania: (5.6, 2.75),
  Prussia: (6.95, 3.15),
  Polotsk: (8.4, 3.0),
  Saxony: (4.55, 3.55),
  Normandy: (1.7, 3.95),
  Lorraine: (3.05, 4.15),
  Poland: (7.0, 4.05),
  Bohemia: (5.6, 4.3),
  Rusland: (9.3, 4.2),
  Brittany: (0.5, 4.75),
  Franconia: (4.2, 4.65),
  Highlands: (6.75, 5.0),
  Galicia: (8.25, 5.1),
  France: (1.8, 5.1),
  Swabia: (3.6, 5.35),
  Bavaria: (5.1, 5.5),
  Burgundy: (2.7, 6.0),
  Hungary: (6.8, 5.95),
  Lombardy: (4.1, 6.4),
  Venice: (5.4, 6.55),
  Navarre: (1.25, 6.45),
  Bulgaria: (8.2, 6.85),
  Serbia: (6.8, 7.1),
  Barcelona: (2.3, 7.1),
  Leon: (0.5, 7.2),
  Rome: (4.55, 7.55),
  Sardinia: (3.25, 8.3),
  Valencia: (1.9, 8.0),
  Portugal: (0.3, 8.2),
  Greece: (7.3, 8.25),
  Turkey: (9.2, 7.9),
  Granada: (1.3, 9.0),
  Sicily: (5.4, 8.7),
  Morocco: (0.6, 9.85),
  Algeria: (2.6, 9.6),
  Tunisia: (4.5, 9.7),
)
#let troops = army => (
  army
    .zip(("F", "A", "C", "S"))
    .filter(p => p.at(0) > 0)
    .map(p => str(p.at(0)) + p.at(1))
    .join(" ")
)
#let map(board) = {
  let (wide, tall) = (6.55in, 6.75in)
  let at = name => {
    let (x, y) = spot.at(name)
    (0.42in + x / 10 * wide, 0.2in + y / 10 * tall)
  }
  block(width: 100%, height: 7.2in, {
    for p in data.places {
      for q in p.links {
        place(line(start: at(p.name), end: at(q), stroke: 0.5pt + luma(72%)))
      }
    }
    for p in data.places {
      let (x, y) = at(p.name)
      let held = board.land.find(l => l.name == p.name)
      let (bw, bh) = (0.84in, 0.44in)
      place(dx: x - bw / 2, dy: y - bh / 2, block(
        width: bw,
        height: bh,
        radius: 3pt,
        fill: white,
        inset: 2pt,
        stroke: if p.city != none { 1.3pt + accent } else { 0.4pt + luma(60%) },
        align(center + horizon, {
          set par(leading: 0.25em)
          text(
            size: if p.city == "Constantinople" { 6.6pt } else { 7.6pt },
            weight: if p.tax > 0 { "bold" } else { "regular" },
            fill: if held == none { muted } else { black },
            if p.city != none { p.city } else { p.name },
          )
          if p.tax > 0 { text(size: 7pt)[ #p.tax] }
          linebreak()
          if held != none {
            badge(held.seat, size: 7pt)
            h(2pt)
            text(size: 9pt, weight: "bold", troops(held.army))
            if held.castle { text(size: 9pt)[ ♜] }
          }
        }),
      ))
    }
  })
}
#let order-names = (
  econ: "Tax/Spend",
  king: "Tax/Spend + King Me",
  fortify: "Expand/Manoeuvre + Fortify",
  siege: "Expand/Manoeuvre + Siege Assault",
  split: "Split Expand/Manoeuvre",
)
#let count-orders = hand => {
  let seen = hand.dedup()
  seen
    .map(o => {
      let n = hand.filter(x => x == o).len()
      if n > 1 { str(n) + " " } + order-names.at(o)
    })
    .join(", ")
}
#let board-page(board, title, tag) = [
  #pagebreak()
  #heading(level: 1, title) #tag
  #small[Heavy border: gold city. Bold: any city, with its tax value. Circle or square: who holds it. F footmen, A archers, C cavalry, S Siege Weapons, ♜ castle. A line means adjacent. Lines are schematic, so trust your board.]
  #map(board)
  #set text(size: 9.5pt)
  #table(
    columns: (auto, auto, auto, auto, ..if board.start > 4 { (auto,) }, 1fr),
    inset: 3.5pt,
    align: (
      left,
      center,
      center,
      center,
      ..if board.start > 4 { (center,) },
      left,
    ),
    [*Seat*],
    [*Coins*],
    [*Crown cards*],
    [*Crowns now*],
    ..if board.start > 4 { ([*Round 4 score*],) },
    [*Orders left in hand*],
    ..board
      .crowns
      .enumerate()
      .map(((s, c)) => (
        [#badge(s, size: 8pt) #if (
            s >= board.players
          ) [mercenaries, run by #seats.at(board.boss.at(s))] #if (
            s == board.first
          ) [· goes first]],
        [#board.coins.at(s)],
        [#board.cards.at(s)],
        [#c],
        ..if board.start > 4 { ([#board.score.at(s, default: [none])],) },
        count-orders(board.hands.at(s)),
      ))
      .flatten(),
  )
]
#let run-page(board, questions) = [
  #pagebreak()
  #heading(
    level: 1,
  )[Rounds #board.start and #(board.start + 1), #board.players players: what happened]
  #let play = (name, rule) => block(breakable: false, above: 12pt)[
    == #name #h(8pt) #text(weight: "regular", size: 11pt, rule)
    #table(
      columns: (auto, 1fr, 1fr, 1fr, 0.8fr, ..range(4).map(_ => 0.6fr)),
      rows: (auto, 0.46in, 0.46in),
      align: center + horizon,
      [*Round*],
      [*Start*],
      [*Cards down*],
      [*Round ends*],
      [*Battles*],
      ..range(4).map(s => badge(s)),
      ..range(2)
        .map(n => (
          if n == 1 { [*#(board.start + 1)* ♛] } else { [#board.start] },
          ..range(8).map(_ => []),
        ))
        .flatten(),
    )
  ]
  #if board.start > 4 [
    *Before you start, everyone writes who will win:* #h(8pt) #box(width: 2.6in, line(length: 100%, stroke: hairline))
  ]
  #play([First play], [as printed, two coronations])
  #play(
    [Replay],
    [reset, then add one: #h(4pt) #tick Withdraw #h(6pt) #tick Plunder #h(6pt) #tick Conqueror (from now) #h(6pt) #tick Regent],
  )
  #for (q, room) in questions { box-for(q, room) }
]
#let find = (players, start) => data.boards.find(b => (
  b.players == players and b.start == start
))
#let mid = (
  ([Which attack did you want to make, and what stopped you?], 1.35in),
  ([What did the added rule change?], 1.35in),
  ([Slowest part, and any "obviously" or "wait, what?"], 1.35in),
)
#let end = (
  ([Who won? When was it clear?], 1.3in),
  ([Did the round 4 score change anyone's plan?], 1.3in),
  ([What did the added rule change?], 1.3in),
)

#board-page(
  find(3, 3),
  [2. Midgame, three players, start of round 3],
  [#metadata("") <mid3>],
)
#run-page(find(3, 3), mid)
#board-page(
  find(4, 3),
  [2. Midgame, four players, start of round 3],
  [#metadata("") <mid4>],
)
#run-page(find(4, 3), mid)
#board-page(
  find(3, 7),
  [3. Endgame, three players, start of round 7],
  [#metadata("") <end3>],
)
#run-page(find(3, 7), end)
#board-page(
  find(4, 7),
  [3. Endgame, four players, start of round 7],
  [#metadata("") <end4>],
)
#run-page(find(4, 7), end)

#pagebreak()
= 4 and 5. Half game or full game <game>

Date #box(width: 1.2in, line(length: 100%, stroke: hairline)) #h(6pt) Players #box(width: 0.6in, line(length: 100%, stroke: hairline)) #h(6pt) New to it #box(width: 0.6in, line(length: 100%, stroke: hairline)) #h(6pt) Rules in play #box(width: 2in, line(length: 100%, stroke: hairline))

#small[Start a stopwatch as the teach begins. A to D are crowns. A mercenary army or Regent takes a column too. Target is a guess at 11 minutes a round.]

#table(
  columns: (auto, auto, 1fr, 1fr, 0.8fr, ..range(4).map(_ => 0.65fr)),
  rows: (auto, ..range(9).map(_ => 0.46in)),
  align: center + horizon,
  [*Round*],
  [*Target*],
  [*Cards down*],
  [*Round ends*],
  [*Battles*],
  ..range(4).map(s => badge(s)),
  [Teach], [0:25], ..range(7).map(_ => []),
  ..range(1, 9)
    .map(n => {
      let m = 25 + 11 * n
      let r = calc.rem(m, 60)
      (
        if n in (4, 8) { [*#n* ♛] } else { [#n] },
        [#calc.quo(m, 60):#if r < 10 [0]#r],
        ..range(7).map(_ => []),
      )
    })
    .flatten(),
)

#box-for([When did you know who would win?], 0.75in)
#box-for([Best moment, and worst moment], 0.95in)
#box-for(
  [Would the table play this version again? What one thing would they change?],
  0.95in,
)

#pagebreak()
= Free cities: solo, loot dice, and camps <free>

Play with `free-cities.typ` and `solo.typ`. Steps 1 to 3 need nobody else. Add loot dice and camps one at a time, so you know which one changed the game.

#table(
  columns: (auto, 1.25fr, auto, 2fr, 2fr),
  align: (center + horizon, left, center, left, left),
  table.header([], [*Step*], [*Limit*], [*Play*], [*Drop or change it if*]),
  tick,
  [*1. A rival's turns* \ you],
  [30 min],
  [Solo setup on Normal, then rounds 1 and 2],
  [You stop to interpret the same step twice],

  tick,
  [*2. Loot dice* \ you],
  [20 min],
  [Keep that board. Play round 3 with loot dice],
  [You attack nothing you'd have left alone, or a roll buys a crown card],

  tick,
  [*3. Camps* \ you],
  [40 min],
  [Set up again with 3 camps and play rounds 1 and 2],
  [Everyone farms camps and nobody attacks a kingdom],

  tick,
  [*4. Full solo game* \ you],
  [2 hours],
  [Six rounds, with whatever survived],
  [Running the rivals takes longer than your own turns],

  tick,
  [*5. Group game* \ 2 or 3 people],
  [2 hours],
  [The booklet, with whatever survived],
  [It drags, or nobody wants to play again],
)

== The rules under test

#for id in ("rival-kingdoms", "loot-dice", "barbarian-camps") {
  let i = idea(id)
  block(above: 7pt, below: 0pt)[*#i.name.* #i.rule]
}

#v(4pt)
#small[Simulated odds of beating a camp: 35% with 5 footmen and 75% with 9. A free city's guards: 38% and 82%.]

#pagebreak()
== Free cities log

Date #box(width: 1.2in, line(length: 100%, stroke: hairline)) #h(6pt) People #box(width: 0.6in, line(length: 100%, stroke: hairline)) #h(6pt) Rulers #box(width: 1.7in, line(length: 100%, stroke: hairline)) #h(6pt) Difficulty #box(width: 1in, line(length: 100%, stroke: hairline))

#tick loot dice #h(9pt) #tick camps #h(9pt) #small[Write crowns for each kingdom at the end of the round. Tally the rest.]

#table(
  columns: (auto, 1fr, 1fr, ..range(3).map(_ => 0.65fr), 1fr, 1fr, 1fr),
  rows: (auto, ..range(6).map(_ => 0.46in)),
  align: center + horizon,
  [*Round*], [*Starts*], [*Ends*], [*A*], [*B*], [*C*],
  [*Player \ attacked*], [*Guards \ attacked*], [*Camps \ attacked*],
  ..range(1, 7).map(n => ([#n], ..range(8).map(_ => []))).flatten(),
)

#box-for([Which step on a rival's page did you have to interpret?], 1in)
#box-for([Did a rival do something silly? What was on the board?], 1in)
#box-for([Loot dice and camps: did they change what you attacked?], 0.9in)
#box-for([Who won, and when did you know?], 0.6in)

#pagebreak()
= Verdicts <verdicts>

Every idea so far, from `ideas.toml`. Tick a verdict and write why. The reasons are what stop you from testing it twice.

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
      #text(size: 10pt)[#i.rule #if (
          "drop_if" in i
        ) [\ _Drop it if:_ #i.drop_if] \ #small[Evidence: #i.evidence]]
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
#set text(size: 11.5pt)

#pagebreak()
= Notes <notes>
#dots(9.2in)
