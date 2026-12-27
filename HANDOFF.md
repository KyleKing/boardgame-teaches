# HANDOFF

What is open, and what to know before touching it.
Pruned on 2026-12-27 at Kyle's request. Finished work was removed, and the older text is in git history.
Prune finished items as you go, and keep decisions and open questions.

Moved out: `docs/polling-tool.md` (a separate tool) and `docs/scoring-and-simulation.md`.

## Questions for Kyle

1. **Forest Shuffle.** Try the butterfly trim or Draft mode first? Both are in `all-expansions.typ`. Nothing there is tested
1. **Unstoppable.** The teach assumes the 2024 John D. Clair game and not Dungeon Crawler Carl: Unstoppable. Is that the copy you own?
1. **Harmonies.** Which spike to promote: A turn-first, B terrain-by-terrain, or C aid-first? Show page 1 of each. Do not promote or pick one without asking
1. **Looot rulings.** Adopt or reject each one below
1. **The `°` mark.** It renders as a tiny tick that reads like an apostrophe. Changing it in `template/teach.typ` affects every teach
1. **Template ideas from chapter 7.** Which to build: `point`, `pitch`, `paths`, version stamp, debrief card

## New on 2026-12-27

- New teaches: `sky-team` (with every module, Turbulence, and a flight table), `fantasy-realms` (with Cursed Hoard, promos, and Chaos Realms), and `unstoppable` (solo and two players). All were written from the full official rulebooks. A second reader then checked them against the rulebooks, and its fixes are in. None has been taught yet, so the Likert scores are blank
- `forest-shuffle/all-expansions.typ`: removal counts for all four sets, what mixing does to deer and butterflies, two optional trims, and the publisher's Draft mode
- `risk-europe/patches.typ`: 2 and 3 player setup, city bonuses, and battle odds
- `pax-pamir-2e`: corrections from a second rulebook check, plus `goal-cards.typ`, a printable set of six optional goals
- `scripts/odds.mjs` computes every percentage and expected count on the Risk and Forest Shuffle sheets
- `template/render.typ` now labels house rules as house rules. Before, anything not marked `fan` printed as official

## Next steps, in priority order

