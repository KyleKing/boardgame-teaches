// One evening, three players, read from an iPad. Everything is official except
// the round 8 stop. Pages are 3:4, so one page fills the screen.
#import "../../template/teach.typ": accent, hairline, muted
#import "art/art.typ": castle, crown, figure-of
#import "art/panels.typ": battle-loop, moves-map, moves-rulings

#let pages = (
  ([Start], <start>),
  ([Setup], <setup>),
  ([Teach], <teach>),
  ([Orders], <orders>),
  ([Battle], <battle>),
  ([Moves], <moves>),
  ([Rulings], <rulings>),
  ([Score], <score>),
)

#set document(title: "Risk: Europe tonight, 3 players")
#set page(
  width: 6in,
  height: 8in,
  margin: (x: 0.4in, top: 0.35in, bottom: 0.55in),
  footer: {
    set text(size: 10pt)
    grid(
      columns: (1fr,) * pages.len(),
      ..pages.map(((name, to)) => link(to, box(
        width: 100%,
        inset: (y: 5pt),
        stroke: (top: hairline),
        align(center, name),
      )))
    )
  },
)
#set text(font: "Libertinus Serif", size: 12.5pt)
#set par(justify: false, leading: 0.55em)
#set enum(spacing: 0.75em)
#set list(spacing: 0.6em)
#set table(
  stroke: (x, y) => if y > 0 { (top: hairline) },
  inset: (
    x: 4pt,
    y: 5pt,
  ),
)
#show heading.where(level: 1): it => block(below: 8pt, {
  text(size: 19pt, it.body)
  v(-6pt)
  line(length: 100%, stroke: hairline)
})
#show heading.where(level: 2): it => block(above: 13pt, below: 7pt, text(
  size: 13pt,
  it.body,
))
#let next(body) = pagebreak(weak: true) + body
#let card(body, weight: 0.6pt) = block(
  width: 100%,
  inset: 10pt,
  radius: 4pt,
  stroke: weight + accent,
  body,
)
#let say(body) = block(
  inset: (left: 10pt, y: 2pt),
  stroke: (left: 1.5pt + accent),
  text(style: "italic")["#body"],
)
#let small = text.with(size: 10pt, fill: muted)

= Risk: Europe tonight <start>
#small[Three players and one mercenary army. Official rules with one safety net.]

#card(weight: 1.4pt)[
  #text(size: 16pt)[*Hold 8 crowns at the end of a round to win.*]

  Three ways to get one:
  + *Claim* an empty city, and collect its tax value in coins right away
  + *Take* someone's city in battle
  + *Buy* a crown card for 10 coins, one a round
]

#card[
  *Our one change °.* If nobody has 8 after round 8, stop there. *Most crowns wins.* Ties go to most territories, then most coins. The First Player Marker counts as 10 coins. The mercenaries can't win.
]

== One round

#let step(n, name, what) = box(
  width: 100%,
  height: 62pt,
  inset: 6pt,
  radius: 4pt,
  stroke: 0.6pt + accent,
  align(center + horizon)[*#n · #name* \ #text(size: 10pt, what)],
)
#grid(
  columns: (1fr,) * 5,
  gutter: 5pt,
  step(1, [Plan], [2 cards down, secret]),
  step(2, [Bid], [for the mercenaries]),
  step(3, [Orders], [all top cards, then all bottom]),
  step(4, [Battles], [marker holder picks the order]),
  step(5, [Count], [8 crowns wins]),
)

== The mercenaries' turn

Bid in secret once your cards are down. Ties roll off. The winning bid goes to the mercenary army, and the losers keep theirs. On its turn, the winner flips its top card and plays it with *its* coins and units. Reshuffle when the deck runs out.

== Say this before you start

#say[Ten coins buys a crown nobody can take back. If nobody buys them, this game drags.]

#small[° A house rule. In simulated games where everyone bought crown cards, most ended in round 5 to 8. Tap a name below to jump to that page.]

#next[= Setup, three players <setup>]

*Reserve:* put crowns, crown cards, castles, coins, and dice beside the board.

== The mercenaries first
+ Pick the spare army. Draw *2 city bonus tiles* at random
+ In each of those cities: *1 crown and 10 footmen*. The castle goes in the first city drawn
+ Give the army *5 coins plus the tax values* of both cities
+ Shuffle its 8 order cards, face down

== Then the three of you
+ Each take a color, war banner, reminder card, 8 order cards, *5 coins, and 1 castle*
+ *Bid to go first.* Hide coins in your fist and reveal together. Highest pays the reserve and takes the First Player Marker. Everyone else keeps their coins. Ties roll off
+ Put the mercenary deck to the *right* of the first player. It keeps that seat all game
+ *Pick a gold-crown city,* in turn order. Place *1 crown, your castle, and 5 footmen,* split between the city and one neighboring non-city territory
+ *Pick a second gold-crown city,* in turn order again. Same again, but *no castle*
+ Take both bonus tiles and *collect both tax values* in coins
+ Set your war banner to your crowns: *2, or 3 with Rome*

