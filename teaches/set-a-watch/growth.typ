#import "../../template/teach.typ": *

// The rules and paths live in ideas.toml. The tests are in testkit.typ.
#let register = toml("ideas.toml")
#let idea = id => register.ideas.find(i => i.id == id)
#let entry = id => {
  let i = idea(id)
  block(above: 8pt, below: 4pt)[*#i.name.* #i.rule]
}
#let tick = box(width: 8pt, height: 8pt, stroke: 0.6pt + muted, baseline: 1pt)

#show: teach-sheet.with(
  title: [Set a Watch: characters that grow],
  meta: [house rules on trial °? · unplayed · needs Swords of the Coin and the usual teach · test solo with testkit.typ],
  legend: false,
)

#section[°? The short game]

#entry("short-night")
#entry("open-hand")
#entry("spoils")
#entry("thirty-seconds")

#section[°? Growth: test each alone, then combine]

#entry("borrowed-strength")
#entry("paths")
#entry("momentum")
#entry("two-roads")

#new-sheet[The six paths · one of each]

#say[Every gift you take also teaches the enemy something.]

#for p in register.paths {
  block(
    breakable: false,
    above: 7pt,
    below: 7pt,
    width: 100%,
    inset: 6pt,
    stroke: hairline,
  )[
    #text(size: 11pt, weight: "bold", p.name) #h(1fr) #tick rank I #h(6pt) #tick rank II \
    *Gift.* #p.gift \
    *Rank II.* #p.rank2 \
    *The enemy's answer.* #p.answer
  ]
}

Rank II adds no new answer. In a nine-round game, your second camp visit gives you rank II.

#exception[First or last in the Line][as dealt, so the bonus stays with that card]
#exception[Slayer][the Line advances and reveals before the extra damage lands]
#exception[A Summon on the Horde][it stays facedown and fires when revealed in the finale]

#new-sheet[At the table · so the rulebook stays shut]

#section[Set up once, before anyone sits down]

+ Four Adventurers: board, 3 dice, 5 Ability cards. Choose three, exhaust one
+ Creature deck: 18 random Creatures and 2 Acolytes. Split it into as many piles as you have Summons, shuffle one into each, and stack them
+ Map deck: 4 Locations on top of a Final Location (8 on top for two roads). The rest are Unused
+ Unhallowed: 2 facedown in the Horde, 7 faceup beside the camp
+ Fire on 7. Skip the first Location's firewood

Bag each Adventurer with their own dice and cards, and keep the Creature deck sorted from the unused cards. The next setup starts from there.

#section[Every round]

+ *Roll* all dice, then choose who camps. In the finale, nobody does
+ *Camp:* refresh one card, then place three dice
+ *Watch:* deal the Line. Fire 1 to 6 shows 1 Creature, 7 to 11 shows 2, 12 or more shows 3
+ *Kill all of it?* Take spoils. *If not,* each survivor deals its damage, then joins the Horde
+ *Move on:* new Location, and move the Fire

#table(
  columns: (1fr, auto, 2.4fr),
  [*Camp die*], [*Needs*], [*Does*],
  [Chop Wood], [any], [Fire up 2, up to three dice],
  [Scout Ahead],
  [any, then higher],
  [look at 2 Creatures, each to the top or bottom],

  [Check Map], [4 or more], [swap the next Location],
  [Heal], [exactly 6], [refresh any Adventurer's card],
  [Equip], [any], [swap a card for a spare],
  [Your own board], [see board], [your Adventurer's camp action, once],
  [Runes], [a pair], [one each: Seal, Vanquish, or Bolster],
)

#section[Pausing]

Stop only after a new Location is turned up. Photograph the table, then write:

#v(4pt)
Round #h(1fr) Fire #h(1fr) Horde #h(1fr) Has camped #h(1fr) \
#v(4pt)
Ready cards, by Adventurer: #h(1fr) Kept Creatures: #h(1fr)
