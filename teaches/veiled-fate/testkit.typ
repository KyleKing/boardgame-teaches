// outputs: ipad
#import "../../template/teach.typ": accent, hairline, muted

// Letter pages, close to the shape of an iPad, with room for a Pencil.
#let data = json("snapshots.json")
#let register = toml("ideas.toml")
#let idea = id => register.ideas.find(i => i.id == id)
#let seats = ("A", "B", "C", "D")

#set document(title: "Veiled Fate test kit")
#set page(
  width: 8.5in,
  height: 11in,
  margin: (x: 0.55in, top: 0.5in, bottom: 0.55in),
  footer: context {
    set text(size: 9pt, fill: muted)
    [#link(<plan>)[Plan] #h(8pt) #link(<takes>)[Takes] #h(8pt) #link(
        <board3>,
      )[Board 3P] #h(8pt) #link(<board4>)[Board 4P] #h(8pt) #link(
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

= Test kit: teach it, then test it <plan>

Try each thing in the smallest piece of play that could kill it. *Stop as soon as a drop rule comes true.* Minutes are limits, not predictions. Steps 1 to 4 need only you.

#table(
  columns: (auto, 1.3fr, auto, 2fr, 2fr),
  align: (center + horizon, left, center, left, left),
  table.header([], [*Step*], [*Limit*], [*Play*], [*Fix or drop if*]),
  tick,
  [*1. Demo* \ you],
  [5 min],
  [The seven steps on `practice.typ`, with the real cards],
  [The box disagrees with the sheet],

  tick,
  [#link(<takes>)[*2. Out loud*] \ you, recorded],
  [10 min each],
  [The two front pages, up to four takes],
  [A take needs no change: move on],

  tick,
  [*3. Two hands* \ you],
  [25 min],
  [Age III only, both hands open],
  [A rule takes over ten seconds to find],

  tick,
  [*4. Rivals* \ you],
  [45 min],
  [Ages II and III, two Rivals that add 3],
  [You stop to interpret the same line twice],

  tick,
  [#link(<takes>)[*5. One listener*] \ someone new],
  [15 min],
  [The teach, then the eight questions],
  [Two or more misses on one question],

  tick,
  [#link(<board3>)[*6. A board*] \ you, or your group],
  [30 min],
  [One Age as printed. Reset, then change one thing],
  [The change never alters a move],

  tick,
  [#link(<game>)[*7. Short game*] \ your group],
  [75 min],
  [Ages II and III],
  [Nobody cares who gets smited],

  tick,
  [#link(<game>)[*8. Full game*] \ your group],
  [2 hours],
  [All three Ages, with whatever survived],
  [It drags, or nobody wants to play again],
)

== What to test, and in what order

#for id in ("rivals", "two-ages", "hadria", "cheap-powers") {
  let i = idea(id)
  block(above: 7pt, below: 0pt)[*#i.name.* #i.rule]
}
#v(12pt)

If you own Tribunal, add Hadria before any house rule. It answers the two loudest complaints about the base game: a leader who runs away, and Demis that are easy to guess.

== Will it fit?

Teach #write-in(0.8in) #h(4pt) + turns each #write-in(0.6in) #sym.times players #write-in(0.5in) #sym.times minutes a turn #write-in(0.6in) #h(4pt) = #write-in(0.8in)

#small[Simulated turns each, full game: 19 with two players, 18 with three, 15 with four, 14 with five. Two Ages with four: 10. Measure minutes a turn at step 6.]

#pagebreak()
= 2 and 5. Takes and listeners <takes>

#small[A glance is any look at the sheet. A stall is a pause over two seconds. Aim for a take under eight minutes.]

#table(
  columns: (auto, 0.7fr, 0.7fr, 0.7fr, 3fr),
  rows: (auto, ..range(4).map(_ => 0.62in)),
  align: center + horizon,
  [*Take*],
  [*Minutes*],
  [*Glances*],
  [*Stalls*],
  [*The one to three lines I changed*],
  ..range(1, 5).map(n => ([#n], [], [], [], [])).flatten(),
)

== The eight questions

#small[Tick a right answer. The answers are on `practice.typ`. Use a new listener each time.]

#table(
  columns: (3fr, 0.7fr, 0.7fr, 0.7fr, 2fr),
  align: (left + horizon, center, center, center, left),
  [], [*1st*], [*2nd*], [*3rd*], [*What they said instead*],
  ..(
    [How do you win?],
    [Whose Demi may you move?],
    [What must you do when a Demi lands on a Quest?],
    [Are Feathers good?],
    [What are your cards for, and what if they run out?],
    [A Quest just filled. What happens, and when?],
    [Where does a smited Demi go, and what does it lose?],
    [How does an Age end?],
  )
    .map(q => (q, [], [], [], []))
    .flatten(),
)

#box-for([What did they ask before their first turn?], 1in)
#box-for([Which line on the sheet did nobody need?], 0.8in)

// Effects as printed on a card: a number, S for smite, or a coin with two halves.
#let effect(e) = if type(e) == array {
  [coin #effect(e.at(0)) / #effect(e.at(1))]
} else if e == "S" { [smite] } else if e == "+" { [card] } else if (
  e == 0
) { [–] } else if e > 0 { [+#e] } else { [#sym.minus#calc.abs(e)] }
#let need = r => if r == none { [any] } else if r in data.colors {
  data.demis.at(data.colors.position(c => c == r))
} else { r }
#let cards = hand => {
  hand
    .zip(("Feather", "Scorpion", "Double Feather", "Double Scorpion", "+2"))
    .filter(p => p.at(0) > 0)
    .map(p => str(p.at(0)) + " " + p.at(1))
    .join(", ")
}
#let quest-card(q, place, here) = block(
  width: 100%,
  height: 1.72in,
  inset: 6pt,
  radius: 3pt,
  stroke: hairline,
)[
  #text(weight: "bold")[#place] #h(1fr) #small(here.join(", "))
  #v(-4pt)
  #if q == none { small[No Quest] } else [
    #text(size: 10pt)[*#q.name* #small[adds #q.extra#if q.arrows [, in order]]]
    #v(-3pt)
    #set text(size: 8.5pt)
    #table(
      columns: (1.3fr, 1fr, 1fr),
      inset: 2.5pt,
      stroke: (x, y) => (bottom: hairline),
      small[slot], small[Feather], small[Scorpion],
      ..q
        .slots
        .map(s => (
          [#need(s.at("req", default: none))#if (
              s.at("side", default: none) == "f"
            ) [, left] else if s.at("side", default: none) == "s" [, right]],
          effect(s.f),
          effect(s.s),
        ))
        .flatten(),
    )
  ]
]
#let board-page(b, title, tag) = [
  #pagebreak()
  #heading(level: 1, title) #tag
  #small[Names beside a region are the Demis standing there. None is on a Quest. The Quests were read from review photos, so if your card differs, trust the card and note it. #sym.arrow.r `docs/scans-needed.md`]
  #let at = r => (
    data
      .demis
      .enumerate()
      .filter(d => b.loc.at(d.at(0)) == r)
      .map(d => (
        d.at(1)
      ))
  )
  #grid(
    columns: (1fr, 1fr, 1fr),
    gutter: 6pt,
    ..range(6).map(r => quest-card(b.quests.at(r), data.places.at(r), at(r))),
  )
  #let who = r => if at(r).len() == 0 { [nobody] } else { at(r).join(", ") }
  *City:* #who(6). #h(6pt) *Abyss:* #who(7). #h(6pt) *Pools:* #who(8).

  *City card:* #b.city, no slot covered (#b.citySlots.map(effect).join([ · ])). #h(6pt) *Age card:* #b.ageCard. #h(6pt) *First player:* #seats.at(b.first).

  == Renown, front of each space first

  #let levels = b.renown.dedup().sorted().rev()
  #table(
    columns: levels.dedup().len(),
    align: center,
    ..levels.dedup().map(l => [*#l*]),
    ..levels
      .dedup()
      .map(l => (
        b
          .order
          .filter(d => b.renown.at(d) == l)
          .map(d => data.demis.at(d))
          .join(linebreak())
      )),
  )

  == Hands

  #small[Alone: use these, all open. With a group: skip this table, deal Demi cards at random, and give everyone #{ calc.max(..b.hands.map(h => h.sum())) } Fate cards.]
  #table(
    columns: (auto, auto, 1fr),
    [*Seat*], [*Demi*], [*Fate cards*],
    ..range(b.players)
      .map(p => (
        [#seats.at(p)],
        [#data.demis.at(b.owner.at(p)), #data.colors.at(b.owner.at(p))],
        [#cards(b.hands.at(p))],
      ))
      .flatten(),
  )
]
#let run-page(b, age) = [
  #pagebreak()
  #heading(level: 1)[Age #age, #b.players players: what happened]
  #if (
    b.players == 4
  ) [*Before you start, everyone writes who will win:* #h(8pt) #write-in(2.6in)]
  #let play = (name, rule) => block(breakable: false, above: 12pt)[
    == #name #h(8pt) #text(weight: "regular", size: 11pt, rule)
    #table(
      columns: (1fr, 1fr, 1fr, 1fr, 1fr, 1.6fr),
      rows: (auto, 0.5in),
      align: center + horizon,
      [*Start*],
      [*First Rest*],
      [*Age ends*],
      [*Turns*],
      [*Smites*],
      [*Renown, #seats.slice(0, b.players).join(" / ")*],
      ..range(6).map(_ => []),
    )
  ]
  #play([First play], [as printed])
  #play(
    [Replay],
    [reset, then add one: #h(4pt) #tick Hadria #h(6pt) #tick Servants #h(6pt) #tick cheap powers #h(6pt) #tick Rivals],
  )
  #box-for([Which God Power was worth its cards? Which never was?], 1.35in)
  #box-for([What did the change do to the moves people made?], 1.35in)
  #box-for([Slowest part, and any "obviously" or "wait, what?"], 1.35in)
]
#let find = n => data.boards.find(b => b.players == n)