1. Teach one of the new sheets, score the 8 Likert items in its `sources.md`, and treat any item below 4 as a fix
1. Pax Pamir: play once with the goal cards face up, then note whether new players said their choices were their own
1. Paste or screenshot BGG threads, since BGG blocks automated reading. The most useful first:
   - Forest Shuffle 3250577 and 3173973 (deer and wolves), and file 281986 (goal cards)
   - Unstoppable 3445029 (the designer's strategy tips)
   - Pax Pamir 2936700 (official errata) and 2396530 (variations)
   - Files pages for Pax Pamir 2e aids (Crestfallen, calvinc71, senorcoo), Castles of Burgundy ("Setup Refresh & Player Aid"), and the Moon Colony Bloodbath two-page aid
1. Write `teaches/harmonies/harmonies.typ` once a spike is chosen, in `write-teach` order, with the required versus optional turn reference and with solo, Crescendo, and Pulse as keyed patches. Then `sources.md`, with the Libellud rulebook as the anchor and the five videos as order-and-example sources only
1. View the rendered Moon Colony Bloodbath pages, and close its gaps: publisher, player count, people lost per Event, and solo scoring past the Instruction Manual
1. Close the remaining gaps from printed components:
   - Forest Shuffle: whether Elk carries the deer symbol
   - Unstoppable: Triumvirate and Duomo's Menace mats
   - Long Shot: the odds column
   - Take Time: Mirage and Rebirth rules
   - Set a Watch: Camp spaces and Item costs
   - Veiled Fate: Favor Rest and card costs
   - Cavern Shuffle: final difficulty and the Lich's turnaround
   - Bullet: shield draws, starting intensity, and the Orange, Paw, Palette, and Fan sets
1. Check the 7 Wonders Duel Agora and Pantheon patches against Kyle's copies. Kyle plans to play both solo and with two
1. Look for community house rules for Veiled Fate and Set a Watch once BGG text is available
1. Pilot the chosen template ideas on Moon Colony Bloodbath first, then Pax Pamir. Edit `template/teach.typ` and `docs/teach-format.md` together. Decide where images live before adding a labeled diagram
1. Open the Wingspan, Cascadia, Azul, Heat, and Root Learn to Play PDFs in a viewer. The research tools could not read their layouts
1. Tighten the Wavelength ladder if a one-page card matters. It spills about four bullets onto page 2

The branch `claude/hopeful-lamport-rxww6c` holds an earlier Long Shot teach and Looot edits. Main has newer versions of both, so compare before merging it.

## Looot rulings to decide

Source: [Gigamic rules](https://export.gigamic.com/wp-content/uploads/2024/01/GIGAMIC_LOOOT_RULES.pdf), read in full. These are interpretations, not official rulings.

- A Watchtower with no tiles left still links two others, and you take whatever tiles remain. The rulebook never removes the tower
- Connecting a third Watchtower gives 2 tiles, one for the new tower and one for the tower it linked to. This matches the rulebook's Ragnar example, though a literal reading allows 3
- An exhausted capture still counts as a partner for later captures (leaning yes)
- One placement with several captures resolves Houses, then Watchtowers, then Castles
- One Viking may count toward chains for two Castles (the Hilda example suggests yes)
- Open: whether a Shield's second Viking triggers capture checks for both placements

Do not cite BGA bug 75126. It was never read and may be about another game.

Scoring variants, all untested: score one category at a time with a running tally, soften the -5 per unfilled Longship, value leftover Axes, or add majority bonuses or a secret goal.

## Harmonies notes

`diagrams.typ` and the three spikes compile. Only B page 1 was ever viewed.

### Harmonies decisions already made

- Harmonies scope is the base game, with Crescendo and Pulse as keyed patches, plus a solo section for Kyle. Marked `⟨check rulebook⟩` where no solo rule was found for the expansions
- Diagrams: the fewest that make stack legality, the building rule, and the river rule clear
- Token count: 5 Central spaces of 3 tokens each for 2 to 4 players, 3 spaces solo. The Central board refills at the end of the turn. No special callout in the teach
- Add a turn reference that marks required versus optional steps: take 3 tokens from one space and place them (required), take one animal card (optional), place cubes any time including between token placements (optional), refill (end of turn)
- Harmonies end: the pouch cannot refill the Central board, or a player ends a turn with 2 or fewer empty spaces. Finish the round. Tie-break is most cubes placed, then shared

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

To retry: the kovray transcript ([9KnVmcKEg7I](https://www.youtube.com/watch?v=9KnVmcKEg7I)), which returned HTTP 429 twice. Unread BGG threads: [3495230](https://boardgamegeek.com/thread/3495230), [3386224](https://boardgamegeek.com/thread/3386224), [3700517](https://boardgamegeek.com/thread/3700517).

## Constraints

- Kyle commits. Do not stage, commit, or push unless Kyle authorizes it. Messages are Conventional Commits, one subject line, no body, no AI references. A cloud session loses its files when it ends, so it commits to its own `claude/` branch
- Run `mise run format`, `mise run spell`, and `mise run build` before a commit. `scripts/build.sh` globs `teaches/*/*.typ`, so files under `spikes/` are not built
- Do not bypass the BGG Cloudflare check. Ask Kyle to paste threads instead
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
- Chrome refuses `file://`. Serve `out/` with `python3 -m http.server 8765 --bind 127.0.0.1`. Ask before stopping a server already on that port
- Chrome's PDF viewer ignores `#page=N`. Rasterize with `pdftoppm -r 110`
- On BGG, `get_page_text` returns one post per page and `javascript_tool` is blocked on long text. Do not work around the block
- Cloud sessions have no Claude in Chrome unless a computer is connected, so BGG stays unread there
