// The iPad guide to the official game, with a round 8 stop. Pages are 3:4, so one
// fills the screen. The house rules on trial are in booklet.typ.
#import "../../../template/teach.typ": hairline, muted
#import "art.typ": badge, castle, crown, figure-of, hot
#import "panels.typ": battle-loop, moves-map, siege-row, start-cities, tax-map

#let guide = [
  #let pages = (
    ([Setup], <setup>),
    ([Teach], <teach>),
    ([Round], <round>),

    ([Coins], <coins>),
    ([Moves], <moves>),
    ([Bonuses], <bonuses>),
    ([Battle], <battle>),
    ([Score], <score>),
  )

  #set document(title: "Risk: Europe, 3 players")
  #set page(
    width: 6in,
    height: 8in,
    margin: (x: 0.4in, top: 0.32in, bottom: 0.55in),
    // The tab for the open page is red and bold.
    footer: context {
      set text(size: 10.5pt)
      grid(
        columns: (1fr,) * pages.len(),
        ..pages.map(((name, to)) => {
          let open = locate(to).page() == here().page()
          link(to, box(
            width: 100%,
            inset: (y: 6pt),
            stroke: (top: if open { 2pt + hot } else { hairline }),
            align(center, if open {
              text(fill: hot, strong(name))
            } else {
              name
            }),
          ))
        })
      )
    },
  )
  #set text(font: "Libertinus Serif", size: 12.5pt)
  #set par(justify: false, leading: 0.55em, spacing: 0.85em)
  #set enum(spacing: 0.75em)
  #set list(spacing: 0.65em)
  #set table(
    stroke: (x, y) => if y > 0 { (top: hairline) },
    inset: (x, y) => (left: if x == 0 { 0pt } else { 8pt }, right: 0pt, y: 5pt),
  )
  #show heading.where(level: 1): it => block(below: 15pt, text(
    size: 20pt,
    it.body,
  ))
  #show heading.where(level: 2): it => block(above: 15pt, below: 7pt, text(
    size: 14pt,
    it.body,
  ))
  #let next(body) = pagebreak(weak: true) + body

  = Risk: Europe for three players <setup>

  == The host lays this out
  + Set out the reserve (crowns, crown cards, castles, coins, and dice)
  + Give each player an army, its war banner, reminder card, and 8 King's Orders cards, plus 5 coins and 1 castle
  + The fourth army is the mercenaries. Draw 2 city bonus tiles at random, and put 1 crown and 10 footmen in each of those cities. The first one drawn also gets a castle
  + Give the mercenaries 5 coins plus the tax values of both cities, and shuffle their 8 cards into a face-down deck

  Now read the #link(<teach>)[*Teach page*] aloud, so everyone knows what a crown is for before they pick a city.

  == Everyone picks two cities
  + Bid to go first by hiding coins in your fist and revealing together. The highest bid goes to the reserve, and that player takes the First Player Marker. Everyone else keeps their coins. Ties roll off
  + The mercenary deck goes to the right of the first player and stays there all game
  + In turn order, everyone picks a gold-crown city. Then go around again

  #start-cities()

  #enum(
    start: 4,
    [Take the bonus tile and the tax value in coins for each of your cities],
    [Set your war banner to your crowns. Rome counts as 2],
  )

  Every other city is still empty, and the first to claim one gets a crown and its tax value in coins.

  #next[= Read this aloud <teach>]

  #[
    #set text(size: 13pt)
    #set par(spacing: 0.95em)
    *We're rival monarchs, and whoever has eight crowns at the end of a round wins.* If nobody's got there by the end of round eight, we stop and most crowns wins.

    Most crowns come from cities. You can claim an empty one or fight somebody for theirs. You can also buy a crown card for ten coins, and nobody can ever take that away from you. The game drags if nobody buys those.

    We all have the same eight order cards. Each round you pick two in secret and stack them face down. We go around playing the top cards, then go around again for the bottom ones. After that, those two are gone until you've used all eight.

    Every card has two orders on it, and you do one of them. Some are tax or spend, and the rest are expand or manoeuvre. Expand is how you attack or claim new land. Manoeuvre moves your army around land you already have.

    You can't swap your cards once they're down, so if you want to tax and then spend that money, tax has to be on top.

    When you attack someone, you just move in and wait. We fight all the battles at the end of the round.

    That extra army is the mercenaries. After we've picked our cards we bid for them, and whoever wins plays for them that round.

    Look through your cards and ask me about anything that isn't clear.
  ]

  == After you've read it
  - Pick cities, and use the #link(<bonuses>)[*Bonuses page*] to see what each one gives you
  - Play round 1 for real and talk through each card
  - Don't explain battles until you have one, then open the #link(<battle>)[*Battle page*]
  - Our first game took about 24 minutes a round, so agree on a last round

  #next[= One round <round>]

  #let step(n, name, what) = (
    badge(n, size: 24pt),
    [#text(size: 14pt, strong(name)) \ #what],
  )
  #grid(
    columns: (24pt, 1fr),
    column-gutter: 12pt,
    row-gutter: 11pt,

    ..step(
      1,
      [Pick two cards],
      [Stack them face down, with the one you want to play first on top.],
    ),
    ..step(
      2,
      [Bid for the mercenaries],
      [Hide coins in your fist and reveal together. The winner pays the mercenaries. Everyone else keeps their coins. Ties roll off.],
    ),
    ..step(
      3,
      [Play the top cards],
      [Whoever has the First Player Marker starts, then go clockwise. Do one of the two orders, plus the bonus if your card has one.],
    ),
    ..step(
      4,
      [Play the bottom cards],
      [Go around in the same order, even if the marker has moved.],
    ),

    ..step(
      5,
      [Fight the battles],
      [Whoever has the marker now picks what order to fight them in. Move your war banners if a city changes hands. ],
    ),
    ..step(
      6,
      [Count crowns],
      [Eight or more wins. If nobody has that many, go again. After round 4, everyone takes their eight cards back.],
    ),
  )

  == The mercenaries' turn
  Whoever won the bid turns over the top card of the mercenary deck and plays it, using the mercenaries' own coins and units. Shuffle the deck again when it runs out. The mercenaries can't win the game.

  == How the game ends
  - If two players tie for the most crowns, most territories wins, then most coins. The First Player Marker counts as 10 coins
  - If nobody has 8 after round 8, stop there. Most crowns wins, with the same tie-break. This is our only house rule
  - If you have no cities at the end of a round, you're out, unless you own a crown card. Then you get one more round to take a city back, but you can't tax until you do
  - If the mercenaries lose their last city, they're out and the bidding stops

  #next[= Tax and spend <coins>]

  == Tax
  Pick one of your cities. Collect its tax value, the tax value of every city connected to it, and 1 coin for each other connected territory. Touching land and dashed sea lines connect.

  #tax-map()

  A disputed territory has a battle waiting. It pays nothing and breaks the connection, so here you'd choose which side to tax.

  When you claim an empty city, put a crown on it from the reserve and collect its tax value right away. Taking a city in battle gets you its crown but no coins.

  == Spend
  Buy as much as you can afford.
  #let price(icon, n, what) = align(center)[
    #box(icon) \
    #text(size: 19pt, strong(str(n))) \
    #text(size: 11.5pt, what)
  ]
  #grid(
    columns: (1fr, 1fr, 1fr, 1.3fr, 1.2fr, 1fr),
    price(figure-of("footman", size: 30pt), 1, [Footman]),
    price(figure-of("archer", size: 30pt), 2, [Archer]),
    price(figure-of("cavalry", size: 30pt), 3, [Cavalry]),
    price(figure-of("siege", size: 30pt), 10, [Siege Weapon]),
    price(crown(size: 30pt), 10, [Crown card]),
    price(castle(size: 30pt), 12, [Castle]),
  )
  #v(4pt)
  - New units go in your cities and castle territories
  - A castle can go in any territory you control, one per territory
  - Nothing you buy can go into a dispute
  - You can only buy one crown card a round. There are 8, and yours stay in front of you
  - Units can stand anywhere in their territory. If they don't fit, leave one there, stand the rest beside the board, and run a string between them

  #next[= Can I move there? <moves>]
  #moves-map()

  #next[= Bonuses <bonuses>]

  == At the top of your card
  You get this as well as your order, before it or after it.

  #[
    #set text(size: 12pt)
    #set table(inset: (x, y) => (
      left: if x == 0 { 0pt } else { 8pt },
      right: 0pt,
      y: 5pt,
    ))
    #table(
      columns: (82pt, 1fr),
      [*King Me*],
      [Take the First Player Marker. If nobody takes it from you, you pick the order of battles and start the next round],

      [*Fortify*],
      [Add 3 footmen to one of your cities, or 4 to one of your castle territories. In a dispute, only the defender can],

      [*Siege Assault*],
      [#siege-row()
        Roll for all the Siege Weapons in one of your territories against one enemy neighbor. That player doesn't roll, but picks which units to lose. You can't do this across the sea, from a dispute, or into one],
    )

    == On your city bonus tiles
    #text(
      size: 12.5pt,
    )[A tile you win during the game works from your next turn.]

    #table(
      columns: (82pt, 1fr),
      [*London*], [2 free archers in London each time you collect its tax],
      [*Paris*],
      [1 free cavalry and 1 free footman in Paris each time you collect its tax],

      [*Madrid*], [4 free footmen in Madrid each time you collect its tax],
      [*Stockholm*],
      [4 coins each time you attack and win the battle (a Siege Assault doesn't count)],

      [*Berlin*],
      [Castles cost you 9. After an Expand or Split Expand, you can Manoeuvre once the rest of your card is done],

      [*Constantinople*], [4 free footmen with each Siege Weapon you buy],
      [*Kiev*],
      [New units can go in any territory of yours connected to Kiev, unless it's in dispute],

      [*Rome*], [Counts as 2 crowns],
    )
  ]

  #next[= Fight a battle <battle>]
  #battle-loop()

  #next[= Score <score>]

  Names go across the top. Count crowns after each round's last battle.

  #let round(n, note) = [#n \ #text(size: 10pt, fill: muted, note)]
  #table(
    columns: (70pt, 1fr, 1fr, 1fr, 1fr, 1fr),
    rows: 30pt,
    align: center + horizon,
    inset: 3pt,
    stroke: hairline,
    [Round], [Time], [], [], [], [Battles],
    ..(
      [Start],
      ..range(1, 9).map(n => {
        if n == 4 {
          round(n, [take cards back])
        } else if n == 8 {
          round(n, [last round])
        } else [#n]
      }),
    )
      .map(n => (n, [], [], [], [], []))
      .flatten(),
  )

  == Before everyone leaves
  #grid(
    columns: (165pt, auto),
    row-gutter: 11pt,
    [What was the slowest part?], [cards #h(14pt) turns #h(14pt) battles],
    [Would you play it again?], [yes #h(14pt) no],

    [What would you change?],
  )

  #v(1fr)
  #text(
    size: 8pt,
    fill: muted,
  )[Icons: game-icons.net, CC BY 3.0, by Lorc, Cathelineau, Skoll, and HeavenlyDog, changed]
]
