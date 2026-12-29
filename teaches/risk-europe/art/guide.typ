// The iPad guide, in two versions. free: false is the official game with a round 8
// stop. free: true is the house rules on trial. Pages are 3:4, so one fills the screen.
#import "../../../template/teach.typ": hairline, muted
#import "art.typ": badge, castle, crown, figure-of, hot
#import "panels.typ": (
  archers-map, assault-rows, battle-loop, moves-map, siege-row, start-cities,
  tax-map,
)

#let guide(free: false) = [
  #let pages = (
    ([Setup], <setup>),
    ([Teach], <teach>),
    ([Round], <round>),
    ..if free { (([Cities], <cities>),) },
    ([Coins], <coins>),
    ([Moves], <moves>),
    ([Bonuses], <bonuses>),
    ([Battle], <battle>),
    ([Score], <score>),
  )

  #set document(title: if free {
    "Risk: Europe with free cities"
  } else {
    "Risk: Europe, 3 players"
  })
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
          // The archers page belongs to the Battle tab.
          let shown = if free and to == <battle> {
            (to, <archers>)
          } else {
            (to,)
          }
          let open = shown.any(x => locate(x).page() == here().page())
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

  #if free [= Risk: Europe with free cities <setup>] else [= Risk: Europe for three players <setup>]

  == The host lays this out
  + Set out the reserve (crowns, crown cards, castles, coins, and dice)
  + Give each player an army, its war banner, reminder card, and 8 King's Orders cards, plus 5 coins and 1 castle
  #if free [
    + Shuffle the 8 order cards of a spare army into a face-down deck. That army guards the free cities

    With two players, everyone takes 2 castles for their first two cities, and the fourth army stays in the box.
  ] else [
    + The fourth army is the mercenaries. Draw 2 city bonus tiles at random, and put 1 crown and 10 footmen in each of those cities. The first one drawn also gets a castle
    + Give the mercenaries 5 coins plus the tax values of both cities, and shuffle their 8 cards into a face-down deck
  ]

  Now read the #link(<teach>)[*Teach page*] aloud, so everyone knows what a crown is for before they pick a city.

  #if free [== Everyone gets two cities, or three with two players] else [== Everyone picks two cities]
  + Bid to go first by hiding coins in your fist and revealing together. The highest bid goes to the reserve, and that player takes the First Player Marker. Everyone else keeps their coins. Ties roll off
  #if not free [
    + The mercenary deck goes to the right of the first player and stays there all game
  ]
  #if free [
    + In turn order, everyone picks one gold-crown city
    + Shuffle the bonus tiles of the gold-crown cities that are left. Deal everyone 1, or 2 with two players, and they get those cities too
  ] else [
    + In turn order, everyone picks a gold-crown city. Then go around again
  ]

  #start-cities(mixed: free)

  #enum(
    start: 4,
    [Take the bonus tile and the tax value in coins for each of your cities],
    [Set your war banner to your crowns. Rome counts as 2],
  )

  #if free [
    Put 3 footmen and 1 cavalry of the spare army in each gold-crown city nobody got. The black-crown cities start empty.
  ] else [
    Every other city is still empty, and the first to claim one gets a crown and its tax value in coins.
  ]

  #next[= Read this aloud <teach>]

  #[
    #set text(size: 13pt)
    #set par(spacing: 0.95em)
    #if free [
      *We're rival monarchs, and whoever has nine crowns at the end of a round wins.* With two of us it's eleven. If nobody's got there by the end of round six, we stop and most crowns wins.
    ] else [
      *We're rival monarchs, and whoever has eight crowns at the end of a round wins.* If nobody's got there by the end of round eight, we stop and most crowns wins.
    ]

    Most crowns come from cities. You can claim an empty one or fight somebody for theirs. You can also buy a crown card for ten coins, and nobody can ever take that away from you. #if free [If you take a city from one of us in battle, you also keep an extra crown for good, up to one a round.] else [The game drags if nobody buys those.]

    We all have the same eight order cards. Each round you pick two in secret and stack them face down. We go around playing the top cards, then go around again for the bottom ones. #if free [After that, those two are gone until we take our cards back after round three.] else [After that, those two are gone until you've used all eight.]

    Every card has two orders on it, and you do one of them. Some are tax or spend, and the rest are expand or manoeuvre. Expand is how you attack or claim new land. Manoeuvre moves your army around land you already have.

    You can't swap your cards once they're down, so if you want to tax and then spend that money, tax has to be on top.

    When you attack someone, you just move in and wait. We fight all the battles at the end of the round.

    #if free [
      That extra army guards the cities nobody owns. We turn over its card before we pick ours, so you'll see a raid on the leader coming.
    ] else [
      That extra army is the mercenaries. After we've picked our cards we bid for them, and whoever wins plays for them that round.
    ]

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
    ..if free {
      step(
        1,
        [Turn over the free cities' card],
        [Everyone sees it before picking. You do it in step 5.],
      )
    },
    ..step(
      if free { 2 } else { 1 },
      [Pick two cards],
      [Stack them face down, with the one you want to play first on top.],
    ),
    ..if not free {
      step(
        2,
        [Bid for the mercenaries],
        [Hide coins in your fist and reveal together. The winner pays the mercenaries. Everyone else keeps their coins. Ties roll off.],
      )
    },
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
    ..if free {
      step(
        5,
        [Do the free cities' card],
        [Look it up on the #link(<cities>)[*Cities page*].],
      )
    },
    ..step(
      if free { 6 } else { 5 },
      [Fight the battles],
      [Whoever has the marker now picks what order to fight them in. Move your war banners if a city changes hands. #if free [Taking a player's city earns a #link(<cities>)[*permanent crown*].]],
    ),
    ..step(
      if free { 7 } else { 6 },
      [Count crowns],
      if free [Nine or more wins, or eleven with two players. If nobody has that many, go again. After round 3, everyone takes all eight cards back.] else [Eight or more wins. If nobody has that many, go again. After round 4, everyone takes their eight cards back.],
    ),
  )

  #if not free [
    == The mercenaries' turn
    Whoever won the bid turns over the top card of the mercenary deck and plays it, using the mercenaries' own coins and units. Shuffle the deck again when it runs out. The mercenaries can't win the game.
  ]

  == How the game ends
  - If two players tie for the most crowns, most territories wins, then most coins. The First Player Marker counts as 10 coins
  #if free [
    - If nobody has won after round 6, stop there. Most crowns wins, with the same tie-break
  ] else [
    - If nobody has 8 after round 8, stop there. Most crowns wins, with the same tie-break. This is our only house rule
  ]
  - If you have no cities at the end of a round, you're out, unless you own a crown card#if free [ or a permanent crown]. Then you get one more round to take a city back, but you can't tax until you do
  #if not free [
    - If the mercenaries lose their last city, they're out and the bidding stops
  ]

  #if free [
    #next[= Free cities <cities>]

    A free city is one that no player owns. The spare army guards it but never taxes, buys, or scores. Its order cards work like this:

    #table(
      columns: (96pt, 1fr),
      [*Tax or Spend*], [Every free city gets 2 footmen, up to 4 units in all],

      [*Fortify*], [Every free city under 4 units gets 1 cavalry],
      [*Split Expand* or \ *Siege Assault*],
      [The free cities raid whoever has the most crowns. If they can't, use the first line],
    )

    Empty cities count as free cities, so they fill up too. Skip any city with a battle in it.

    == How a raid works
    + Find the player with the most crowns. If it's tied, most coins
    + Look for guards next to that player's land. All but 1 of them move, and only if the movers outnumber the units there
    + They can't raid a castle or a territory that already has a battle
    + If several could go, send the biggest army. Then prefer a city, then the weakest target
    + Fight it with the other battles. A player who isn't in it rolls for the guards, who lose footmen first

    Only one army raids. At most 3 units can come, so 3 of yours next to a free city keeps it away.

    == Taking a free city
    - If it's empty, move in and claim it as usual. If it's guarded, fight for it at the end of the round
    - Either way, you get a crown, its tax value, and any bonus tile
    - If raiders take your city, its crown and tile go back to the reserve

    == Taking a player's city
    Win it in battle and you also gain a permanent crown, up to one a round. Move your war banner 1 extra space, and keep one of their spare footmen in front of you to mark it. Nobody can take it back.
  ]

  #next[= Tax and spend <coins>]

  == Tax
  Pick one of your cities. Collect its tax value, the tax value of every city connected to it, and 1 coin for each other connected territory. Touching land and dashed sea lines connect.

  #tax-map()

  A disputed territory has a battle waiting. It pays nothing and breaks the connection, so here you'd choose which side to tax.

  When you claim an empty city, put a crown on it from the reserve and collect its tax value right away. #if free [Beating guards pays too. Beating a player doesn't.] else [Taking a city in battle gets you its crown but no coins.]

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
      if free [#assault-rows()
        Roll for all the Siege Weapons or all the archers in one of your territories against one enemy neighbor. That player picks which units to lose. You can't do this across the sea, from a dispute, or into one] else [#siege-row()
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
  #battle-loop(free: free)

  #if free [
    #next[= Archers next door <archers>]

    Your archers can roll in a battle from a territory of yours that touches it. A dashed sea line counts as touching.

    #archers-map()

    == Who can roll
    - Up to 1 archer next door for each of your units in the battle. Count again each time you reach rank 2
    - They roll like any other archer, 1 die each and 5 or more to hit
    - Each archer helps in one battle a round, and can't help if their own territory has a battle in it
    - At least 1 unit in their territory stays out of it

    == Who takes the hits
    - When you take a hit in any rank, you can lose an archer who's helping in place of a unit in the battle
    - Archers next door don't count in the General Attack

    == When it ends
    - The battle ends once a side has no units in the battle itself, even if it has archers next door
    - Archers next door don't move in if you win
    - Archers who fired in a Siege Assault can still help in a battle
  ]

  #next[= Score <score>]

  Names go across the top. Count crowns after each round's last battle.

  #let round(n, note) = [#n \ #text(size: 10pt, fill: muted, note)]
  #table(
    columns: (70pt, 1fr, 1fr, 1fr, 1fr, 1fr),
    rows: if free { 27pt } else { 30pt },
    align: center + horizon,
    inset: 3pt,
    stroke: hairline,
    [Round], [Time], [], [], [], [Battles],
    ..(
      [Start],
      ..range(1, if free { 7 } else { 9 }).map(n => {
        if n == (if free { 3 } else { 4 }) {
          round(n, [take cards back])
        } else if n == (if free { 6 } else { 8 }) {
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
    ..if free {
      (
        [Did the raids matter?],
        [yes #h(14pt) no],
        [Were battles still tense?],
        [yes #h(14pt) no],
        [Was anyone left alone?],
        [yes #h(14pt) no],
      )
    },
    [What would you change?],
  )

  #if free [
    == What we changed
    The free cities, permanent crowns, dealt cities, mixed starting armies, archers next door, and rolling 5 dice against 3 are house rules nobody has tried yet. So are archers in a Siege Assault, taking cards back after round 3, racing to 9 or 11, and stopping after round 6. The rest is official.
  ]

  #v(1fr)
  #text(
    size: 8pt,
    fill: muted,
  )[Icons: game-icons.net, CC BY 3.0, by Lorc, Cathelineau, Skoll, and HeavenlyDog, changed]
]
