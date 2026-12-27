# Forest Shuffle sources

Raw notes live in `research/cache/forest-shuffle/<id>-*.md` (gitignored). Retrieved 2026-12-16.

| id  | URL                                                                                                                                          | type                              | supported                                                        | trust                        |
| --- | -------------------------------------------------------------------------------------------------------------------------------------------- | --------------------------------- | ---------------------------------------------------------------- | ---------------------------- |
| S1  | https://www.lookout-spiele.de/upload/en_forrestshuffle.html_Forest_Shuffle_175_Rules_EN_WEB_260209.pdf                                       | rulebook (base, 260209)           | goal, setup, turn, scoring, base removal 30/20/10/0              | official                     |
| S2  | https://lookout-spiele.de/upload/en_forestshufflealpine.html_Forrest_Shuffle_Alpine_185_Rules_EN_WEB_240116.pdf                              | rulebook (Alpine, 240116)         | Alpine setup 10 + 45/30/15/0, clarifications                     | official                     |
| S3  | https://www.lookout-spiele.de/upload/en_forestshuffleedge.html_ForestShuffle_Edge_153_Rules_EN_WEB_240424.pdf                                | rulebook (Woodland Edge, 240424)  | one and two expansion removal table, shrubs, clarifications      | official                     |
| S4  | https://www.lookout-spiele.de/upload/en_exploration.html_Mischwald_Entdeckungen_Regeln_EN_V7.pdf                                             | rulebook (Exploration, V7)        | solo counts 30/55/90, special caves, new and rare cards          | official                     |
| S5  | https://en.doc.boardgamearena.com/Tips_forestshuffle                                                                                         | bga-tips                          | strategy signposts, balance remarks                              | fan                          |
| S6  | https://forum.boardgamearena.com/viewtopic.php?t=32392                                                                                       | bga-thread                        | 2P strategy claims                                               | fan                          |
| S7  | https://forum.boardgamearena.com/viewtopic.php?t=32292                                                                                       | bga-thread                        | deer too strong, proposals, publisher reply (pages 1 and 3 only) | fan, with one publisher post |
| S8  | https://forum.boardgamearena.com/viewtopic.php?t=40996                                                                                       | bga-thread                        | both-expansion setup, publisher on house rules                   | publisher posts, fan replies |
| S9  | https://forum.boardgamearena.com/viewtopic.php?p=186702                                                                                      | bga-thread                        | counters to deer/wolves/marten                                   | fan                          |
| S10 | https://forum.boardgamearena.com/viewtopic.php?p=232559                                                                                      | bga-thread                        | tier list, butterflies with both expansions                      | fan                          |
| S11 | https://forum.boardgamearena.com/viewtopic.php?p=247809                                                                                      | bga-thread                        | homebrew balance ideas                                           | fan, untested                |
| S12 | https://boardgamegeek.com/thread/3173973 , /3146605 , /3765014                                                                               | bgg-thread, search summaries only | wolf and deer house rules, guide                                 | fan, not read directly       |
| S13 | https://www.youtube.com/watch?v=qV4KAs1cZLE                                                                                                  | video (Meeple University)         | teach order, mushrooms, sapling, clearing                        | opinion                      |
| S14 | https://www.youtube.com/watch?v=JYMnMZNg7mw                                                                                                  | video (kovray)                    | teach order                                                      | opinion                      |
| S15 | https://boardgamegeek.com/thread/3250577 , /3171134 , /3173208 , /3298993 , /3509679 , /filepage/281986/forest-shuffle-goal-cards-unofficial | bgg, unread (403)                 | only the description relayed by the requester                    | fan, unverified              |

Claims relayed by the requester and not checked against a page: the Miura three-group goal-card variant, and the breakpoint argument in thread 3250577.

## House rules and common confusions

| id  | URL                                                                         | type                 | supported                                                      | trust                |
| --- | --------------------------------------------------------------------------- | -------------------- | -------------------------------------------------------------- | -------------------- |
| S16 | https://www.lookout-spiele.de/en/games/forrestshuffle.html                  | publisher FAQ        | mulligan removed, cave only via Bear and Raccoon, solo variant | official             |
| S17 | https://en.doc.boardgamearena.com/Bugsclarification_forestshuffle           | bga-doc              | free placement gives no effect or bonus, shrubs are not trees  | fan                  |
| S18 | https://en.boardgamearena.com/bug?id=106642                                 | bga-bug (snippet)    | sapling is not a tree species                                  | fan, quotes rulebook |
| S19 | https://zatu.com/blogs/how-to-play/how-to-play-forest-shuffle               | review (snippet)     | free choice of first player as a casual variant                | opinion              |
| S20 | https://forum.boardgamearena.com/viewtopic.php?p=233382                     | bga-thread (snippet) | Dormouse on a shrub scored no points, intent unclear           | fan, unconfirmed     |
| S21 | https://www.avclub.com/forest-shuffle-is-easy-to-play-but-hard-to-play-well | review (snippet)     | end scoring is long and error prone                            | opinion              |

Reddit (old.reddit.com .json and search) returned nothing usable and no thread surfaced in web search. Reviews and rulebook mirrors (Zatu, Meeple Mountain, RulesPal, officialgamerules) contained no house rules beyond the ones below.

House rules found

- Choose the first player freely instead of the last forest walker (S19, casual variant, trust low, not in the teach)
- Pick your own card count when mixing expansions (S8, publisher allows it, already marked in `patches.typ`)
- Deer, wolf, and butterfly fixes are already in `balance.typ`

Common confusions

- Free placement from an effect or bonus triggers no effect and no bonus (S5, S17). In the teach back page
- Shrubs are not trees, so tree-only cards skip them (S3, S17). In `patches.typ`
- A sapling has no species and never counts as a tree type (S18). In the teach back page
- No mulligan for a hand without trees, fixed from `#gap` to official (S16). In the teach back page
- The bonus needs every payment card to share the played card's tree colour, with either half of a split card counting (S1, rulebook mirrors). Already in the teach
- Cave cards come only from Bear and Raccoon (S16). Already in the teach
- End scoring is long, so errors creep in (S21). No teach change

Unread BGG pages for the main session: the S12 and S15 threads, plus any rules-question thread for the shrub Dormouse ruling (S20).

## All expansions and card removal (2026-12-27)

| id  | URL                                                                                                                | type                             | supported                                       | trust    |
| --- | ------------------------------------------------------------------------------------------------------------------ | -------------------------------- | ----------------------------------------------- | -------- |
| S23 | https://www.lookout-spiele.de/upload/en_forrestshuffle.html_Forest_Shuffle_175_Appendix_EN_WEB_260518.pdf          | card appendix (260518)           | copies of every card in every set, card scoring | official |
| S24 | https://www.lookout-spiele.de/upload/en_forrestshuffle.html_Mischwald_Draft_EN.pdf                                  | variant sheet (Draft mode, 2024) | draft steps and its own removal table           | official |

Card counts and odds in `all-expansions.typ` are computed from S23 by `scripts/odds.mjs`. Deck sizes without winter cards: base 158, Alpine 36, Woodland Edge 36, new and rare 15.

**What is ours.** Every trim on that sheet is our proposal, marked `°`, and untested. The only claim behind the deer trim is arithmetic: it matches the number of deer and wolves expected with both expansions. It does not show that the game is then balanced.

**Gaps**

- S24 gives one column for "with expansion". It does not cover two expansions or the new and rare cards, or say whether the 10 unseen cards are extra
