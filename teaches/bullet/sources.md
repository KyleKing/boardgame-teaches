# Bullet sources (Heart and Star, one teach)

Raw excerpts live in `research/cache/bullet/` (gitignored). Retrieved 2026-12-16.

| id  | URL                                                                                                                       | type                                                                    | supported                                                                                                        | trust                        |
| --- | ------------------------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------- | ---------------------------- |
| S1  | <https://cdn.1j1ju.com/medias/1d/21/e4-bullet-rulebook.pdf>                                                               | rulebook (third-party host, PDF dated 2020 to 2022, no printed version) | every rule on the sheet, roster, difficulty, modes, FAQ                                                          | official                     |
| S2  | <https://desktopgames.com.ua/games/7938/Bullet_Star_Rulebook_eng.pdf>                                                     | rulebook (Bullet★, PDF 2021 to 2023)                                    | 5 to 8 player rule, text differences used in patches                                                             | official                     |
| S3  | <https://www.youtube.com/watch?v=F059WYV9U-Y>                                                                             | video (MyklSkeleton, "How to Play BULLET")                              | teaching order, the two basic actions, use-it-or-lose-it AP, wait-to-maximize clears, Heart as the simpler start | fan                          |
| S4  | <https://icv2.com/articles/news/view/51190/asmodee-will-release-bullet>                                                   | press                                                                   | Star is a standalone, compatible with Heart, 2022-06-24                                                          | official (publisher release) |
| S5  | <https://icv2.com/articles/news/view/54927/add-new-heroines-bullet-orange>                                                | press                                                                   | Orange contents, date, requires Heart                                                                            | official (publisher release) |
| S6  | <https://www.miniaturemarket.com/bullet-paw-expansion-l99-blt04.html> and sibling listings for BLT02, BLT05, BLT07, BLT08 | retailer listings                                                       | expansion heroine blurbs, SKUs, "needs Heart or Star", Gamefound update titles                                   | official copy, secondary     |
| S7  | <https://boardgamequest.com/bullet-review>                                                                                | review                                                                  | Star roster, easy and hard split                                                                                 | opinion                      |
| S8  | <https://opinionatedgamers.com/2025/10/05/dale-yu-review-of-bullet%e2%98%85/>                                             | review                                                                  | series shape, rulebook is hard to learn from                                                                     | opinion                      |

## What exists

- Bullet♥︎ (L99-BLT01), BGG [307305](https://boardgamegeek.com/boardgame/307305/bullet-love). Kickstarter 2020, 8 heroines. The user's link, BGG 343844, is Bullet★, not Bullet♥︎.
- Bullet★ is a standalone sequel with the same rules and 8 new heroines. See `teaches/bullet/`.
- Expansions need either base: Orange (BLT02), Paw (BLT04), Palette (BLT05), Orange+ (BLT07), Fan (BLT08). BLT06 was not identified.

## Not verified

- No BGG page was readable (403 to WebFetch). Gamefound and Kickstarter page bodies are JavaScript-rendered, only update titles were read.
- No expansion rulebook was found. All expansion rules in `patches.typ` are blurbs and carry gaps.
- Starting intensity, AP, life, and sight depth per heroine were not stated in text.
- The deluxe wooden bullet pack exists (S3) and changes components only.

## Bullet★ specifics

Bullet★ is a standalone sequel in the same ruleset. It has its own bullets, bags, boards, and eight new heroines and bosses (S4), and a reviewer calls the gameplay identical to Heart (S7). The Star rulebook's loop, phases, and modes match the Heart text. It adds a 5 to 8 player rule and some clarifications. It is compatible with Heart. BGG [343844](https://boardgamegeek.com/boardgame/343844/bullet) is Bullet★. Bullet♥︎ is [307305](https://boardgamegeek.com/boardgame/307305/bullet-love).

### Not verified (Star)

- The heroine pages of the Star rulebook are images. Roster abilities come from one review (S7) and the FAQ (S2), so heroine boards need a check.
- No BGG page was readable (403 to WebFetch).
- Whether the Star wording changes or clarifies the Heart rules.

## House rules and common confusions

Searched 2026-12-16: reddit JSON (blocked), WebSearch (no reddit or BGG thread surfaced), publisher FAQ (only the rulebook FAQ, S1/S2), review sites, RulesPal. No publisher errata page was found. No designer-endorsed house rule was found.

| id  | URL                                                                                                                                                                                   | type                           | supported                                                                                                      | trust                                    |
| --- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------ | -------------------------------------------------------------------------------------------------------------- | ---------------------------------------- |
| S9  | <https://rulespal.com/bullet-heart/faq>                                                                                                                                               | FAQ aggregator (146 questions) | confusion points below, timer variants, held clears, mixing tokens. Each answer labelled rulebook or community | fan (rulebook-labelled entries match S1) |
| S10 | <https://whatsericplaying.com/2025/01/13/bullet-star/> and <https://boardsandbees.wordpress.com/2020/05/18/0960/> and <https://zatu.com/en-us/blogs/reviews/bullet-board-game-review> | reviews                        | Current vs Sight mix-up, timer is optional and only buys first pick of powerups, rulebook split                | opinion                                  |

### House rules (all `°`, none official)

- Play without the timer. Rulebook already says no timer in the first game. RulesPal community consensus says solo, co-op, and Teams are built without one, and the only gain from speed is first pick of powerups (S9, S10). Trust: fan
- Hold cleared bullets and pass them to the left neighbor at End Phase instead of as you clear. Tables accept it, the rule text says as you clear (S9). Trust: fan
- Add a timer to solo or co-op for pressure (S9). Trust: fan, one source
- Play 5 to 8 by merging a Heart and a Star set (S9 community, S2 rulebook states it for Star). Trust: official for Star rulebook, fan for the detail
- Not found: handicaps, bag or hand variants, bullet-removal tweaks. No BGG threads were readable.

### Common confusions (heroine-agnostic)

- Current (bag you draw from) is not Sight (board you place into) (S10)
- A drawn bullet must be placed before anything else, and every bullet in your Current must be placed before End Phase (S9, rulebook)
- Only bullets on clear spaces leave. Bullets that form the pattern stay, so one arrangement can serve many patterns (S9, rulebook)
- Clear spaces and blank distance spaces are not requirements. Dotted empty-space circles are (S9, rulebook plus a designer ruling named in S9)
- No replacement pattern after using one. Refill is End Phase only (S9, rulebook)
- Stars are mandatory, fire once per star cleared, and fire on any clear including powerups (S9, rulebook)
- One move action moves one space. Two spaces cost double. Failed moves are allowed. Boss effects, not your own moves, may push you into the hitbox (S9)
- Intensity rises 1 per round plus 1 for each heroine who lost that round only (S9, rulebook)
- Whoever finishes first takes first powerup, so speed only matters there (S9, S10)

### Unread (BGG and others)

- BGG forum: <https://boardgamegeek.com/boardgame/307305/bullet-love/forums/0> and <https://boardgamegeek.com/boardgame/343844/bullet/forums/0>. Extract: house rules, handicaps, timer variants, rule disputes
- BGG files tab for both games, fan reference sheets
- Level 99 Discord (the developer points players there) and <https://www.level99games.com/bullet> (heroine music timers)
- reddit r/boardgames and r/Bullet threads, blocked to curl
- RulesPal community answers cite forum posters (mnmkami, ChibiDemon, VictorViper, radarek) whose original posts were not read
