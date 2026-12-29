#import "../../template/teach.typ": *

#show: teach-sheet.with(
  title: [Unstoppable for two],
  meta: [The Harbinger, Normal difficulty · setup, the round, which cards to play, reading a card, keywords · full rules in `unstoppable.pdf`],
)

#let art(name, ..size) = image("art/" + name + ".jpg", ..size)
#let icon(name, height: 13pt) = box(baseline: 25%, art(name, height: height))
#let label(body) = block(above: 7pt, below: 3pt, text(
  size: 8pt,
  weight: "bold",
  body,
))
#let caption(body) = text(size: 7.5pt, fill: muted, body)
#let captions(columns, ..cells) = block(above: 2pt, below: 0pt, grid(
  columns: columns,
  align: center,
  ..cells.pos().map(caption),
))

#section[Setup]

#label[Shared, in the middle. The core decks are face up]
#art("core-row", width: 100%)
#captions(
  (1fr,) * 7,
  [threat deck],
  [level 1, both players' discs],
  [2],
  [3],
  [4],
  [5],
  [6],
)
#v(3pt)
#art("market-row", width: 100%)
#captions((1fr, 6fr), [upgrade deck], [market: 6 upgrades, face up])

#v(6pt)
#grid(
  columns: (150pt, 1fr),
  column-gutter: 10pt,
  art("boss-setup", width: 150pt),
  [
    + *Core decks.* Shuffle each level on its own
    + *Upgrades.* Shuffle, then reveal 6
    + *Boss.* Turn the Harbinger mat over. Build the boss deck and the threat deck as its back says. The threat deck goes enemy side down
    + *Danger marker* on the first 0
  ],
)

#pagebreak()

#label[Each of you does all of this on your own side]
#art("player-setup", width: 100%)

+ *Mat (B1, B2, B6, B8).* 10 health, 0 armor, your portrait, 3 credits. Both your level discs on level 1. Your 6 action discs (B7) start beside the mat
+ *Your 10 cards (B3).* 6 Strikes, 1 Spare Credits, 3 character cards. Shuffle them, enemy side up
+ *Hand first (B4).* Draw 3 and turn them to the friendly side
+ *Then 3 threats (B5),* enemy side up. Add another for each #icon("k-fast", height: 11pt), and also if the top of your deck is Fast
+ *Then the Order cards.* Shuffle 2 from the boss deck into what is left of your draw deck, so 4 cards become 6 (or 3 become 5 if a Fast one came out)

*Easy to miss:* the Order cards go in after the hand and threats are dealt, so none can start in either. From the enemy side they read _Order Acolyte_ or _Order Archivist_.

#gap[the mat's back for two players: the videos show 2 Order cards for one player, and 2 _each_ is our reading]

#pagebreak()

#section[One round, together]

+ *Upkeep, both at once.* 3 action points #icon("i-action") each. Stand your allies up
+ *Draft, both at once.* Each reveals *2* cards (solo reveals 3) from the deck under their own small disc. Talk, then each keep 1, one from each pair. Bottom the rest. Sleeve yours with the top threat, unseen, and take it in hand
+ *Main, in any order.* Swap back and forth as you like. Finish one action before the next one starts
+ *Threats, both at once.* You take damage only from your own board. The on-deck card doesn't attack
+ *Cleanup, both at once.* Discard tactics, lose spare action points and armor, refill to 3. Danger moves *1 in total*

#section[Whose is it?]

#table(
  columns: (1fr, 1.35fr),
  [*Who can hit a threat*], [Either of you, on either board, on deck too],

  [*The defeated card*], [Goes to the hand of the player whose board it was on],
  [*Its "when defeated" bonus*], [Goes to whoever landed the kill],
  [*Taunt*],
  [Blocks only its own board. Both of you can still hit the other board],

  [*Health, armor, credits, action points*],
  [Your own only, unless a card says otherwise],

  [*Boss damage*], [One shared total],
  [*Levelling up*],
  [Each alone, when your deck is empty and your last threat falls or Cleanup needs another. Your partner's allies stay],
)

#section[What two players can do that one can't]

- Feed each other cards. A kill on your partner's board is a draw for them, so do it while they still have action points to play it
- Go around a Taunt. If your board is locked, hit your partner's
- Take the bonus where it is worth most. Weaken a threat, then let the player who wants the bonus finish it

#section[Check at the end of Main]

- Any ally still upright?
- Any threat one damage from falling, on either board?
- Can armor or a kill stop what is about to hit?
- Will Cleanup run a deck out? That player levels up and keeps only 3 cards

#new-sheet[Which cards to play]

#let kind(name, title, body) = grid(
  columns: (62pt, 1fr),
  column-gutter: 7pt,
  art(name, width: 62pt), [*#title* \ #body],
)
#grid(
  columns: (1fr, 1fr),
  column-gutter: 10pt,
  kind(
    "tactic",
    [Tactic, gold label],
    [Works once, now. Sits in front of you until Cleanup, then discard.

      *Best when its damage finishes a threat,* because that replaces the card you spent],
  ),
  kind(
    "ally",
    [Ally, blue label],
    [Pay once. Turn it sideways #icon("i-exhaust") for free, once a round, until _you_ level up.

      *Best early in a deck.* With the deck nearly empty you may get one use],
  ),
)

