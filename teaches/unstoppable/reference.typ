// outputs: ipad
#import "art/draw.typ": *

#set page(
  width: 6in,
  height: 8in,
  margin: (x: 0.4in, top: 0.35in, bottom: 0.45in),
  footer: context {
    set text(size: 8.5pt, fill: quiet)
    [Unstoppable, two players against the Harbinger]
    h(1fr)
    counter(page).display()
  },
)
#set text(font: "Libertinus Serif", size: 11pt)
#set par(justify: false, leading: 0.5em, spacing: 0.75em)
#set list(spacing: 0.6em)
#set enum(spacing: 0.6em)
#set table(stroke: none, inset: (x: 4pt, y: 3.5pt))
#show heading.where(level: 1): it => {
  pagebreak(weak: true)
  block(below: 9pt, text(size: 18pt, it.body))
}
#show heading.where(level: 2): it => block(
  above: 13pt,
  below: 7pt,
  sticky: true,
  text(size: 12.5pt, it.body),
)
#let small(body) = text(size: 9pt, fill: quiet, body)
#let ours(body) = small[° #body]

= Setup

#block(height: 100pt, width: 100%, {
  at(0pt, 0pt, small[In the middle, shared])
  at(0pt, 14pt, node(66pt, 38pt, [Threat deck], [enemies hidden]))
  for n in range(1, 7) {
    at(76pt + (n - 1) * 36pt, 14pt, node(
      32pt,
      38pt,
      [#n],
      if n == 1 [discs],
    ))
  }
  at(0pt, 58pt, node(66pt, 38pt, [Upgrades], [face down]))
  at(76pt, 58pt, node(212pt, 38pt, [Market], [6 upgrades, face up]))
  at(300pt, 14pt, node(
    74pt,
    82pt,
    [Harbinger],
    [marker on the first 0, boss deck beside it],
  ))
})

Shuffle each of the six core decks and leave them face up. Turn the Harbinger mat over and build the boss deck and the threat deck the way its back says.

== Then each of you deals from your own 10 cards

