# HANDOFF

Append-only. Add new entries at the bottom under a dated heading. Do not edit earlier entries.

## 2026-12-26: Looot rules research

### State

Research is done and the answer was delivered in chat. No repo files were modified for this task.

Question from Kyle: can a watchtower with all its tiles removed still link two other watchtowers, does connecting a third watchtower give only the two new tiles, what else needs house rules, and how could end scoring be more fun.

### Findings

Official source: [Gigamic Looot rules](https://export.gigamic.com/wp-content/uploads/2024/01/GIGAMIC_LOOOT_RULES.pdf) (read in full).

- Watchtower rule: connect two Watchtowers with your Vikings, take 1 tile for each. Recapture is allowed only by connecting to a different Watchtower.
- Reserve shortage: "you just take the remaining tiles" (including none). A full Fjord blocks taking tiles.
- The rulebook never removes a Watchtower from the map when its reserve runs out. My reading is that an exhausted Watchtower still works as a link and anchor, and you take whatever tiles remain. This is an interpretation, not an official ruling.
- Third tower: the rulebook's Ragnar example gives 1 tile for the new tower and 1 for the tower it linked to (2 total). A literal reading could allow 3. Recommend a stated house ruling of 2.
- The BGA bug page ([id 75126](https://en.boardgamearena.com/bug?id=75126)) was not read and may concern a different game. Do not cite it.

Unsettled by the rulebook:

- Whether "different watchtower" is tracked per tower or per pair, and that it has no physical marker
- Whether an exhausted-reserve capture still counts as a partner for later repeat captures (I lean yes)
- Order of resolution when one placement triggers several captures (suggest Houses, then Watchtowers, then Castles)
- Whether one Viking may count toward chains for two Castles (the Hilda example suggests yes)
- Whether a Shield's second Viking triggers capture checks for both placements
- Full Fjord silently forfeits captures, and forced tile placement can block Longship or Construction Site adjacency

Scoring ideas (all untested, my own):

- Score one category at a time with a running tally
- Soften the -5 per unfilled Longship (for example -3, or capped)
- Keep a public running tally of per-category scores
- Give leftover Axes a small value
- Add per-category majority bonuses or a secret end-goal card

### Next steps

1. Ask Kyle which house rulings to adopt: empty-watchtower linking, third-tower count of 2, capture resolution order, and one scoring tweak to playtest.
1. With Kyle's go-ahead, add the adopted rulings to the edge-case table in `exports/looot-teach-card.md` (the watchtower row exists but does not cover reserve exhaustion or the third-link case).
1. Mirror them in `teaches/looot/looot.typ` and record the rulebook gaps and sources in `teaches/looot/sources.md`.
1. Playtest the chosen scoring variant and record the result here before treating it as a rule.

### Constraints

- Do not stage, commit, or push. Kyle handles version control.
- Label anything not in the official rulebook as a house rule or interpretation.
- Scratch files (`rules.pdf`, `rules.txt` under the session scratchpad) are disposable. Re-download the PDF from the link above if needed.
- Unrelated working-tree changes exist (`research/README.md`, `research/07-visuals-and-fan-improvements.md`, `.claude/skills/write-teach/`, `take-home-picker/`, `teaches/moon-colony-bloodbath/`). Leave them alone.

## 2026-12-26: Teach sheets, house rules, and render pass

### State

All teaches are committed and the tree for this work is clean (latest `0503e8e docs(7-wonders-duel): add house rules, rulebook fixes, and sources`). `mise run build` compiles every teach to `out/<game>.pdf` (or `out/<game>-<file>.pdf` for extra files such as `patches.typ`), and `mise run export` copies the PDFs to iCloud Drive for Preview on the iPad. Each game under `teaches/` has a `sources.md`, and cached source text lives in `research/cache/<game>/` (gitignored).

New teaches: `forest-shuffle` (plus `patches.typ` and `balance.typ`), `veiled-fate`, `take-time`, `set-a-watch`, `deception`, `bullet` (Heart and Star merged, with `patches.typ` for Star-vs-Heart, Orange, Orange+, Paw, Palette, Fan), `gather-your-party`, `cavern-shuffle`. Older teaches updated with house rules and rulebook fixes: `wavelength`, `decrypto`, `looot`, `long-shot`, `pax-pamir-2e`, `risk-europe`, `7-wonders-duel`. The research skill is `.claude/skills/find-teach-sources/`.

Page counts: Forest Shuffle 3 (patches 3, balance 3), Veiled Fate 3 (patches 4), Take Time 3 (patches 1), Set a Watch 6 (patches 2), Deception 4 (patches 2), Gather Your Party 4 (patches 1), Cavern Shuffle 4, Bullet 4 (patches 3), 7 Wonders Duel 2.

### Open items, in priority order

1. Verify fan-level rulings. Most house rules rest on RulesPal relays of publisher or BGG replies because BGG returns 403 to fetchers and Reddit came back empty or blocked. The unread threads are listed in each game's `sources.md`. Ask Kyle to paste or screenshot the threads for the games they care about most, then promote or drop each `°` marker.
1. Close the remaining `#gap` markers: Mirage rules (Take Time), Camp and Items (Set a Watch), Favor Rest (Veiled Fate), difficulty and Lich turnaround (Cavern Shuffle), shield draw counts and starting intensity (Bullet). Check the printed rulebooks first, then BGG.
1. Forest Shuffle, Veiled Fate, and Set a Watch have no `°` markers. Look for community house rules once BGG text is available.
1. Check the 7 Wonders Duel Agora and Pantheon patches against Kyle's copies. Kyle plans to play both solo and with two.
1. Decide whether to fix the `°` footnote mark in `template/teach.typ`. It renders as a tiny tick that reads like an apostrophe, and a change affects every teach.
1. Wavelength's ladder still spills about four bullets onto page 2 (pre-existing). Tighten it if a one-page card matters.
1. Not every page of every PDF was viewed in Chrome. Viewed: Forest Shuffle, Set a Watch, Bullet, Veiled Fate patches, Deception 3 and 6, Cavern Shuffle 4, Wavelength, Pax Pamir. Review the rest.

### Constraints and gotchas

- Do not stage, commit, or push unless Kyle authorizes it. The incremental pathspec commits in this session were authorized for that work only. Messages are Conventional Commits, one subject line, no body, no AI references.
- The `hk` pre-commit hook reformats files after staging, so check `git status` after each commit for leftovers.
- Chrome refuses `file://`. Serve `out/` with `python3 -m http.server 8765 --bind 127.0.0.1` and open `http://127.0.0.1:8765/`. A server may still be running on 8765, so ask Kyle before stopping it. Rasterized pages and contact sheets are in `out/review/` (gitignored). Remove them only with Kyle's go-ahead, because a glob `rm` was blocked earlier.
- Chrome's PDF viewer ignores `#page=N`. Rasterize with `pdftoppm -r 110` for review.
- `javascript_tool` returns "[BLOCKED: Cookie/query string data]" on BGG long text. `get_page_text` returns one post per page. Do not work around the block.
- Confirm game titles before naming files, because Kyle may mistype them (see memory `feedback-confirm-game-titles`).
- Prose rules: Oxford comma, no em or en dashes, no semicolons joining clauses, no "not X but Y", no marketing words, no emoji, they/them for people.
- Subagents run on Sonnet, one at a time against this checkout, no git worktrees, no markdown or research output in the scratchpad.
- Unrelated working-tree changes from other sessions exist (`research/README.md`, `research/07-visuals-and-fan-improvements.md`, `.claude/skills/write-teach/`, `take-home-picker/`, `teaches/moon-colony-bloodbath/`). Leave them alone.

## 2026-12-26: Visual and fan-improvement research, next steps

### State

The research is written up in `research/07-visuals-and-fan-improvements.md` and indexed in `research/README.md`. Neither is committed. Four Sonnet agents covered visual rulebooks, the ten games Kyle named, fan tools, and theme and strategy presentation. The agent reports were not saved anywhere, and the chapter is the only record. The tk milestone `bt-szs7` is still open, and both child goals are closed.

Evidence is uneven. BGG sits behind a Cloudflare check for fetch and Chrome, so every BGG claim is a search snippet. The chapter tags each source as opened or snippet-only.

Strongest findings:

- Root and Fantasy Flight split a learn book from a reference book, which matches the repo's front/back split
- Dune: Imperium and Twilight Imperium put the reminder on the component, so the teacher points instead of speaking
- `mcb.games.dev/manual/en` is a small app (19-page paged manual, section rail, card gallery, scientist picker with bio and quote), the closest model to Kyle's goal
- Theme and strategy support is thin but usable: a pitch before mechanics, a hook kept apart from the rules teach, named paths for strategy, a three-sentence debrief

### Next steps, in priority order

1. Kyle decides which template changes to build. The chapter lists eight, ranked. The first three are a `point` block for "point at this component" lines, a one-sentence `pitch` slot above the goal (with a "do not mention yet" list), and a `paths` box naming three to five ways to play and what each pays off, never a recommended move. Edit `template/teach.typ` and `docs/teach-format.md` together, and check that every existing teach still builds with `mise run build`.
1. Pilot the changes on one game before rolling out. Moon Colony Bloodbath is the best candidate because its source site is the model. Pax Pamir 2e is the second, for the one-labeled-card-diagram idea.
1. Add one labeled diagram per sheet (setup callouts or card anatomy) as an image reference. Decide the asset location first, since `take-home-picker/img` already holds images.
1. Add a version and checked-on stamp plus rule-number citations to the reference half of each sheet. Take the date and source from each game's `sources.md`.
1. Add a debrief card (result and cause, one learning, next move, skip if anyone is drained) and fold it into the post-teach improvement loop in `research/06-evaluation.md`.
1. Extend the 12-point rubric in `research/06-evaluation.md` only if the pilot shows a gap, such as "uses components instead of narrating" or "has a pitch". Do not extend it speculatively.
1. For the interactive build in `docs/interactive-delivery.md`, test the Moon Colony Bloodbath shape (section rail, card gallery, flavor per role) against the `7-wonders-duel` render path.
1. Fill the research gaps. A human needs to open the Wingspan, Cascadia, Azul, Heat, and Root Learn to Play PDFs in a viewer, since the research tools could not read their layouts. Ask Kyle to paste or screenshot the BGG Files pages for Pax Pamir 2e (aids by Crestfallen, calvinc71, senorcoo), Castles of Burgundy (the two-page "Setup Refresh & Player Aid"), and Moon Colony Bloodbath (the two-page aid).
1. Zoo Vadis, Veiled Fate, and Unstoppable have almost no third-party material, so their Teaches are original work. Do not pad them with borrowed devices.
1. Tension curves, decision trees, and conversion maps had no sources as teaching tools. If added, label them experiments in the sheet and test one at a real table.

### Constraints and gotchas

- Do not bypass the BGG Cloudflare check. Ask Kyle to paste threads instead
- Do not stage, commit, or push unless Kyle authorizes it. Messages are Conventional Commits, one subject line, no body, no AI references
- `research/07-visuals-and-fan-improvements.md` and the `research/README.md` index line are mine and uncommitted. The other uncommitted paths (`.claude/skills/write-teach/`, `take-home-picker/`, `teaches/moon-colony-bloodbath/`) come from other sessions, so leave them alone
- Subagents run on Sonnet, one at a time against this checkout, no git worktrees
- Prose rules: Oxford comma, no em or en dashes, no semicolons joining clauses, no "not X but Y", no marketing words, no emoji, they/them for people
- The chapter's per-game table is thin by design. Do not add claims that lack an opened source
