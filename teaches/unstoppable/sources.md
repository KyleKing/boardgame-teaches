# Unstoppable (teach slug: unstoppable) sources

The 2024 card-crafting game by John D. Clair, Renegade Game Studios, 1 to 2 players. `research/07-visuals-and-fan-improvements.md` calls it "Unstoppable (original)", to tell it from Dungeon Crawler Carl: Unstoppable, a separate game that this sheet does not cover. Read 2026-12-27.

| id  | URL                                                                                                                   | type                                   | supported                                                                                              | trust                                                    |
| --- | --------------------------------------------------------------------------------------------------------------------- | -------------------------------------- | ------------------------------------------------------------------------------------------------------ | -------------------------------------------------------- |
| S1  | https://renegadegamestudios.com/content/File%20Storage%20for%20site/Rulebooks/Unstoppable/Unstoppable_Rulebook_P4.pdf | rulebook (P4)                          | every rule on the sheet                                                                                | official                                                 |
| S2  | https://boardgamegeek.com/thread/3445029/strategy-tips-from-the-designer                                              | bgg-thread, search snippet             | momentum, no free draws, don't play cards only to use action points                                    | designer, not read directly                              |
| S3  | https://www.redesigninsert.com/en/blogs/kurzspielanleitungen/en-unstoppable-kurzspielanleitung-einsteiger             | quick start guide                      | which mistakes beginners make                                                                          | retailer                                                 |
| S4  | https://www.dadsgamingaddiction.com/unstoppable/                                                                      | review, 2025-10-11                     | levelling surprises new players, Normal is hard, two easier house options                              | opinion, one reviewer                                    |
| S5  | https://www.youtube.com/watch?v=s1ZOX-9qgTI                                                                           | video, The Meeple Marathon, 2025-02-03 | 2 Order cards start in the deck (20:11), don't fill the table with allies (9:51), no hand limit (3:00) | transcript read, solo rules only                         |
| S6  | https://www.youtube.com/watch?v=f5BHl9i_Q4o                                                                           | video, Totally Tabled, 2025-02-18      | 2 Order cards in the starting deck (12:34), a full Harbinger game, order of play in a turn             | transcript read, solo, corrects its own errors on screen |
| S7  | https://rulespal.com/unstoppable/faq/boss-setup-threats-before-or-after-shuffle                                       | FAQ, quotes the publisher on BGG       | deal the threats first, then shuffle in the boss cards                                                 | secondhand                                               |

S1 was read in full. The Harbinger rules come from its boss mat and Order cards, which S1 pictures at readable size.

**Art.** Every picture in `two-players.typ` is cropped from S1 by `art.sh` at build time. The crops are Renegade's, so git ignores them and only the script is committed.

## House rules and common confusions

**House rules**

- S4 skips the danger marker's first move, and ignores enemy health added by upgrades. One reviewer, no test reported. On the back as fan-made

**Common confusions**

- A wounded threat still deals full damage (S1 p. 10, S3). Step 3
- The on-deck threat can be hit, and its Fast and Taunt already apply (S1 p. 9, S3). Step 3 and back
- Armor and unspent action points go every turn (S1 p. 10, S3). Step 4
- Levelling up discards allies as well (S1 p. 12, S3, S4). Step 6
- Upgrades strengthen the enemy side too (S1 p. 6 and 10, S3). Step 2
- The fourth use of one effect in a turn removes the card (S1 p. 8, S3). Back

**Rulebook contradiction.** Page 7 and the player mat refresh allies in Upkeep. Page 9 says the next Cleanup Phase. The sheet follows page 7, since it is the step-by-step list.

**Danger track.** The 14 rounds and the skull values in `two-players.typ` are counted from the mat pictured on S1 p. 11, skipping the two green spaces.

**Choosing cards.** The advice in `two-players.typ` follows from the rules and from the order of play in S5 and S6. It is ours, not the designer's.

## Gaps

- The Triumvirate and Duomo's Menace mats, including setup on the back of each mat
- The back of the Harbinger mat: the size of its threat deck, and whether two players shuffle in 2 Order cards each. S5 and S6 show 2 for one player
- A Fast card on top of the deck after the Order cards are shuffled in. S1 p. 18 wants a non-Fast one on top during setup, and one FAQ answer calls it harmless but unconfirmed
- Unread: S2 in full, the Kickstarter FAQ (HTTP 403), and the Board Game Quest review (verification page)

## Scores

The 8 items in `write-teach` are blank until a real teach.