#section[Before you spend an action point]

+ *Look for* #icon("k-taunt", height: 11pt) on the table and on deck. It has to be hit first, on its own board
+ *Use the allies already out.* It's free, and the kills may bring better cards
+ *Play what costs 0.* Then count your credits #icon("i-credit")
+ *Buy the upgrade before you play the card it goes on.* Upgrades cost credits, not action points
+ *Now read your hand again.* It has probably changed

#section[Play it or hold it?]

#table(
  columns: (auto, 1fr, 1fr),
  align: horizon,
  [], [*Play it now*], [*Hold it*],
  icon("i-damage", height: 18pt),
  [It finishes a threat, or sets up a kill],
  [Most of it would be past the kill, which is lost],

  icon("i-armor", height: 18pt),
  [An attack will land this round],
  [Nothing is about to hit you. Armor is gone at Cleanup],

  icon("i-action", height: 18pt),
  [You have more cards to play],
  [No cards left worth playing],

  [*Ally*],
  [Several rounds left in your deck],
  [Your deck is nearly empty, and levelling up discards allies],
)

*Holding is free.* There is no hand limit until levelling up trims you to 3. You get no new hand, so a card played badly is not replaced.

#rule[Defeated and drafted cards go to your hand,][and you can play them this turn.]

#rule[Hand and table both count for factions.][Playing a card doesn't switch off Conspire, Focus, or Unite for the next one.]

#rule[Levelling up can come mid-turn.][If your deck is empty and your last threat falls, it happens at once. Use your allies and the cards past your best 3 before that kill.]

#new-sheet[Reading a card]

#let anatomy(name, width, title, body) = block(above: 6pt, below: 6pt, grid(
  columns: (width, 1fr),
  column-gutter: 9pt,
  align: horizon,
  art(name, width: width), [*#title* \ #body],
))

#anatomy("card-core", 112pt, [Friendly side])[
  *1* action points to play it \
  *2* faction \
  *3* tactic or ally \
  *4* what it does. After #icon("i-exhaust") means each time you turn it sideways \
  *5* the core deck it came from
]
#anatomy("card-threat", 146pt, [Enemy side])[
  *1* attack: what it deals you each round \
  *2* defence: attack + defence = its health \
  *3* bonus for the player who kills it \
  *4* keyword
]
#anatomy("card-upgrade", 112pt, [Upgrade])[
  *1* cost in credits \
  *2a* what your side gains \
  *2b* what the enemy side gains \
  *3* goes on a tactic, an ally, or either \
  *4* discount for one faction

  One top and one bottom upgrade per card
]

#block(above: 8pt, grid(
  columns: (auto, 1fr, auto, 1fr),
  column-gutter: 6pt,
  row-gutter: 5pt,
  align: horizon,
  icon("i-damage", height: 18pt),
  [Damage. Each icon hits one threat],
  icon("i-credit", height: 18pt),
  [Credits],

  icon("i-action", height: 18pt),
  [Action points, 6 at most],
  icon("i-armor", height: 18pt),
  [Armor, gone at Cleanup],

  icon("i-health", height: 18pt),
  [Health, 10 at most],
  icon("i-train", height: 18pt),
  [Train: small disc up 1, for the next draft],

  icon("i-eliminate", height: 18pt),
  [Remove a card from the game],
  icon("i-boss", height: 18pt),
  [Boss damage],
))

#new-sheet[Threats and the clock]

#section[Keywords on threats]

#table(
  columns: (auto, 1fr),
  align: horizon,
  icon("k-taunt", height: 15pt), [Hit this one first. Counts on deck too],
  icon("k-fast", height: 15pt),
  [Doesn't count toward the 3, so add another. Also add it if it would be left on top of your deck],

  icon("k-rage", height: 15pt),
  [In the threat phase, discard 1 ally. So kill it, or lose an ally],

  icon("k-terror", height: 15pt),
  [Each time you target it with damage, lose 1 action point. Free if you have none left],

  icon("k-crazed", height: 15pt),
  [When revealed, takes 2 damage if your health is X or less],
)

#section[14 rounds to deal 24 boss damage]

#grid(
  columns: (134pt, 1fr),
  column-gutter: 12pt,
  art("boss-mat", width: 134pt),
  [
    #table(
      columns: (1fr, 1fr),
      align: center,
      [*Round*], [*Skull* #icon("i-skull", height: 15pt)],
      [1–2], [0],
      [3–5], [1],
      [6–8], [2],
      [9–11], [3],
      [12–14], [4],
    )
    The skull adds to attack or defence wherever a threat shows it.

    On Normal, skip the two green spaces. You lose at the end of round 14, or when either of you hits zero health.
  ],
)

#block(above: 10pt, grid(
  columns: (auto, 1fr),
  column-gutter: 8pt,
  row-gutter: 6pt,
  align: horizon,
  icon("i-cycle", height: 24pt),
  [When the marker lands here, you may bottom any market upgrades and refill. Once, not once each],

  icon("i-pay-eliminate", height: 24pt),
  [You may pay 1 credit to remove a card in your hand, discard, or play from the game],
))

#section[Hurting the Harbinger]

Defeat an Order card on either board and it deals 1 boss damage, then goes to that player's discard. Each level up adds another Order card to your deck.
