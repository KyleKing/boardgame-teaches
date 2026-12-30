# Clank! (Master Thief Edition) sources

Designed by Paul Dennen, published by Dire Wolf Digital. The 2016 game was refreshed in 2026 as the Master Thief Edition, for 2 to 4 players. This is the board version, and not Clank! Catacombs.

| id  | URL                                                                                                 | type                                              | supported                                             | trust         |
| --- | --------------------------------------------------------------------------------------------------- | ------------------------------------------------- | ----------------------------------------------------- | ------------- |
| S1  | https://d19y2ttatozxjp.cloudfront.net/pdfs/CLANK_MTE_Rulebook_with_Wandering_Monsters_sheet.pdf     | rulebook and module sheet (file dated 2026-07-10) | every rule on both sheets                             | official      |
| S2  | https://d19y2ttatozxjp.cloudfront.net/pdfs/Clank_FAQ_2025-8-18.pdf                                  | FAQ, updated 2025-08-18                           | cross-check. It predates this edition, so S1 wins     | official      |
| S3  | https://news.direwolfdigital.com/everything-you-need-to-know-about-the-clank-master-thief-editions/ | publisher news                                    | what changed, and that expansions are sold separately | official      |
| S4  | https://www.rulespal.com/clank-master-thief-edition/rulebook                                        | index page                                        | the links to S1 and S2                                | fan, links S1 |

S1 was read in full, with the Rage Track and setup pages viewed as images.

## Derived, not quoted

- "Your ten cards last about two turns" and "usually arrives on turn three." Ten cards, five a turn, with no extra draws. An early card draw brings the shuffle forward
- "The dragon's step that frees the first Ghost" counts Rage Track spaces from each starting space to the lowest Ghost slot, in the pictures on S1 p. 2 and p. 4
- "Ten is a knockout" is the count of spaces on the Health Track, S1 p. 2, and S2 agrees
- `prototypes/table-view.html` restates the sheet and adds no rules. `trigger-cards.typ` was checked against S1 p. 4 to 12 and the token guide on its back page. It also gives the points for a Master Key, a Backpack, a Crown, and a Monkey Idol, which the sheet doesn't
- "Some card values changed" is from S3
- The strategy boxes are ours. "The big Artifacts sit deep" is read off the first board side, S1 p. 4: the 5 to 15 are in the upper half of the Depths, and the 20, 25, and 30 are at the bottom
- "A quick thief with a small Artifact can win by leaving" follows from the end rules. Nobody has tested how often it works

## House rules and common confusions

**House rules.** None on the sheet, apart from the open first hand, a teaching convention of this repo marked `°`.

**To look up on BGG** once it can be read. These are ideas Kyle remembers, so the exact wording has to come from the threads. Web searches on 2026-12-27 found neither.

- **Conveyor belt for two players.** Look for: which card leaves the Dungeon Row and when, whether it goes to the discard pile, whether a dragon symbol on its replacement triggers an attack, and whether anyone reports how game length changes
- **Discard or trash rules for better decks.** Look for: the price, when in the turn it happens, any limit, and whether it trashes a card or only discards it. Thread 1666488, "Lack of trashing mechanics and thoughts on buying variant", is a lead. Its game wasn't confirmed
- Which edition each thread is about. Ghosts and the new end rules change how fast the game closes, so a 2016 fix may not be needed now

Two things to check in any row rule: more refills mean more dragon symbols, and the game ends if the Dungeon Deck can't fill the row.

**Common confusions**

- Buying a card and expecting to use it that turn. Beat 3
- Refilling the row during a turn (S1 p. 7, S2). Beat 3
- Thinking a dragon symbol already in the row attacks again (S1 p. 9, S2). Back
- Having to take the Artifact on entry, the older rule (S1 p. 14). Patch table

## Gaps

- S1 doesn't say what happens if the dragon must climb past the top space
- Card texts were not read, apart from those pictured in S1. No page scans are needed for this teach
- The second side of the board was not seen. The teach doesn't depend on it
- Expansions are not covered. Kyle hasn't said which ones are in the collection

## Scores

The 8 items in `write-teach` are blank until a real teach.
