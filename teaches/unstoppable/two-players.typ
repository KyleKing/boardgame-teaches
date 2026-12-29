#import "../../template/teach.typ": *

#show: teach-sheet.with(
  title: [Unstoppable for two],
  meta: [The Harbinger, Normal difficulty · setup, the round, and which cards to play · full rules and keywords in `unstoppable.pdf`],
)

#let slot(body, w: 1fr, dash: none) = box(
  width: w,
  height: 26pt,
  inset: 2pt,
  stroke: (paint: luma(40%), thickness: 0.6pt, dash: dash),
  align(center + horizon, text(size: 7pt, body)),
)
#let slots(
  columns,
  ..cells,
) = grid(columns: columns, column-gutter: 3pt, ..cells)
#let label(body) = block(above: 6pt, below: 3pt, text(
  size: 7.5pt,
  fill: muted,
  body,
))

#section[Setup]

#label[SHARED, IN THE MIDDLE]
#slots(
  (1.5fr, ..(1fr,) * 6),
  slot[*Threat deck* \ threats hidden],
  slot[*Level 1* \ all 4 discs],
  ..range(2, 7).map(n => slot[*Level #n*]),
)
#v(3pt)
#slots(
  (1.5fr, 6.15fr, 1.4fr, 1.4fr),
  slot[*Upgrade deck* \ face down],
  slot[*Market:* 6 upgrades face up],
  slot[*Boss mat* \ marker on first 0],
  slot[*Boss deck* \ Order cards],
)

#label[EACH OF YOU, ON YOUR OWN SIDE]
#slots(
  (1.7fr, 1fr, 1fr, 1fr, 1fr, 0.2fr, 1.6fr),
  slot[*Mat* \ 10 health, 0 armor],
  slot[*Draw deck* \ enemies up],
  slot[*Threat*],
  slot[*Threat*],
  slot[*Threat*],
  [],
  slot(dash: "dashed")[*Hand of 3* \ friendly side],
)

+ *Shared.* Shuffle each core deck and set it face up, levels 1 to 6. Shuffle the upgrades and reveal 6
+ *Each player.* Take your 10 sleeved cards: 6 Strikes, 1 Spare Credits, and your 3 character cards. Shuffle them, enemies up
+ *Hand first.* Draw 3 and turn them to the friendly side
+ *Then threats.* Put the next 3 in front of you, enemy side up. A Fast one doesn't count toward the 3, so add another
+ *Then the boss.* Turn the Harbinger mat over and follow its back. Two _Order_ cards get shuffled into what is left of the draw deck, so a deck of 4 becomes 6
+ *Tokens.* 3 credits each. Both of your level discs sit on level 1. Action points wait for your first Upkeep

*Easy to miss:* the Order cards go in _after_ the hand and threats are dealt, so none can start in your hand or in front of you.

#gap[the mat's back for two players: the videos show 2 Order cards for one player, and 2 _each_ is our reading]

#say[24 boss damage between us, in 14 rounds. Either of us at zero health loses it for both.]

#section[The 14 rounds on Normal]

#table(
  columns: (auto, ..(1fr,) * 5),
  align: (left, ..(center,) * 5),
  [*Round*], [1–2],
  [3–5], [6–8],
  [9–11], [12–14],
  [*Skull is worth*], [0],
  [1], [2],
  [3], [4],
)

The skull adds to attack or defence wherever a threat shows it. You lose when the marker leaves the last 4, at the end of round 14.

#pagebreak()

#section[One round, together]

+ *Upkeep, both at once.* 3 action points each. Stand your allies up
+ *Draft, both at once.* Each reveals *2* cards (solo reveals 3) from the deck under their own small disc. Talk, then each keep 1, one from each pair. Bottom the rest. Sleeve yours with the top threat, unseen, and take it in hand
+ *Main, in any order.* Swap back and forth as you like. Finish one action before the next one starts
+ *Threats, both at once.* You take damage only from your own three. The on-deck card doesn't attack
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
  [Each alone, when your own deck runs out. Your partner's allies stay],
)

#section[What two players can do that one can't]

- Feed each other cards. A kill on your partner's board is a draw for them, so do it while they still have action points to play it
- Go around a Taunt. If your board is locked, hit your partner's
- Take the bonus where it is worth most. Weaken a threat, then let the player who wants the bonus finish it
- Watch the lower health total, since one death ends it for both

#section[Check at the end of Main]

- Any ally still upright?
- Any threat one damage from falling, on either board?
- Can armor or a kill stop what is about to hit?
- Will Cleanup empty a deck? If so, cards past 3 are about to be discarded

#new-sheet[Which cards to play]

#section[Where each card goes]

#table(
  columns: (1fr, 1.5fr),
  [*Drafted or defeated card*], [Your hand, and you can play it this turn],

  [*Tactic you play*], [In front of you until Cleanup, then discard],
  [*Ally you play*],
  [Stays out, once each round, until _you_ level up. Then discard],

  [*Card you don't play*],
  [Stays in hand. There is no hand limit and no new hand. Only levelling up trims you to 3],

  [*Order card*],
  [Never played. It deals 1 boss damage on reaching your hand, then goes to discard],
)

#section[Before you spend an action point]

+ *Use the allies already out.* Turning one sideways is free, and the kills may bring better cards
+ *Play what costs 0.* Then count your credits
+ *Buy the upgrade before you play the card it goes on.* Upgrades cost credits, not action points
+ *Look for Taunt,* on the table and on deck. It has to be hit first
+ *Now read your hand again.* It has probably changed

#section[Spend on it, or hold it?]

#strategy[
  *Allies pay back over rounds.* You pay once and use them every round until you level up. Early in a deck that is many uses. With the deck nearly empty it may be one.

  *Tactics pay back now.* One is strongest when its damage finishes a threat, because that replaces the card you spent. Damage past the kill is lost.

  *Holding is free.* Armor with nothing attacking is wasted, and so are extra action points with nothing to buy. Both are as good next round.

  *A mostly allied table has a cost.* Levelling up discards all of it at once, and you go on with 3 cards in hand.
]

#rule[Hand and table both count for factions.][Playing a card doesn't switch off Conspire, Focus, or Unite for the next one.]

#rule[Levelling up can come mid-turn.][If your deck is empty and your last threat falls, it happens at once. Use your allies and the cards past your best 3 before that kill.]