#board-page(find(3), [6. Three players, start of Age II], [#metadata(
  "",
) <board3>])
#run-page(find(3), [II])
#board-page(find(4), [6. Four players, start of Age III], [#metadata(
  "",
) <board4>])
#run-page(find(4), [III])

#pagebreak()
= 7 and 8. Short game or full game <game>

Date #write-in(1.2in) #h(6pt) Players #write-in(0.6in) #h(6pt) New to it #write-in(0.6in) #h(6pt) Rules in play #write-in(2in)

#small[Start a stopwatch as the teach begins. Targets assume a 15 minute teach, then four players at a minute a turn, 20 minutes an Age.]

#table(
  columns: (auto, auto, 1fr, 1fr, 0.8fr, 0.8fr, 0.8fr, 2fr),
  rows: (auto, ..range(4).map(_ => 0.62in)),
  align: center + horizon,
  [*Age*],
  [*Target*],
  [*First Rest*],
  [*Age ends*],
  [*Quests left*],
  [*Smites*],
  [*God Powers*],
  [*In front, and whose do we think it is?*],
  [Teach], [0:15], ..range(6).map(_ => []),
  [I], [0:35], ..range(6).map(_ => []),
  [II], [0:55], ..range(6).map(_ => []),
  [III], [1:15], ..range(6).map(_ => []),
)

== Just before the reveal

Everyone writes a guess for every other player. #small[If nearly every guess is right, people aren't hiding, and Hadria is the first thing to try.]

Right #write-in(0.6in) #h(4pt) of #write-in(0.6in) #h(12pt) Winner's Renown #write-in(0.6in) #h(12pt) Gap to second #write-in(0.6in)

#box-for([When did you know who would win?], 0.75in)
#box-for([Best moment, and worst moment], 0.95in)
#box-for(
  [Would the table play this version again? What one thing would they change?],
  0.95in,
)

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

= Notes <notes>
#dots(6.4in)
