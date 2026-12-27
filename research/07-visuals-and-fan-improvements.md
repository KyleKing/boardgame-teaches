# 7 · Visuals, theme, and fan improvements

Chapters 1 to 6 treat a Teach as a spoken script. This chapter asks what a Teach is missing from the visual and presentation side, and what fans and publishers have built around rulebooks that a Teach could borrow.

Evidence is uneven. Four research passes ran on 2026-12-22 (visual rulebooks, the ten named games, fan tools, theme and strategy presentation). Tags: [opened] means the page was fetched or viewed, [snippet] means a search result only. BGG sits behind a Cloudflare check for both fetch and Chrome, so every BGG claim here is [snippet]. Nothing was found for several items the request named, and those gaps are listed at the end instead of filled with guesses.

## Findings that matter

### 1. The learn/reference split is the strongest visual device

Root ships a Learning to Play booklet (illustrated, gradual) and the Law of Root (sectioned reference), and the Law wins conflicts. Fantasy Flight does the same. [GeekDad](https://geekdad.com/2024/08/the-problem-of-board-game-rulebooks/) [opened] names the split as the fix for rulebooks that teach badly and look up badly. This repo already splits front and back, so the gain is making the split visible: label each block "say" or "look up" and keep lookup material (scoring tables, edge cases) off the spine.

### 2. The teacher points instead of speaking

NN/g's [usability heuristics for board games](https://www.nngroup.com/articles/usability-heuristics-board-games/) [opened] apply recognition over recall: put the reminder on the component. Twilight Imperium prints a quick reference on each command sheet. Dune: Imperium prints agent icons on cards that match symbols on the board, so a card shows where it can go ([Geeky Guide](https://www.geeky-guide.com/board-games/dune-imperium) [snippet]). A Teach line can say "match the card icon to a board space" and spend no words explaining either.

### 3. Metered learning beats a longer lecture

Jaws of the Lion's five tutorial scenarios, Sky Team's first flight, and Magic Maze all introduce a rule only when the player needs it ([Tabletop Bellhop](https://tabletopbellhop.com/?p=19405) [opened], [Game Developer](https://www.gamedeveloper.com/business/the-universal-inaccessibility-in-board-games) [opened]). Meeple Like Us would take "a mediocre but interactive tutorial over a good manual". This confirms the repo's coached first turn and adds the practice of writing "add X after the first turn" into the script.

### 4. Visual devices with named, checkable examples

- Setup photo with lettered or numbered callouts, paired with step text ([Entro Games](https://entrogames.substack.com/p/how-to-write-a-rulebook-for-your-board-game) [opened])
- Annotated worked example, one full turn with each step labeled (Dean Ray Johnson via [Gigazine](https://gigazine.net/gsc_news/en/20250101-boardgame-rulebook) [opened])
- Icon glossary on the last page, only for icons in the game (Stegmaier via [Wargamer](https://www.wargamer.com/board-games/stonemaier-games-best-board-game-rule-books) [opened])
- Turn flowchart or step list, bullets over paragraphs (Tabletop Bellhop praises Russian Railroads, layout not described)
- A "how this differs from the genre you know" paragraph near the top (Johnson, citing Keyflower's omission)
- Wingspan's four-action core, which the designer says fits on one page ([Stonemaier](https://stonemaiergames.com/?p=13005) [opened])

### 5. Moon Colony Bloodbath's manual is a small app

[mcb.games.dev/manual/en](https://mcb.games.dev/manual/en) [opened in Chrome] is a digital implementation. The Reference tab has a 19-page paged manual with left-rail sections (Rules, Buildings, Twists, Robots, Events, Developments, Perks, Other). Setup pairs card images with one line each. A Scientist tab lets you pick a character with a bio and quote, and the title page credits the two authors. The manual is a game screen, not a document, so the theme (the page opens in the game's own title treatment) is present while you read the rules. The page text is canvas-rendered, which is why fetch tools return only the title. This is the nearest thing found to the user's goal, and it needs no art budget: a card gallery plus a section rail plus character flavor.

### 6. Theme and hype have thin but usable support

- Open with who the players are and what they want before any mechanic ([Meeple Mountain](https://www.meeplemountain.com/articles/the-goal-of-the-game-is-to-win-how-to-teach-games-in-an-engaging-way-that-sticks/) [opened])
- A community Spirit Island page splits teaching into a hook (5 min, premise, threat, win condition, "the goal is intrigue, not competence") and the rules teach, with a "do not mention yet" list ([source](https://bfowle.github.io/spirit-island/social/teaching-methods.html) [opened]). It is community material, not official
- Cosmic Encounter's alien sheets carry a short power description meant to be read aloud to the table ([rulebook](https://images-cdn.fantasyflightgames.com/filer_public/11/c6/11c61988-bb60-428f-b614-9c3a952f070b/cosmic-encounter-rulebook.pdf) [snippet])
- Say up front that the first rounds don't count, play face up, then reset ([Meeple Mountain](https://www.meeplemountain.com/articles/tips-for-teaching-new-board-games-to-friends-and-strangers/) [opened])

### 7. Strategy without prescribing: a map of paths

Dominion Strategy names five deck types (Big Money, Slog, Engine, Rush, Combo) as a map, and says the boundaries blur ([source](https://dominionstrategy.com/2013/01/21/the-five-fundamental-deck-types-introduction/) [opened]). Spirit Island prints a complexity rating per spirit that measures effort to find a strategy, not power ([GamesRadar](https://www.gamesradar.com/games/board-games/spirit-island-review) [snippet]). Both fit the repo's rule: show what each path pays off, never say "open with X". No source was found for decision trees, tension curves, or conversion maps as teaching tools, so those would be experiments.

### 8. Post-teach

A community three-sentence debrief (result and cause, one learning, next move, skip if anyone is drained) ([source](https://bfowle.github.io/spirit-island/social/post-game-debrief.html) [opened]). Ties into the repo's improvement loop.

## Fan and publisher tools worth copying

| Tool                                                                                           | What it does                                                           | Borrow                                                                |
| ---------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------- | --------------------------------------------------------------------- |
| [Rulepop for Wingspan](https://wingspan.rulepop.com/) [opened]                                 | One rule per page, term index, filters, offline PWA                    | One-rule-per-entry lookup                                             |
| [Buttons & Bugs rules site](https://cephalofairgames.github.io/bnb-rules) [opened]             | Hyperlinked contents, version date, errata                             | A "checked against vX on date" stamp                                  |
| [TI4 rules site](https://ti4rules.github.io) [opened]                                          | Numbered, anchor-linked rule sections                                  | Stable rule numbers to cite                                           |
| [Gamers Paper, Dune: Imperium](https://gamerspaper.pages.dev/game/dune_imperium) [opened]      | Interactive at-table companion with setup guides                       | Setup guide per player count                                          |
| [Order of Gamers](https://www.orderofgamers.com/?p=28695) [opened]                             | Per-version summary and icon reference sheets, versioned               | Version tag and error tracking                                        |
| [Rally the Troops, Pax Pamir](https://rally-the-troops.com/pax-pamir/info/rules.html) [opened] | Rulebook with card-anatomy diagrams and worked examples                | One labeled card diagram first                                        |
| [Dized](https://dized.com) [snippet]                                                           | Tutorials that adapt to player count                                   | Branches resolved at select time (see `docs/interactive-delivery.md`) |
| [RulesPal FAQs](https://rulespal.com/spirit-island/faq) [snippet]                              | Question and answer entries that cite rulebook sections                | Cite section numbers in answers                                       |
| [Watch It Played](https://boardgamestories.com/learn-to-play/dice-throne/) [snippet]           | Index: Introduction, Setup, Overview, Turn, End, Tiebreakers, Variants | A fixed section order                                                 |
| BGG Files, Castles of Burgundy Special Edition [snippet]                                       | A two-page "Setup Refresh & Player Aid"                                | A one-page setup refresh                                              |
| [Meeple Like Us teardown](https://www.meeplelikeus.co.uk/castles-of-burgundy-2011/) [opened]   | Calls the rulebook "an information dump" with icon-heavy boards        | A tile-by-tile strip as a counter                                     |

AI rules apps exist (BG Rules, RuleBot, Geek AI, all [snippet] App Store listings), with accuracy unverified. A safer substitute is five tested questions with section citations printed on the sheet.

## Per-game notes (the named list)

| Game                            | Verified                                                                                                                                                                                                                                  | Borrow                                                                                |
| ------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------- |
| Set a Watch: Swords of the Coin | Rulebook called clear with labeled component photos, but pages on combining both games run long ([Coop Gestalt](https://coopgestalt.com/2021/11/06/a-review-of-set-a-watch-swords-of-the-coin/) [opened]). Solo is a poor way to learn it | Teach characters one at a time by strength and weakness                               |
| Zoo Vadis                       | Little found. RulesPal contents list a Beginner Variant ([snippet](https://rulespal.com/zoo-vadis/rulebook))                                                                                                                              | Four actions, then the Star Exhibit win condition, with the variant as the first game |
| Veiled Fate                     | Only a sponsored tutorial playthrough found ([snippet](https://boardgamestories.com/playthrough/veiled-fate-tutorial-playthrough/))                                                                                                       | Nothing verified                                                                      |
| Risk: Europe                    | No rulebook critique found                                                                                                                                                                                                                | Teach the order deck first, since it replaces dice-versus-dice                        |
| Moon Colony Bloodbath           | Official site viewed in Chrome (section 5)                                                                                                                                                                                                | Card gallery, section rail, character flavor                                          |
| Unstoppable (original)          | Nothing beyond a RulesPal contents list                                                                                                                                                                                                   | Teach in turn order (threat phase, danger track)                                      |
| Castles of Burgundy             | Meeple Like Us panned the rulebook and iconography; fan setup aid exists (BGG [snippet])                                                                                                                                                  | One-page setup plus a tile strip                                                      |
| Clank! (Master Thief)           | No critique found. Edition adds a dragon attack on each escape or KO ([snippet](https://www.rulespal.com/clank-master-thief-edition/rulebook))                                                                                            | Teach the dragon bag as a risk meter                                                  |
| Dune: Imperium                  | Official site lists rulebooks and an "Icons and Board Spaces" aid ([opened](https://www.direwolfdigital.com/dune-imperium/resources/))                                                                                                    | Icon-matching, then the Agent/Reveal split on one card                                |
| Pax Pamir 2e                    | Card-anatomy diagrams and examples ([opened](https://rally-the-troops.com/pax-pamir/info/rules.html)). "Cards as rules" is unverified                                                                                                     | One labeled card, then every action from cards on the table                           |

## What this suggests for the template

Ranked by how directly each follows from evidence above.

1. Add a `look` or `point` block type for "point at this component" lines, distinct from `say`
1. Add a one-sentence `pitch` slot above the goal (who you are, what you want), plus a "do not mention yet" list
1. Add an optional `paths` box with three to five named ways to play and what each pays off, never a recommended move
1. Support one labeled diagram per sheet (setup callouts or a card anatomy), as an image reference
1. Put a version and checked-on stamp, and rule-number citations, in the reference half
1. Add a debrief card (result, one learning, next move)
1. Mark "add X after the first turn" gates explicitly in the spine
1. For the interactive build, try the Moon Colony Bloodbath shape: section rail, card gallery, flavor on each role

## Gaps

- Not verified (no sources found): Wingspan, Cascadia, Azul, Heat, and Root PDF layouts, Ticket to Ride, Everdell, Arnak, Brass, Ark Nova, Hegemony layouts, Dune faction art, JotL's story intro, and any use of tension curves or decision trees in teaching
- BGG threads and Files pages (Cloudflare check): Pax Pamir aids by Crestfallen, calvinc71, and senorcoo, and the Moon Colony Bloodbath two-page aid are known only from snippets
- Obscure titles (Zoo Vadis, Veiled Fate, Unstoppable) have almost no third-party material, so a Teach for them is original work
- The PDF layouts above need a human to open them in a viewer before anything is copied
