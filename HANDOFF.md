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

## 2026-12-26: Polling and cached-data tool (design, not built)

### State

Research and design only. No code was written and no repo exists yet. The research ran as three web-search agents (PR review polling, deal-monitoring tools, scraper architecture). Findings marked unverified were not confirmed by a primary source.

### Goal

Build a personal-use Python tool that serves this repo first and generalizes later.

- Deal alerts for games I want to buy under $80 landed (item plus shipping to Mexico or the US, in USD). First targets are [Warp's Edge: Viren Invasion](https://boardgamegeek.com/boardgameexpansion/321438/warps-edge-viren-invasion) and [Stone Age: The Expansion](https://boardgamegeek.com/boardgameexpansion/107576/stone-age-the-expansion). The sources are BGG GeekMarket, new want-to-trades the same day, and sites BGG doesn't aggregate or gets wrong (Game Nerdz, Noble Knight, eBay, Mercado Libre MX). BGG shows stale prices and 404 links, so the tool must check the vendor page.
- A local cache of BGG data (forum threads and game metadata) for this repo, so research like `research/cache/<game>/S1..S7` stops being hand-collected, and BGG sees one polite fetch per URL.
- Later, the same fetch-and-diff core reused for PR review polling (below).

### Architecture decisions

Stitch tiers together.

- Push sources need no polling. eBay saved-search emails, BGG subscription emails, and "notify me" restock forms land in Gmail. A mail-ingest adapter turns each email into a `Listing` event.
- Pull sources get polled only where no push exists: GeekMarket, Noble Knight, Game Nerdz, Mercado Libre MX search.
- Both tiers write to one SQLite observations table. Alert only on a change in price, availability, or currency.

Shared fetch cache (used by deals, the BGG cache, and boardgame-teaches research).

- Stores raw responses on disk keyed by URL, with ETag, Last-Modified, and a TTL. Parsing reads from the cache, so a parser fix replays without refetching.
- Mirrors the layout `research/cache/` already uses by hand.

BGG cache.

- Forum thread watcher: per game, remember the last-seen article ID and fetch only newer posts.
- Game metadata via the official XML API2. It needs a registration token, wants about 5 seconds between requests, is non-commercial, and bars AI/LLM training. Confirm the current terms text before relying on any of this (the agent read it from search snippets because the wiki returned 403).
- GeekMarket has no documented listing endpoint. Inspect "Buy a copy" in DevTools for the internal JSON call. That endpoint is unsupported and outside the API terms, so keep it to personal-scale, low-rate use.

Extraction order per adapter: JSON-LD, then `__NEXT_DATA__` or XHR JSON, then Shopify or WooCommerce APIs, then selectors (`selectolax`, `parsel`).

Validation and state: pydantic `Listing` (price, currency, availability, shipping, `fetched_at`, status enum `ok|gone|blocked|ambiguous`), canary checks per adapter (item count, price above 0, field set) so a silent zero never reads as success, and a saved-HTML fixture per adapter for replay tests.

Where AI fits: generate selectors once (Crawl4AI `generate_schema()`), cache them, regenerate on adapter failure only, and require the patch to pass the fixtures plus my review. At runtime an LLM only classifies listings that fail validation (for example "is this the Viren Invasion expansion or the base game"). No browser agents in the scheduled loop.

Runner: `launchd` timer, one short process per run, lock file, jitter, per-site rate limit, ntfy for alerts and for "solve me" prompts.

```
timer -> runner (lock, jitter, per-site rate limit, ETag)
  -> Adapter.fetch(): curl_cffi, else Patchright, else CDP Chrome
  -> Adapter.parse(): hidden JSON, then selectors (cached LLM-generated)
  -> pydantic Listing -> canary checks -> SQLite -> diff -> ntfy
mail-ingest adapter -> Listing (no fetch)
challenge detected -> ntfy "solve me" -> wait on visible Chrome -> resume
canary fails -> save HTML snapshot -> LLM proposes patch -> must pass fixtures -> human review
```

Each adapter exposes `fetch`, `parse`, and `canary_url`. The runner owns retries, rate limits, and state.

### Reuse from web-to-kindle

Source: `~/Developer/local-code/web-to-kindle/main.py` (442 lines, sync Playwright). Copy these patterns into the new repo. Decision: Python, new repo, copy patterns, no shared library yet.

- Persistent real-Chrome profile (`launch_persistent_context`, profile in `~/.cache/...`) with a human-solved Cloudflare check
- 1Password item for login (`_op_field`, `ensure_signed_in`)
- Raw HTML on disk plus a manifest (`book.json`), so reruns fetch only what is missing
- Jittered delays, a longer pause every so often, and `caffeinate` for long runs
- A failing item is logged and skipped, and the run exits nonzero naming it

It does not cover scheduling, diffing, alerting, canaries, or multiple sites. Its headful window opening every run does not suit a 3-minute poll.

### Open decision: browser strategy

Decide in the build session. Prototype both against one real login/captcha site (Game Nerdz or Noble Knight) and pick on evidence.

- Attach to my Chrome over CDP (`connect_over_cdp`, dedicated `--user-data-dir`). Quiet polling, and I solve captchas when ntfy asks. Risks: profile lock when Chrome is already open, expired sessions that look logged out. The pause-and-resume loop had no write-up, so it is unproven.
- Reuse the headful persistent context. Proven on Royal Road, simplest, but a window opens each run, so it suits a few runs a day and not every few minutes.

Prefer `curl_cffi` with no browser wherever a site allows it, and only drop to a browser on a block. Patchright is the Playwright fork to try first if a browser is needed (Chromium only, pin the version). Camoufox and Zendriver are fallbacks, and their maintenance status is unverified.

### Existing tools (do not rebuild these)

- changedetection.io (self-hosted): Playwright fetcher, scripted login steps, price and restock mode, Apprise notifications. Good for plain vendor pages. Captcha handling is unverified. Try it on Noble Knight and Game Nerdz before writing adapters for them.
- eBay: use native saved-search email alerts (this feeds the mail-ingest adapter). The Finding API is gone. The Browse API replaces it and reportedly lags 10 to 15 minutes on new listings.
- BGG wishlist alerts via boardgameprices.com: one review says it works. Unverified.
- Nothing found does the GeekMarket landed-price filter (item plus shipping, converted to USD). That is the custom part.

### PR review polling (later, then generalize)

Goal: know within 3 minutes that a review is ready, across dozens of PRs in several repos, without the GraphQL budget becoming a problem. This shares the poller shape (timer, state, diff, ntfy), so build it as the second adapter family once the board game runner works. If it holds up, the runner is the general tool.

- One batched GraphQL query every 60 to 120 seconds: `nodes(ids:[...])` over cached PR node IDs with `reviews(last:1)` and `comments(last:1)` (bots like CodeRabbit may post issue comments, not reviews).
- Expected cost is about 1 point per poll, so 30 to 60 of the 5,000 hourly points. Unverified. Check `rateLimit{cost}` on the first run.
- Refresh the PR list every 10 to 15 minutes with one `viewer.pullRequests` query.
- Optional cross-check: REST `/notifications` with `If-Modified-Since` (free `304`s, needs a classic PAT). Whether bot reviews reliably appear there is unverified.
- Skip HTML scraping of GitHub (acceptable-use policy, and the GraphQL cost makes it unnecessary), `gh webhook forward` and smee.io (dev tools), and per-repo Actions workflows (do not scale).
- Not evaluated: gh-dash, gh-notify, Octobox. Look at them before building.
- Follow the GitHub API budget section in my global CLAUDE.md (`gh-budget.sh`, `gh-spend.py`).

### Stack

Python 3.13, `uv`, `pydantic`, `curl_cffi`, Patchright or Playwright, `selectolax` and `parsel`, `extruct`, SQLite (stdlib), `pytest` with saved fixtures, `launchd`, `ntfy`. Skip Scrapy and Crawlee (built for large crawls). `pytest-recording` may not capture `curl_cffi` traffic (unverified), so use saved files at the boundary if it does not.

### Common failures to design against

- Silent zero results (canaries)
- Soft 404s that redirect to a category or search page (the BGG 404 case)
- Price semantics: sale versus list, VAT, shipping added at checkout, currency chosen by geo
- Expired sessions that look like a logged-out page
- Chrome profile left locked by another process
- Stealth forks lagging upstream Playwright

### Next

1. Pick a repo name and create it under `~/Developer/kyleking/` (I choose, then tell the agent).
1. Spike: inspect GeekMarket "Buy a copy" for game 321438 in DevTools and record the endpoint, auth, and fields in the repo.
1. Try changedetection.io on Noble Knight and Game Nerdz for the two targets before writing those adapters.
1. Build runner, Listing model, SQLite, ntfy, and the fetch cache with one adapter end to end, with a fixture and canary.
1. Add the mail-ingest adapter for eBay alerts.
1. Add the BGG thread watcher and point `research/cache/` at the shared cache.
1. PR poller as the second adapter family.

### Conflict with an earlier constraint

The 2026-12 constraints above say not to bypass the BGG Cloudflare check and to ask Kyle to paste threads. The BGG thread watcher and GeekMarket spike must respect that. Use the official XML API with a token, or Kyle's own signed-in browser session at human pace, and never a stealth fork against BGG. Resolve this with Kyle before step 2 or step 6 of Next.

### Unverified

- GraphQL cost of about 1 point per poll, and bot reviews appearing in `/notifications`
- Any GeekMarket endpoint
- changedetection.io captcha handling
- BGG API token requirement and exact terms
- Camoufox, nodriver, and Zendriver maintenance
- boardgameprices.com wishlist alert coverage
- Whether `pytest-recording` captures `curl_cffi`

## 2026-12-26: Plan for an AI-assisted scoring helper and simulation player

### State

Planning only. No code exists yet. Kyle asked for a plan to build a scoring helper for any game, built with AI help, plus a simulation player. Nothing below is decided, and every design call is open for Kyle to confirm.

### Goal as I read it

Two tools that share one per-game scoring model:

1. A scoring helper for the table. At game end, the teacher enters each player's counts (Looot tiles per category, Forest Shuffle cards, 7 Wonders Duel points by color) and gets totals, tiebreaks, and a per-category breakdown. It runs on the iPad beside the teach.
1. A simulation player. A bot plays many games (or many random end states) so Kyle can compare a house rule or scoring variant before a playtest, such as the Looot ideas from the earlier entry (soften the -5 Longship penalty, value leftover Axes, add majority bonuses).

AI writes the per-game model from the rulebook at authoring time. The tools that run at the table and in simulation are deterministic code with no model calls. That keeps results reproducible and makes every number checkable against the rulebook's worked examples.

### Proposed design

Scoring as data, next to the teach data. `docs/interactive-delivery.md` already moves teach content into `teaches/<game>/<game>.toml` with a dumb predicate language (`players`, `modules_all`, `modules_none`). Scoring should follow the same rules: one `[scoring]` table per game in that file (or a sibling `scoring.toml`, see open questions), keyed to the same module ids so a Pantheon game scores with Pantheon rules.

A small set of scoring primitives should cover most games in the repo. Resist a general expression language for the same reason the predicate doc does:

- `count × value` (a flat value per item)
- `table` (a lookup from count to points, as in set collection)
- `per_set` (complete sets of distinct items, the Looot `(base + bonuses) × quantity` shape fits here or in `formula`)
- `majority` (most or second-most of something, with tie handling stated)
- `penalty` (per unfilled slot or leftover item)
- `formula` as the escape hatch, limited to arithmetic over named inputs, and flagged loudly in the UI whenever a game uses it
- `tiebreak` (an ordered list of inputs)
- `instant_win` for 7 Wonders Duel's military and science victories, which end the game before scoring

Each scoring block carries the same provenance markers the teaches use (`official`, `°` house rule, `⟨check rulebook⟩` gap), so a variant is a module like any other and the helper shows which rule produced each line.

AI authoring loop, one game at a time:

1. Feed the cached rulebook text from `research/cache/<game>/` and the game's `sources.md` to a model, and have it emit the scoring block plus a list of the rulebook's worked scoring examples as test cases (inputs and expected totals)
1. Run the evaluator on those cases. A mismatch means the model misread the rule or the rulebook example is wrong, and both get recorded in `sources.md`
1. Kyle reviews the block once, the same way Kyle reviews a teach. Anything the model inferred rather than read gets a `⟨check rulebook⟩` marker
1. Add this as a step in the `write-teach` skill (or a sibling `write-scoring` skill) so new teaches get a scoring block by default

Scoring helper UI. A static page built from the same toml, one input per scoring primitive, grouped by category, with the breakdown in a column per player. It belongs with the web renderer that `interactive-delivery.md` proposes, so config (player count, modules) is chosen once and drives both the teach and the score pad. Offline on the iPad, no server, no model calls.

Simulation player, in two tiers because their cost differs by an order of magnitude:

1. Score-only simulation. Sample plausible end states (counts per category drawn from distributions Kyle or a few logged games supply) and score them under each variant. This answers "does variant B flatten the spread" or "does one category dominate" for every game that has a scoring block, at almost no extra cost
1. Full rules simulation. A per-game rules engine plus a bot policy (random, greedy on immediate points, then a simple lookahead such as MCTS). This answers "does the -3 Longship penalty change what good players do", which tier 1 cannot. Each game needs its own engine, so build one only for a game where a tier 1 result is ambiguous and Kyle cares about the answer. Looot is the obvious first candidate given the open scoring ideas

An LLM as the bot policy is possible and would let a "player" read the teach and play from it, which doubles as a test of whether the teach explains enough to play. It is slow and costly per game and nondeterministic, so it fits a handful of narrated games, not thousands of simulated ones.

### Suggested order

1. Confirm the open questions below with Kyle
1. Write the scoring schema and a Python evaluator (or Typst, see questions) against two games with different shapes: Looot (set collection, penalties, majorities) and 7 Wonders Duel (category sums, instant wins, modules)
1. Draft both scoring blocks with the AI loop, check every rulebook example, record mismatches
1. Build the score pad page for those two games and use it at the table once
1. Add tier 1 simulation and run the Looot scoring variants from the earlier entry
1. Only then decide whether any game deserves a tier 2 engine

### Open questions for Kyle

- What does "simulation player" mean to you: score-only sampling of end states, a bot that plays full games to test rule changes, or an AI that plays from the teach to find holes in it? These are three projects of very different size
- "Any game" scope: every game in `teaches/`, or only games with arithmetic end scoring? Wavelength, Decrypto, and Deception score by simple tallies or win conditions and gain little from a helper
- Should scoring live inside `<game>.toml` (one file, but most games have not been migrated to the data format yet) or in a separate `scoring.toml` that does not wait on that migration?
- Evaluator language: Python with tests for the evaluator and simulation, plus a JS port for the page, or a single TypeScript implementation that runs in both the browser and a test runner? One implementation avoids two copies of the scoring rules drifting apart
- Should the score pad save game results, so logged games feed the tier 1 end-state distributions? That adds local storage and a little privacy surface (player names), which is worth a deliberate yes
- Which model and access path for authoring: Claude Code sessions with the skill, or a script calling the API? A script needs an API key in the environment, and the skill route needs none

### Ideas, not yet plans

- Derive the score pad inputs from the teach's scoring beat, so the teach and the pad cannot disagree. Probably the reverse is easier: render the teach's scoring summary from the scoring block
- Show a live running tally during play for games where public scores help, which the Looot entry already suggested as a variant
- A "why did I lose" view that compares each player's category breakdown against the winner's
- Use tier 1 results to write the "what a choice pays off" signposts in each teach, grounded in numbers instead of intuition
- See inspiration from https://www.youtube.com/@PerfectPlaySim

### Constraints

- Do not stage, commit, or push. Kyle handles version control
- Keep the predicate and scoring languages dumb, per `docs/interactive-delivery.md`
- Mark every AI-derived rule that was not checked against a rulebook example as `⟨check rulebook⟩` until Kyle or a worked example confirms it

## 2026-12-26: Harmonies teach, write-teach skill, Moon Colony Bloodbath

### State

- `.claude/skills/write-teach/SKILL.md` is written. It sits after `find-teach-sources`, reads `docs/teach-format.md` and `research/06-evaluation.md`, and ends with 8 Likert items (1 to 5, any item below 4 is a fix). Items 1 to 4 go to a cold reader, items 5 to 8 to the teacher after one real teach
- `teaches/moon-colony-bloodbath/` holds a two-page teach and `sources.md`, committed in `e43fed4`. It was made with the skill. The rendered pages were not viewed, only checked for page count, spelling, and a clean build. The Likert scores in `sources.md` are blank
- `teaches/harmonies/` holds `diagrams.typ` and three spikes under `spikes/` (A turn-first, B terrain-by-terrain, C aid-first). All compile. Only B page 1 was ever viewed. `teaches/harmonies/harmonies.typ` does not exist yet
- Kyle asked to be asked about the spikes later. Do not promote or pick one without asking

### Decisions already made

- Harmonies scope is the base game, with Crescendo and Pulse as keyed patches, plus a solo section for Kyle. Marked `⟨check rulebook⟩` where no solo rule was found for the expansions
- Diagrams: the fewest that make stack legality, the building rule, and the river rule clear
- Token count: 5 Central spaces of 3 tokens each for 2 to 4 players, 3 spaces solo. The Central board refills at the end of the turn. No special callout in the teach
- Add a turn reference that marks required versus optional steps: take 3 tokens from one space and place them (required), take one animal card (optional), place cubes any time including between token placements (optional), refill (end of turn)
- Harmonies end: the pouch cannot refill the Central board, or a player ends a turn with 2 or fewer empty spaces. Finish the round. Tie-break is most cubes placed, then shared

### Next steps, in priority order

1. Ask Kyle which Harmonies spike to promote (A, B, or C), or whether to merge parts. Use the question tool and show page 1 of each rendered
1. Write `teaches/harmonies/harmonies.typ` from the chosen spike using the `write-teach` order: goal and keystone, the turn with a one-line payoff per terrain, the coached first turn, strategy, then the back. Include the required versus optional turn reference. Put solo, Crescendo, and Pulse in keyed patches
1. Write `teaches/harmonies/sources.md` with the official Libellud rulebook as the anchor and the five videos as order-and-example sources only
1. View the rendered Moon Colony Bloodbath pages and fix layout problems. Then ask Kyle to teach from it and score the 8 Likert items in `sources.md`. Treat any item below 4 as a fix, and feed the pattern back into `write-teach`
1. Close the Moon Colony Bloodbath gaps marked on the sheet: publisher, player count, people lost per Event, and solo scoring past the Instruction Manual. The per-Event numbers need the printed cards or the manual's images
1. Retry the kovray 5-minute Harmonies transcript ([9KnVmcKEg7I](https://www.youtube.com/watch?v=9KnVmcKEg7I)). yt-dlp got HTTP 429 twice. Try later, or use Chrome's "Show transcript" on the video page
1. Optional depth on Harmonies house rules. Read the unread BGG threads [3495230](https://boardgamegeek.com/thread/3495230), [3386224](https://boardgamegeek.com/thread/3386224), and [3700517](https://boardgamegeek.com/thread/3700517), and Reddit, through Chrome. `get_page_text` returns only the first post of a thread, so scroll or read the replies separately

### Harmonies video comparison (for the skill and for later teaches)

- All five teach scoring last and push variants to the end. Stack legality is the part that gets a table or diagram
- Boardgame Ninja ([giqgxWiT0vs](https://www.youtube.com/watch?v=giqgxWiT0vs), 4 min) gives goal first, then one payoff line per terrain while teaching the turn. It is the leanest
- Meeple University ([nSiSpy3NEn8](https://www.youtube.com/watch?v=nSiSpy3NEn8), 10 min) gives the turn summary before the detail and a table of the 8 legal stacks
- Watch It Played ([NlygiFc_xNY](https://www.youtube.com/watch?v=NlygiFc_xNY), 22 min) separates mandatory from optional most clearly, gives many worked cube examples, and is the only one to note you can place cubes between token placements
- The original video ([F5DKzxR_fyI](https://www.youtube.com/watch?v=F5DKzxR_fyI)) says the refill happens at the start of the turn. The rulebook says the end. Its scoring text is muddled
- Only Watch It Played and Meeple University cover the tie-break

### Harmonies house rules and variants (nothing established)

- No tested competitive variant exists. BGG consensus is that competition is reading which colours opponents need and taking cards that avoid them
- BGG [3600164](https://boardgamegeek.com/thread/3600164), unofficial expansion idea: shared "decay" animal cards any player can score, with the first to finish placing a red cube that kills the token. Unplaytested
- Skip the animal card, discard one from the row instead (solo already works this way). Reported as a house rule for more card cycling
- BGG 3495230: remove one unwanted token after completing a card. Replies were mixed
- BGG 3386224: teams for more than four players, or co-op
- BGG [3430384](https://boardgamegeek.com/thread/3430384): recommends Isle of Skye and Azul for more interaction
- Ignore BGG thread 2711752. It is not about Harmonies

### Moon Colony Bloodbath facts used

Source is the online manual at https://mcb.games.dev/manual/en (the publisher is unconfirmed). There are no player turns. Each Progress card is resolved by everyone at once. Hunger is the keystone: lose food equal to your Building count as one loss, and each unfed Building costs 1 person. Search summaries disagreed on Build (one card or more) and the end condition, so the teach follows the manual.

### Constraints and gotchas

- Kyle commits. Do not push. Commit incrementally only when asked, with a Conventional Commits subject and no attribution
- Run `mise run format`, `mise run spell`, and `mise run build` before a commit. `scripts/build.sh` globs `teaches/*/*.typ`, so files under `spikes/` are not built
- Prose follows Kyle's voice: no em or en dashes, no "not X but Y", no semicolons joining clauses, no trailing period on bullets, Oxford comma
- Never write notes to the scratchpad. The Harmonies and Moon Colony Bloodbath intermediates there are disposable
- Check `git status` before relying on this entry. `HANDOFF.md` and the skill were staged by Kyle at the time of writing