#card[
  *Check before round 1.* Each player has 2 cities, 10 footmen, 1 castle, and usually 4 territories. All eight gold cities are taken. The smaller cities are still empty, and *those are the first crowns to run for.*
]

#next[= Teach it in five minutes <teach>]

+ #say[We're monarchs. Crowns win. Hold eight at the end of a round and it's over.]
+ #say[Each round you pick two of your eight cards and stack them face down. The top one happens first. You can't swap them.]
+ #say[Used cards are gone until you've played all eight, so after four rounds you get them all back.]
+ #say[Every card gives you a choice of two orders. Tax or spend. Expand or manoeuvre.]
+ #say[Expand is how you attack or claim. Manoeuvre moves you around land you already hold.]
+ #say[Attacks don't fight right away. All battles wait until everyone's cards are done.]
+ #say[Tax needs to go on top if you want to spend the money this round.]
+ #say[After we've all planned, we bid for the mercenaries. Whoever wins plays their cards this round.]

== Then do this
- Everyone reads their own eight cards. Answer questions
- Play round 1 for real, out loud
- *Leave battles until the first one happens,* then open the Battle page together

== Keep it moving
- One minute to pick cards
- Whoever isn't fighting can set up the dice for the next battle
- Check the clock after round 4. Crown cards are the quickest way to finish

#next[= Orders and prices <orders>]

#table(
  columns: (auto, 1fr),
  [*Tax*],
  [Pick a city. Collect its value, the value of every city linked to it, and 1 for each other linked territory. Disputed land pays nothing and breaks the link],

  [*Spend*],
  [Buy anything below. Units go in your cities and castle territories. A castle goes in any land you hold, one each. Nothing you buy goes in a dispute],

  [*Expand*],
  [Move into *one* neighbor that is empty or an enemy's. Leave 1 behind. Entering an enemy starts a dispute. An enemy castle needs a Siege Weapon],

  [*Split Expand*], [The same, into up to *two* neighbors],
  [*Manoeuvre*],
  [Move up to *2 steps* through your own land, to your own land or into your dispute. Leave 1 in a city or castle],
)

== Prices · one crown card a round, 8 in the game

#let price(icon, n, what) = box(
  width: 100%,
  inset: (y: 7pt),
  stroke: hairline,
  radius: 3pt,
  align(center)[#box(icon) \ #text(size: 17pt)[*#n*] \ #text(size: 10pt, what)],
)
#grid(
  columns: (1fr,) * 6,
  gutter: 4pt,
  price(figure-of("footman", size: 26pt), 1, [Footman]),
  price(figure-of("archer", size: 26pt), 2, [Archer]),
  price(figure-of("cavalry", size: 26pt), 3, [Cavalry]),
  price(figure-of("siege", size: 26pt), 10, [Siege]),
  price(castle(size: 26pt), 12, [Castle]),
  price(crown(size: 26pt), 10, [*Crown card*]),
)

== Bonus at the top of a card · before or after your order

#table(
  columns: (auto, 1fr),
  [*King Me*],
  [Take the First Player Marker. Whoever holds it after all cards starts next round],

  [*Fortify*],
  [Add 3 footmen to your city, or 4 to your castle territory. In a dispute, only if you're the defender],

  [*Siege Assault*],
  [The Siege Weapons in one territory hit one enemy neighbor by land. 2 dice each, 3 or more removes a unit, no reply. Not from or into a dispute],
)


#next[= Settle a battle <battle>]
#battle-loop()

#next[= Can I move there? <moves>]
#moves-map()

#next[= Rulings people miss <rulings>]
#moves-rulings()

#next[= Score and clock <score>]

#small[Write on this page. Crowns are counted after the last battle of each round.]

#table(
  columns: (auto, 1fr, 1fr, 1fr, 1fr, 1fr),
  align: center + horizon,
  inset: (x: 4pt, y: 8pt),
  stroke: hairline,
  [*Round*], [*Time*], [*Player 1*], [*Player 2*], [*Player 3*], [*Battles*],
  [Start], [], [], [], [], [],
  ..range(1, 9)
    .map(n => (
      if n == 4 {
        [4 · *cards back*]
      } else if n == 8 {
        [8 · *stop*]
      } else {
        [#n]
      },
      [],
      [],
      [],
      [],
      [],
    ))
    .flatten(),
)

== Ending the game
- *Two people tied at 8 or more:* most territories wins, then most coins. The First Player Marker counts as 10 coins
- *You lose your last city:* with a crown card you get one more round to retake one, and you can't tax. Without one you're out
- *Mercenaries lose their last city:* they're gone, and nobody bids for them again

== One minute at the end
#set par(leading: 1.4em)
Slowest part: cards / turns / battles #h(1fr) Would you play again? yes / no \
Change next time:

#v(1fr)
#text(
  size: 8pt,
  fill: muted,
)[Icons: game-icons.net, CC BY 3.0, by Lorc, Cathelineau, Skoll, and HeavenlyDog, changed]