#block(height: 158pt, width: 100%, {
  at(0pt, 40pt, node(
    74pt,
    66pt,
    [10 cards],
    [shuffled, enemy side up],
    fill: faint,
  ))
  arrow((74pt, 60pt), (112pt, 22pt))
  arrow((74pt, 73pt), (112pt, 73pt))
  arrow((74pt, 86pt), (112pt, 126pt))
  at(112pt, 0pt, node(86pt, 44pt, [#num(1) 3 to hand], [friendly side]))
  at(112pt, 51pt, node(86pt, 44pt, [#num(2) 3 threats], [enemy side, in front]))
  at(112pt, 104pt, node(86pt, 44pt, [4 left], [your draw deck]))
  at(220pt, 104pt, node(
    64pt,
    44pt,
    [#num(3) add 2],
    [Order cards],
    fill: rgb("#fbe3e3"),
  ))
  at(306pt, 104pt, node(68pt, 44pt, [6 cards], [shuffle again]))
  arrow((198pt, 126pt), (220pt, 126pt))
  arrow((284pt, 126pt), (306pt, 126pt))
  at(212pt, 3pt, box(
    width: 162pt,
    small[Your 10 are 6 Strikes, 1 Spare Credits, and the 3 cards named on your portrait],
  ))
  at(212pt, 50pt, box(
    width: 162pt,
    small[#kw("Fast") doesn't count toward the 3. Add another threat for it, and also move it out if it is left on top of your deck],
  ))
})

The order matters. The Order cards go in last, so you never start with one in hand or in front of you.

Each mat starts at #ic("health", n: 10) and #ic("armor", n: 0) with #ic("credit", n: 3). Stack your two level discs on core deck 1.

#ours[The mat has no two-player note, so 2 Order cards _each_ is our reading. The rulebook says boss setup doesn't change for two, and that each player sets up alone.]

*You win* by dealing the Harbinger #ic("boss") 24 between you. *You both lose* if either of you reaches 0 health, or when round 14 ends.

= A round for two

#table(
  columns: (66pt, 1fr),
  row-gutter: 2pt,
  [*Upkeep*], [Each take 3 #ic("action"). Stand your allies back up],
  [*Draft*],
  [Each turn up 2 cards from the core deck under your own small disc. Talk it over, then take one each, one from each pair. Put the others on the bottom. Slide yours into the top sleeve of the threat deck without looking at the enemy, and take it into your hand. The small disc then drops back onto the big one],

  [*Main*],
  [Play cards, turn allies, and buy upgrades, in any order and as often as you can pay. Take turns however you like, but finish one action before the next begins],

  [*Threats*],
  [Every threat in front of you deals its attack to you. Armor goes first, then health. The card on top of your deck doesn't attack],

  [*Cleanup*],
  [Discard the tactics you played. Lose leftover #ic("action") and #ic("armor"). Refill to 3 threats each. The danger marker moves 1 space in total],
)

You do every phase at the same time. Only Main is optional.

== When you kill something on your partner's side

#block(height: 116pt, width: 100%, {
  at(0pt, 24pt, node(74pt, 62pt, [You], [land the last hit]))
  arrow((74pt, 55pt), (118pt, 55pt))
  at(118pt, 24pt, threat(
    "Backalley Blademaster",
    ic("damage", n: 2, size: 18pt),
    tag: kw("Rage"),
    bonus: ic("credit", n: 1, size: 12pt),
    w: 112pt,
  ))
  at(118pt, 4pt, small[in front of your partner])
  arrow((230pt, 42pt), (262pt, 27pt))
  arrow((230pt, 68pt), (262pt, 87pt))
  at(262pt, 4pt, node(112pt, 46pt, [The card], [goes to your partner's hand]))
  at(262pt, 64pt, node(
    112pt,
    46pt,
    [The bonus],
    [goes to you],
  ))
})

A kill on their side draws them a card, so do it while they still have #ic("action") to use it.

- Either of you can hit any threat, including the top card of either deck
- #kw("Taunt") only protects its own side. If yours is stuck behind one, hit theirs
- Health, armor, credits, and #ic("action") are your own unless a card says otherwise
- You level up separately. Boss damage and the danger marker are shared

#small[Playing alone: turn up 3 cards in the draft and keep 1, from your deck or any lower one. The Harbinger takes 12.]

= Where cards go

#block(height: 262pt, width: 100%, {
  let (w, h) = (104pt, 52pt)
  at(0pt, 0pt, node(w, h, [Draft], [core card + unseen threat]))
  at(135pt, 0pt, node(
    w,
    h,
    [Your hand],
    [no limit, nothing discarded at round's end],
    fill: rgb("#fff3cf"),
  ))
  at(270pt, 0pt, node(w, h, [3 threats], [in front of you], fill: faint))
  arrow((104pt, 26pt), (135pt, 26pt))
  arrow((270pt, 26pt), (239pt, 26pt), paint: orange)
  at(241pt, 6pt, text(size: 9pt, weight: "bold", fill: orange)[kill])

  at(270pt, 100pt, node(
    w,
    h,
    [Draw deck],
    [enemies up. The top one can be killed too],
    fill: faint,
  ))
  arrow((322pt, 100pt), (322pt, 52pt))
  at(327pt, 68pt, small[Cleanup])

  arrow((187pt, 52pt), (187pt, 100pt))
  at(192pt, 60pt, box(
    width: 72pt,
    small[play it, pay #ic("action", size: 11pt)],
  ))
  at(135pt, 100pt, box(width: w, height: 70pt, {
    at(0pt, 0pt, node(
      50pt,
      70pt,
      [Tactic],
      [until Cleanup],
      fill: rgb("#fdeebb"),
    ))
    at(54pt, 0pt, node(
      50pt,
      70pt,
      [Ally],
      [until you level up],
      fill: rgb("#d5e6f5"),
    ))
  }))
  arrow((160pt, 170pt), (160pt, 208pt))
  arrow((214pt, 170pt), (214pt, 208pt))
  at(135pt, 208pt, node(
    w,
    h,
    [Discard],
    [out of reach until you level up],
    fill: faint,
  ))
  arrow((239pt, 234pt), (322pt, 234pt), (322pt, 152pt))
  at(247pt, 238pt, small[level up, shuffle])

  at(0pt, 100pt, node(
    w,
    70pt,
    [Order card],
    [deals #ic("boss", n: 1, size: 12pt) as it reaches your hand. You never play it],
    fill: rgb("#fbe3e3"),
  ))
  arrow((135pt, 44pt), (70pt, 100pt))
  arrow((52pt, 170pt), (52pt, 234pt), (135pt, 234pt))
})

A card you kill or draft can be played the same turn. A card you don't play waits in your hand for as long as you like.

Turning an ally sideways #ic("turn") is free and works once a round. Playing it costs #ic("action") once.

== Leveling up

It happens the moment your deck is empty and either your last threat dies or Cleanup needs another threat. Stop, even halfway through a card, and do this:

+ Move both your level discs up 1
+ Discard every tactic and ally on your side, and keep 3 cards in hand
+ Remove 1 card in your hand or discard from the game, if you want to
+ Put the top Order card of the boss deck into your discard
+ Shuffle your discard into a new deck, enemies up, then carry on

If your deck is close to empty, use your allies and any cards past your best 3 before the kill that ends it.

= Play it or hold it?

You get no new hand each round, so a card is worth playing when it brings another one back or keeps you alive. Otherwise hold it.

== An opening turn, with 3 #ic("action")

#small[Danger is 0, so a skull adds nothing yet. The card you drafted is left out. Price of Business gives 3 at 7 health or less.]

#grid(
  columns: (1fr, 1fr),
  row-gutter: 5pt,
  small[Your hand], small[In front of you],
  stack(
    dir: ltr,
    spacing: 4pt,
    core("Strike", "tactic", 1, ic("damage", n: 1, size: 18pt), w: 56pt),
    core(
      "Price of Business",
      "tactic",
      1,
      ic("credit", n: 2, size: 18pt),
      w: 62pt,
    ),
    core("Spare Credits", "tactic", 0, ic("credit", n: 1, size: 18pt), w: 56pt),
  ),
  grid(
    columns: 2,
    gutter: 4pt,
    threat(
      "Ceresan Thief",
      [#ic("damage", n: 1) #ic("damage", n: "skull")],
      w: 88pt,
      h: 42pt,
    ),
    threat(
      "Ceresan Thief",
      [#ic("damage", n: 1) #ic("damage", n: "skull")],
      w: 88pt,
      h: 42pt,
    ),
    grid.cell(colspan: 2, threat(
      "Backalley Blademaster",
      ic("damage", n: 2),
      tag: kw("Rage"),
      bonus: ic("credit", n: 1, size: 11pt),
      w: 180pt,
      h: 52pt,
    )),
  ),
)

#v(3pt)
+ Play Spare Credits. It costs 0, and credits keep from round to round
+ Strike a Thief. It has 1 health, so it dies, and the card you pick up is another Strike
+ Strike the other Thief with that one. You pick up a third Strike
+ You have 1 #ic("action") and nothing left that kills. Strike the Blademaster for half its health, or play Price of Business if 2 more credits buy an upgrade now. Hold the other

The Blademaster hits you for 2 either way, because a wounded threat attacks at full strength. Hit it once and your partner can finish it with a Strike of their own. You get the card, and they get the credit.

By round 3 the skull is worth 1, a Thief has 2 health, and one Strike no longer kills it. You need better cards by then.

== The same choice, card by card

#table(
  columns: (auto, 1fr, 1fr),
  align: horizon,
  table.hline(stroke: 0.6pt + ink),
  [], [*Play it when*], [*Hold it when*],
  table.hline(stroke: 0.6pt + ink),
  ic("damage", size: 17pt),
  [it kills, or your partner can finish],
  [most of it lands past the kill],

  ic("armor", size: 17pt),
  [a threat will still be standing],
  [nothing is left to hit you],

  ic("action", size: 17pt),
  [you have cards waiting on it],
  [there is nothing left to pay for],

  text(fill: blue, weight: "bold")[Ally],
  [your deck still has a few rounds in it],
  [you level up soon, or a #kw("Rage") threat will survive],
)

= What to draft and buy

#ours[This page is our advice, worked out from the rules and two recorded games.]

#block(above: 8pt, below: 8pt, grid(
  columns: (1fr,) * 3,
  column-gutter: 10pt,
  row-gutter: 6pt,
  align: (center, center, center),
  core(
    "Pact of Blood",
    "tactic",
    1,
    [lose #ic("health", n: 1) \ #ic("damage", n: 2, size: 17pt)],
    w: 84pt,
  ),
  core(
    "Silver Courtier",
    "ally",
    1,
    [#ic("turn") #ic("armor", n: 1) \ Conspire: #ic("damage", n: 1)],
    w: 84pt,
  ),
  core(
    "Gadwick's Emporium",
    "tactic",
    1,
    ic("credit", n: 3, size: 17pt),
    w: 84pt,
  ),

  small[Kills what a Strike can't. Take it when threats are getting ahead of you],
  small[Pays off every round until you level up. Take it with a full deck and another Silver card],
  small[Buys an upgrade, kills nothing. Take it when your hand can already clear the table],
))

Ask these in order:

+ Can I pay for it? You have 3 #ic("action") a round for everything you play
+ Does it kill something, or help me live through this round?
+ Does its faction match cards I hold or have out? Conspire, Focus, and Bargain all reward that, and Unite rewards a mix
+ Which of us uses it better? Trade across the two pairs. Give an ally to whoever has more deck left

Every draft adds an unseen enemy to your deck, so a weak card costs you as much as a strong one. #ic("train") moves your small disc up for the next draft.

== Upgrades change both sides

#block(height: 92pt, width: 100%, {
  at(0pt, 0pt, node(
    92pt,
    88pt,
    [Junker Sandtrap],
    [costs #ic("credit", n: 6, size: 13pt) \ 2 less on a Junker card. Tactics only],
  ))
  arrow((92pt, 26pt), (130pt, 26pt))
  arrow((92pt, 62pt), (130pt, 62pt), paint: red)
  at(130pt, 6pt, node(
    244pt,
    38pt,
    [Your side gains #ic("action", n: 1) #ic("damage", n: 4)],
    none,
    fill: rgb("#e3f3e9"),
  ))
  at(130pt, 48pt, node(
    244pt,
    38pt,
    [The enemy gains #ic("damage", n: 1)],
    [and pays #ic("credit", n: 2, size: 11pt) when defeated],
    fill: rgb("#fbe3e3"),
  ))
})

- Buy it before you play the card it goes on, and you use it this turn
- It fits a card in your hand or on the table. Each card holds one top and one bottom upgrade
- Extra enemy attack counts twice, since attack is also health
- When you can remove a card, start with Strikes. They fall behind the skulls first

= Reading a card

#grid(
  columns: (auto, 1fr),
  column-gutter: 12pt,
  row-gutter: 12pt,
  align: horizon,
  core(
    "Rogue Hacker",
    "ally",
    2,
    [#ic("turn") #ic("action", n: 1) #ic("credit", n: 1)],
    w: 92pt,
  ),
  [The banner is the cost in #ic("action"), and the round icon under it on the real card is the faction. Blue label means ally, gold means tactic. Whatever follows #ic("turn") happens when you turn it sideways. If it has two of those, choose one],

  threat(
    "Sporeling",
    [#ic("damage", n: 1, size: 17pt) #ic("defense", n: 1, size: 17pt) #ic(
        "defense",
        n: "skull",
        size: 17pt,
      )],
    tag: kw("Taunt"),
    w: 122pt,
    h: 50pt,
  ),
  [Orange is what it hits you for. Orange plus gray is its health. A skull is worth the danger level, so with danger at 2 this hits for 1 and has 4 health],
)

#v(4pt)
#table(
  columns: (auto, 1fr, auto, 1fr),
  align: horizon,
  ic("damage", size: 17pt),
  [damage, one threat per icon],
  ic("boss", size: 17pt),
  [boss damage],

  ic("action", size: 17pt),
  [action points, 6 at most],
  ic("credit", size: 17pt),
  [credits, which you keep],

  ic("health", size: 17pt),
  [health, 10 at most],
  ic("armor", size: 17pt),
  [armor, 10 at most],

  ic("train", size: 17pt),
  [small disc up 1, until you draft],
  ic("remove", size: 17pt),
  [remove a card from the game],
)

== Threat keywords

#table(
  columns: (auto, 1fr),
  align: horizon,
  kw("Taunt"),
  [All damage on that side must hit a Taunt threat first. Counts on top of the deck too],

  kw("Fast"),
  [Doesn't count toward the 3. Never leave one on top of the deck when you refill],

  kw("Rage"), [Discard one of your allies in the Threats phase],
  kw("Terror"),
  [Costs you 1 #ic("action") each time you damage it. Free if you have none],

  kw("Crazed", extra: " 5"),
  [Takes 2 damage when revealed if your health is 5 or less],
)

== Faction keywords

They count the cards in your hand and on your side, including this one.

#table(
  columns: (auto, 1fr),
  [*Conspire*], [works if you have another card of its faction],
  [*Focus*], [X is how many cards of its faction you have],
  [*Unite*], [X is how many different factions you have],
  [*Bargain 3*], [optional. Pay 3 credits, less 1 for each card of its faction],
)

= The clock and the fine print

#let spaces = (
  (0, none),
  (0, none),
  (1, "swap"),
  (1, "remove"),
  (1, "swap"),
  (2, none),
  (2, "remove"),
  (2, "swap"),
  (3, none),
  (3, "swap"),
  (3, "remove"),
  (4, none),
  (4, "swap"),
  (4, "remove"),
)
#grid(
  columns: (1fr,) * 14,
  column-gutter: 2pt,
  row-gutter: 3pt,
  align: center,
  ..range(1, 15).map(n => small[#n]),
  ..spaces.map(((v, e)) => box(
    width: 100%,
    height: 42pt,
    radius: 3pt,
    fill: luma(94% - v * 11%),
    align(center + horizon, stack(
      spacing: 5pt,
      text(
        size: 13pt,
        weight: "bold",
        fill: if v > 2 { white } else { ink },
        str(v),
      ),
      if e != none { ic(e, size: 12pt) } else { box(height: 12pt) },
    )),
  )),
)
#small[Round number on top, skull value inside. An icon happens as the marker arrives, at the end of the round before.]

#table(
  columns: (auto, 1fr),
  align: horizon,
  ic("swap", size: 17pt),
  [Move any of the 6 upgrades to the bottom of their deck and refill. Once, not once each],

  ic("remove", size: 17pt),
  [Pay 1 credit to remove a card in your hand, discard, or play from the game],
)

This is Normal, which skips the two green spaces. Hard skips yellow and also lasts 14 rounds, but ends with skulls at 5. Expert skips red and lasts 11.

== Rulings

- Kills, keywords, and leveling up interrupt whatever is happening. Finish the card afterward, even if it has left the table
- You can skip any effect of your own cards, and any bonus for a kill
- Effects on one card can go in any order
- The fourth time in a turn that you use the same effect of the same card, remove that card from the game
- Order cards can't be upgraded, removed, or touched while in your discard
- Your small disc stops at deck 6
- A card with no faction can use Bargain at full price and Unite. Conspire and Focus do nothing on it
- Crazed, Rage, and Terror stack if a threat has them twice
- Only look at the enemy side of threats in front of you or on top of a deck
- If the threat deck runs out, use the leftover threat cards. If those run out too, you lose
- The rulebook stands allies up in Upkeep on page 7 and in Cleanup on page 9. We use Upkeep

#ours[If Normal is too hard, one reviewer suggests not moving the marker after round 1, or ignoring the health upgrades add to enemies. We haven't tried either.]
