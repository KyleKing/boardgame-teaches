#import "../../template/teach.typ": *

#show: teach-sheet.with(
  title: [Unstoppable],
  meta: [Renegade, 2024 · 1–2 players · co-op · 45–75 min · first game: the Harbinger, Normal difficulty · decks sleeved before anyone sits down],
  legend: true,
)

#beat[Goal: beat one boss before two clocks run out][
  #say[We're here to kill one boss. We lose if anyone's health hits zero, or if the danger marker reaches the end of its track.]

  #do[Point at the boss mat: how it is hurt, how much it takes, where the danger marker is.]

  Danger moves every single turn, so this is a race. The Harbinger takes 12 boss damage per player, and you deal it by defeating its Order cards. On Normal, the marker skips the green spaces.
]

#beat[The keystone: your deck is your enemies][
  #do[Pick up one sleeved card. Show the front, then turn it over.]

  #say[One side helps me. The other side is trying to kill me. My draw pile sits enemy side up, and the main way to draw a card is to defeat it.]

  That one idea explains most of the game:

  - You get no new hand each turn. Damage is how you draw, apart from a few card effects
  - Every strong card you add also adds an enemy
  - Upgrades go inside the sleeve, so they change both sides
]

#beat[What's in front of you][
  Three cards in hand, friendly side. Three active threats on the table, enemy side. The rest is your deck, and its top card is the _on-deck_ threat: you can hit it, but it doesn't hit you.

  A threat's health is attack plus defence. Damage stays on it between turns. A wounded threat still hits at full strength.
]

#beat[One turn, five phases][
  #do[Play this first turn open, reading the phases off the player mat.]

  + *Upkeep.* Take 3 action points. Stand your allies back up
  + *Draft.* Look at the top 3 of the core deck at your level or any lower one. Keep 1. The other 2 go to the bottom of that deck. Slide yours into the top sleeve of the separate _threat deck_ without looking at the threat side. It goes to your hand
  + *Main.* In any order, as often as you can pay: play cards with action points, turn an ally sideways to use it, buy upgrades with credits
  + *Threats.* Each active threat deals its attack. Armor goes first, then health
  + *Cleanup.* Played tactics are discarded. Unspent action points and all armor are lost. Refill to 3 active threats. Danger moves up 1

  Draft, threat damage, and cleanup are required. Everything in Main is optional.
]

#beat[Teach the kill when it happens][
  Defeat a threat and it goes straight to your hand, friendly side up, ready to play this turn. Then take its bonus if it has one. *Order cards are different:* one deals 1 boss damage as it reaches your hand, then goes to your discard pile.

  #say[So before you hit anything, ask which card you want to draw.]
]

#beat[Teach levelling when the deck runs dry][
  Your deck is empty and you clear the last threat, or cleanup needs a threat and there are none left. Stop and level up:

  Both level discs up 1 → discard every tactic and ally in play → keep 3 cards in hand → you may remove 1 card from the game → do what the boss mat says → shuffle your discard into a new deck, enemies up.

  #say[Levelling up wipes the table. Get the use out of your allies first.]
]

#strategy[
  *Momentum.* Clearing threats gives cards, cards give damage, damage clears threats. A turn that ends with cards you could not use well is fine. Playing them badly just to spend action points is not, since little replaces them.

  *Three ways to stay alive.* Kill a threat before it hits, soak it with armor this turn, or take it on health and keep your cards. Armor never carries over.

  *Drafting from a lower deck is allowed.* The right helper beats the newest one, and each draft adds an enemy either way.

  *The Harbinger pays you for speed.* Each level up puts one of its Order cards in your deck, and boss damage comes from defeating those again and again as they cycle. A fast cycle is the plan. A cosy one loses the race.
]

#new-sheet[Back · rules first, then exceptions by phase]

#section[These answer most questions]

#rule[An event interrupts everything.][Defeats, keywords, and levelling up resolve at once, in the middle of an effect if need be. Then finish the effect.]

#rule[You may skip effects you can't or won't use.][This covers played cards, exhausted allies, and defeat bonuses. Events are never optional.]

#rule[Each damage icon hits one threat.][Two separate icons may hit two threats, or the same one twice.]

#rule[Maximums waste the extra.][10 health, 10 armor, 6 action points.]

#section[Cards and upgrades]

#exception[Same effect of the same card, fourth time in one turn][resolve it, then remove that card from the game]
#exception[Ally with several exhaust icons][choose one each time]
#exception[Upgrades per card][two, one top and one bottom. Add to a card in hand or in play, then refill the market]
#exception[Training][moves the small disc only, for your next draft. It then snaps back to the big one]
#exception[Looking at enemy sides][only active and on-deck threats]
#exception[Threat deck runs out while refilling][take cards from the unused threat deck. If that is empty too, you lose]
#exception[When allies stand back up][in Upkeep (p. 7 and the player mat), though p. 9 says Cleanup]

#section[Threat keywords]

#table(
  columns: (auto, 1fr),
  [*Taunt*], [You must hit a Taunt threat first. Counts on deck too],
  [*Fast*],
  [Doesn't count toward the 3. Keep adding until 3 others are out and the on-deck card isn't Fast],

  [*Rage*], [In the threat phase, discard 1 ally per Rage threat],
  [*Terror*],
  [Each time you target it with damage, lose 1 action point if you have one],

  [*Crazed X*], [When revealed, takes 2 damage if your health is X or less],
)

Crazed, Rage, and Terror stack on one threat. Fast and Taunt don't.

#section[Faction keywords, counting hand and play]

#table(
  columns: (auto, 1fr),
  [*Bargain N*],
  [Optional. Pay N credits, less 1 per card of this faction, itself included],

  [*Conspire*], [Works if you have at least 1 other card of this faction],
  [*Focus*], [X = cards of this faction, itself included],
  [*Unite*], [X = different factions among your cards],
)

On a card with no faction: Bargain costs full price, Unite works, Conspire and Focus don't.

#section[Danger track]

Skip green spaces on Normal, yellow on Hard, red on Expert. A skipped space gives no effect. Some spaces offer an option when the marker lands: pay 1 credit to remove a card in hand, discard, or play from the game, or move any upgrades from the market to the bottom of their deck and refill.

#section[Two players]

Each of you runs a full board. The boss usually needs double.

#exception[Draft][each reveals 2 at their own level, then you split the picks so each set gives one]
#exception[Main phase][act in any order, one action finished at a time. Either of you may hit any threat]
#exception[A defeated threat][goes to the hand of the player whose board it was on. The _bonus_ goes to whoever landed the kill]
#exception[Taunt][protects only the board it is on]
#exception[Health, armor, credits, action points][your own only, unless a card says otherwise]
#exception[Danger][moves once per round, not once each. Either player at zero health loses it for both]

#section[If Normal is too hard]

#fanmade From one reviewer, not tested here: don't move the danger marker at the end of the first round, or ignore extra enemy health from upgrades. Try one at a time.

#section[Other bosses]

Each mat has its own setup, its own way to be hurt, and its own danger track.  #gap[Triumvirate and Duomo's Menace mats before teaching either]
