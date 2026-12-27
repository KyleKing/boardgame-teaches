#import "../../template/teach.typ": *

#show: teach-sheet.with(
  title: [Forest Shuffle balance and tips],
  meta: [Is there an official or recommended set of cards to remove, or house rules, for deer, wolves, ferns, beech, and butterflies? · #official vs #fanmade · source ids in `sources.md`],
  legend: false,
)

#let proposal(name, source, tested, counter) = block(
  above: 6pt,
  below: 2pt,
  breakable: false,
  [
    *#name* \
    #text(size: 8.5pt)[Source: #source · Tested: #tested \ Counter: #counter]
  ],
)

#section[Short answer]

No official list of named cards to remove for balance exists. There are two official removals, and both take cards out unseen or by player choice: the player-count table at setup, and the publisher's Draft mode (S24). The publisher said on the BGA forum that the game is fine and needs no fix (S7), and that physical players may choose how many cards to keep with the expansions (S8). Every deer, wolf, fern, beech, or butterfly fix below is fan material, and none was tested beyond anecdote. I found no house rule for ferns or beech. For play with every expansion, see `all-expansions.typ`, which works out how far mixing already thins the deer.

#section[#official What the publisher says and prints]

#proposal(
  [Setup removal by player count],
  [S1 to S4],
  [shipped rule],
  [A poster disputes that removing 30 cards at 2P weakens deer (S7, oranjon).],
)

#proposal(
  [Expansions dilute the deck],
  [S2, S3, S8],
  [shipped rule],
  [With both expansions and 90 cards out at 2P, one BGA poster found the Woodland Edge cards do not shine and the mountain cards thin out (S8). The publisher warned that too few cards of a colour may remain for bonuses (S8).],
)

#proposal(
  [Publisher stance on deer and wolves],
  [S7, Lookout rep, Nov 2023],
  [n/a],
  [The game suits all player counts, opponents adapt, no fix needed. Posters answered that having to deny deer is not evidence of balance (S7, oranjon).],
)

#proposal(
  [House rules for card counts],
  [S8, Lookout rep, Feb 2025],
  [n/a],
  [Allowed in person, no figures given. BGA forbids them for tournament fairness.],
)

#section[#fanmade Deer and wolves]

Reported strength: deer, wolves, and lynxes track victory share at 2P (S7, wodan46), and one unverified sample claims 80 to 85 percent wins for the deer and wolf player at high rank at 2P (S7, Rutabaga00). Posters say 3P is better balanced. A poster arguing for breakpoints near 5 deer or wolves, and that it is mainly a 2P problem, is in BGG thread 3250577. I could not read it, so that is relayed and unchecked.

#proposal(
  [Wolf cost from 3 to 4 cards],
  [S7, ahrnge],
  [no],
  [No reply found.],
)

#proposal(
  [Wolves score 5 per pair of deer, no partial pair],
  [S12, BGG 3173973],
  [no],
  [Few games would flip if two wolves scored 30 instead of 60. Change the draw bonus and Fallow and Red Deer together instead (S12).],
)

#proposal(
  [Cap the deer a wolf counts at 2 or 3, so a wolf maxes at 10 to 15],
  [S12, BGG 3173973],
  [no],
  [Same counter as above. Search summary only.],
)

#proposal(
  [Remove the four wolves],
  [S12, BGG 3173973],
  [no],
  [Search summary only, no counter seen.],
)

#proposal(
  [Deer score 1 or 2 instead of 3],
  [S9, MartoTom],
  [no],
  [Another poster says the animals are strong but beatable, and that strong cards keep tree-play decisions meaningful (S9, Cmbfam).],
)

#proposal(
  [Deer cost 3 cards, or wolves score 3 per deer],
  [S7, oranjon (beginner)],
  [no],
  [No reply on the numbers.],
)

#proposal(
  [Predators score off the opponent's forest],
  [S7, wodan46],
  [no, a thought experiment],
  [The poster calls it a redesign that adds interaction. No reply.],
)

#proposal(
  [Play around it, change nothing],
  [S9, S6, S5],
  [anecdotal],
  [Out-draw the deer player rather than contest, keep extra-turn cards, end the game early, deny deer cards. One poster says there is no counter (S9, MartoTom).],
)

#section[#fanmade Ferns, beech, butterflies]

#proposal(
  [Tree Ferns],
  [S7, S12],
  [none proposed],
  [Rated the best non-predator value, and a main engine with amphibians when deer do not show (S7, S12). No house rule found.],
)

#proposal(
  [Beech and Beech Martens],
  [S5, S10],
  [none proposed],
  [Beech Martens rated top tier in a 2P tier list with both expansions (S10). Beech scores 5 only with 4 or more beeches (S1). No house rule found.],
)

#proposal(
  [Nerf butterflies with both expansions: Gentian from 3 to 1, or limit Nettle stacking to one species],
  [S11, lordhavoc306],
  [no],
  [Butterflies need development cards and can backfire without them (S10). A butterfly nerf does not help bats, which use different slots (S11).],
)

#proposal(
  [Butterflies are weak in the base game],
  [S6, S7, opinion],
  [anecdotal],
  [The claim shifts with expansions. Alpine adds variety (S5), and a 2025 tier list with both expansions calls butterflies the meta (S10).],
)

#section[#fanmade Other proposals]

#proposal(
  [Boost bats and bugs: gnat and crane multipliers of 1x/2x/3x and 1/4/9, gnat and crane cost 0, stack matching bats],
  [S11],
  [no],
  [Barn owls are the strongest bats and one calculation ignored them. Bats may end the game too slowly for a multiplier to pay (S11).],
)

#proposal(
  [Homemade drafts],
  [S11, Name_Taken],
  [no detail],
  [The publisher now prints a Draft mode (S24), so start there.],
)

#section[#fanmade Goal and bonus cards, 2 players]

The BGG file "Forest Shuffle goal cards (unofficial)", file 281986, and a comment on it by Yoshihisa Miura. I could not open it, so the description below was supplied to me and is unchecked.

Three groups of bonus cards. Group A has 10 tree-symbol cards. Group B has 11 count cards. Group C has 11 set, different, or most cards. Reveal one from each group at the start, so both players chase the same three goals. There is no extra bonus draw at winter.

#proposal(
  [Three goal cards, one per group],
  [S15, file 281986],
  [unknown],
  [#gap[read the file and its comments for counters]],
)

#section[Practical tips]

◇ At 2P, taking from the deck instead of the clearing gives the opponent fewer good options (S6). Play trees when the opponent's hand is full or the play wipes the clearing (S7, S9). Discard cards your opponent needs when your hand is full (S5). With the second winter out and a lead, extend the lead rather than set up a big turn (S5).

#section[Sources not read]

#gap[BGG 3250577, 3171134, 3173208, 3298993, 3509679, 3765014, 3146605, 3173973, file 281986. Direct page text was blocked. Items from these come from search summaries.]
