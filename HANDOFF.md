# HANDOFF

What is open, and what to know before touching it.
Last updated 2026-12-29. Pruned on 2026-12-27 at Kyle's request. Finished work was removed, and the older text is in git history.
Prune finished items as you go, and keep decisions and open questions.

Moved out: `docs/polling-tool.md` (a separate tool) and `docs/scoring-and-simulation.md`.

## Monday, 2027-01-04

Kyle asked to pick these up then. Each has a `tk` reminder.

1. **Photos.** Set a Watch, Veiled Fate, Unstoppable, and Risk: Europe, all in the first section of `docs/scans-needed.md`
1. **First test.** Kyle hasn't chosen. The shortest is Set a Watch, steps 1 and 2 of its `testkit.typ`, about 50 minutes solo
1. **Reddit.** The Chrome extension blocks Claude there, in its side panel too, so a signed-in browser doesn't help. Kyle is setting up [reddit-cli](https://github.com/alceal/reddit-cli), and Reddit's app page answers `Max clients have been reached`. Keep its keys out of chat and this repo. Until then, Kyle can paste threads

## Questions for Kyle

1. **Forest Shuffle.** Try the butterfly trim or Draft mode first? Both are in `all-expansions.typ`. Nothing there is tested
1. **The `°` mark.** It renders as a tiny tick that reads like an apostrophe. Changing it in `template/teach.typ` affects every teach
1. **Clank! expansions.** Which ones do you own, if any?
1. **Visual guides.** Trigger cards on the board, or the iPad table view? `docs/visual-guides.md` has both, and how to compare them
1. **Template ideas from chapter 7.** Which to build: `point`, `pitch`, `paths`, version stamp, debrief card
1. **Scoring app.** The five decisions at the end of `docs/scoring-app.md`

## New on 2026-12-29

- `set-a-watch/growth.typ`: a five-round game with Borrowed strength (killed Creatures fight for you once, then return in the finale), Items in place of the Merchant, permanent character paths that also strengthen the enemies, shared Momentum, a choice of Locations, and one table page for setup, rounds, and pausing. Unplayed
- `set-a-watch/testkit.typ` and `ideas.toml`: the same kit as Risk and Veiled Fate, with eight steps, seven of them solo. Borrowed strength is the first growth rule to try
- `scripts/set-a-watch-sim.mjs`: whole games, tuned to win rates people report on BGG. It treats every Ability card alike
- `docs/visual-guides.md`: Sky Team setup cards, Clank! trigger cards, and an iPad table view, with ideas for an app. None used at a table. The table view was opened in desktop Chrome, and not yet on an iPad
- `unstoppable/reference.typ`: a drawn two-player reference meant to replace the rulebook at the table. The drawing code is in `unstoppable/art/draw.typ`
- `scripts/build.sh` rebuilds only the sheets that changed, as landscape iPad pages in `out/ipad/` and folded booklets in `out/print/`. Only the iPad pages go to iCloud Drive. PDFs that no sheet builds go to the Trash, and copies with notes on them go to `annotated/`. On an older branch it can replace newer copies, so compile to a scratch folder there. `docs/outputs.md` has the comparison and the reasons. Not yet looked at on an iPad, or printed
- Every printout has a version, and `mise run changes <game> <version>` shows what changed since

## New on 2026-12-28

- `veiled-fate/veiled-fate.typ` and `patches.typ`: a missing rule (two slots sharing one icon), every God Power cost, and rulings from the designer. Two gaps closed
- `veiled-fate/practice.typ`: a scripted one-Quest demo, a rehearsal ladder, two-handed play, and eight questions for a listener
- `veiled-fate/rivals.typ`: a card-driven solo opponent with a hidden Demi, and cut-out cards. Balanced in simulation, unplayed
- `veiled-fate/testkit.typ` and `ideas.toml`: the same kit as Risk, with two boards to replay
- `scripts/veiled-fate-sim.mjs`: whole games, with Hadria, Servants, and the Rivals. It guesses the mix of the Fate deck and stands in for 21 unread Quests

## New on 2026-12-27

- `clank`: the Master Thief Edition, with Wandering Monsters, player counts, and a table for people who know the 2016 edition. Written from the full official rulebook, then checked by a second reader
- `docs/scans-needed.md`: every photo or page a sheet still needs, by priority
- Looot: your rulings adopted, in their own `°` section. Harmonies was removed, since the game is leaving the collection. Git history has the three spikes and the notes
- New teaches: `sky-team` (with every module, Turbulence, and a flight table), `fantasy-realms` (with Cursed Hoard, promos, and Chaos Realms, now in `archive/`), and `unstoppable` (solo and two players). All were written from the full official rulebooks. A second reader then checked them against the rulebooks, and its fixes are in. None has been taught yet, so the Likert scores are blank
- `forest-shuffle/all-expansions.typ`: removal counts for all four sets, what mixing does to deer and butterflies, two optional trims, and the publisher's Draft mode
- `risk-europe/patches.typ`: 2 and 3 player setup, city bonuses, and battle odds
- `risk-europe/pace.typ`: two house rules on trial, two coronations or the race with a stop, plus a timing log. Chosen with `scripts/risk-europe-sim.mjs`, unplayed
- `risk-europe/regent.typ`: a card-driven opponent for solo play or empty seats, cut-out cards, and uses for a second Risk box. Balanced in simulation, unplayed
- `risk-europe/ideas.toml`: every house rule considered, with its status, reason, and drop rule. Retired ideas stay, so nobody tests them twice
- `risk-europe/tonight.typ`: a three-player evening on the iPad, official rules plus the round 8 stop, with picture pages for battles and movement. The art is in `risk-europe/art/`
- `risk-europe/free-cities.typ`: 12 half-letter pages of house rules for two or three players, all on one grid. The round is on the cover, and what changed from the official game is on the back. The printed one folds from 3 letter sheets in color, and the iPad one puts each page in two columns. An H on a shield marks every rule we changed, and the cover has boxes to tick for the variants. The medieval look is in `art/theme.typ`: line art, pale tints, and titles in Pirata One from `template/fonts/`. The pages live in `art/booklet.typ`, and the build stops if one overflows. Rules: guarded cities in place of the mercenaries, permanent crowns for taking a player's city, dealt cities, mixed starting armies, archers that shoot from next door, 5 dice against 3 in the General Attack, archers or Siege Weapons on a Siege Assault, and six rounds
- `risk-europe/reference.typ`: a card for each player with the round, costs, and battle ranks, four to a sheet. It replaces the reminder cards in the box, which don't match the house rules
- `risk-europe/solo.typ`: rival kingdoms for the free cities rules, alone or in an empty seat. Rivals use their own order cards, judge strength, use archers and Siege Assaults, and follow one of four rulers. Tuned in simulation, with four difficulties, unplayed. `regent.typ` stays for the official four-kingdom setup
- `risk-europe/score.typ`: a score sheet for one game, two to a page. `army-boxes.typ`: a box for each city, for armies that don't fit on the map
- `risk-europe/testkit.typ`: letter pages to annotate on the iPad, with a battle bench, four mid-game boards, a game log, and a verdict page printed from `ideas.toml`. Its free cities section tests solo play, loot dice, and barbarian camps
- `pax-pamir-2e`: corrections from a second rulebook check, plus `goal-cards.typ`, a printable set of six optional goals
- `scripts/odds.mjs` computes every percentage and expected count on the Risk and Forest Shuffle sheets
- `template/render.typ` now labels house rules as house rules. Before, anything not marked `fan` printed as official

## Next steps, in priority order

1. Risk: Europe: the first game ran 24 minutes a round. Play `free-cities.typ` next, and write down the time after each round. To learn it alone first, play two rounds of `solo.typ`, which is step 1 of the free cities section in `testkit.typ`. Then work through `testkit.typ` from step 1. Copy each verdict into `ideas.toml`, add a `[[log]]` entry, and move a rule to a sheet only when its status becomes `trial`
1. Set a Watch: work through `testkit.typ` from step 1, and log each session in `ideas.toml`. Co-op comes last
1. Veiled Fate: run the demo in `practice.typ` with the real cards, then record one take of the teach. Count the Fate cards while the box is open
1. Teach one of the new sheets, score the 8 Likert items in its `sources.md`, and treat any item below 4 as a fix
1. Compare the trigger cards and the table view on Clank!, then build only the winner for a second game
1. Pax Pamir: play once with the goal cards face up, then note whether new players said their choices were their own
1. Read the Risk pages in `docs/chrome-reading-list.md` with Claude in Chrome, starting with House rules 2018 and the Empires discussion
1. Read these BGG threads in Kyle's signed-in Chrome, since fetch tools are blocked. The most useful first:
   - Forest Shuffle 3250577 and 3173973 (deer and wolves), and file 281986 (goal cards)
   - Clank! 1666488 ("Lack of trashing mechanics and thoughts on buying variant", if it is about Clank!), and the variants forum for the Dungeon Row
   - Unstoppable 3445029 (the designer's strategy tips)
   - Pax Pamir 2936700 (official errata) and 2396530 (variations)
   - Files pages for Pax Pamir 2e aids (Crestfallen, calvinc71, senorcoo), Castles of Burgundy ("Setup Refresh & Player Aid"), and the Moon Colony Bloodbath two-page aid
1. Work through `docs/scans-needed.md` as photos arrive, and tick each line when its `#gap` is closed
1. Clank! house rules, from BGG in Chrome. Kyle remembers a conveyor belt for the row with two players, and discard rules that improve deck building. `teaches/clank/sources.md` lists what to extract. Then write each as a `°` patch with its price and its limit, and compare the dragon attacks per round before and after with a script like `scripts/odds.mjs`
1. Check the 7 Wonders Duel Agora and Pantheon patches against Kyle's copies. Kyle plans to play both solo and with two
1. Read the Swords of the Coin forums on BGG for Set a Watch, then look for community house rules and a fan solo mode for Veiled Fate. `teaches/set-a-watch/sources.md` lists what else is unread
1. Pilot the chosen template ideas on Moon Colony Bloodbath first, then Pax Pamir. Edit `template/teach.typ` and `docs/teach-format.md` together. Decide where images live before adding a labeled diagram
1. Open the Wingspan, Cascadia, Azul, Heat, and Root Learn to Play PDFs in a viewer. The research tools could not read their layouts
1. Tighten the Wavelength ladder if a one-page card matters. It spills about four bullets onto page 2

No PRs are open. The branch `claude/keen-ptolemy-ykildg` has newer Risk: Europe work than PR #10 (the simulator, `ideas.toml`, and `sources.md`). It merges into main without conflicts, so open a PR once its session is done.

## Constraints

- Kyle commits. Do not stage, commit, or push unless Kyle authorizes it. Messages are Conventional Commits, one subject line, no body, no AI references. A cloud session loses its files when it ends, so it commits to its own `claude/` branch
- Run `mise run format`, `mise run spell`, and `mise run build` before a commit. `scripts/build.sh` globs `teaches/*/*.typ` and `archive/*/*.typ`, so files in deeper folders are not built
- Do not bypass the BGG Cloudflare check. If it appears in Chrome, ask Kyle to paste threads instead
- Label anything not in the official rulebook as a house rule or interpretation, and mark unverified values with `#gap`
- Confirm game titles before naming files, because Kyle may mistype them
- Do not pad Zoo Vadis, Veiled Fate, or Unstoppable with borrowed devices. They have almost no third-party material
- Label tension curves, decision trees, and conversion maps as experiments, and test one at a real table
- Extend the rubric in `research/06-evaluation.md` only if a pilot shows a gap
- Subagents run on Sonnet, one at a time against this checkout, no git worktrees. No notes, markdown, or research output in the scratchpad
- Leave other sessions' work alone, such as `take-home-picker/`
- Prose: Oxford comma, no em or en dashes, no semicolons joining clauses, no "not X but Y", no marketing words, no emoji, they/them for people, no trailing period on bullets

## Gotchas

- The `hk` pre-commit hook reformats files after staging, so check `git status` after each commit
- Chrome refuses `file://`. Serve `out/ipad/` with `python3 -m http.server 8765 --bind 127.0.0.1`. Ask before stopping a server already on that port
- Chrome's PDF viewer ignores `#page=N`. Rasterize with `pdftoppm -r 110`
- BGG opens in Kyle's signed-in Chrome (2026-12-29). Reddit does not, because the extension refuses it
- On BGG, forum lists read well with `get_page_text`, but on a thread it returns one post per page and `javascript_tool` is blocked on long text. Do not work around the block
- Cloud sessions have no Claude in Chrome unless a computer is connected, so BGG stays unread there
