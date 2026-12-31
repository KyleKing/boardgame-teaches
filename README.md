# boardgame-teaches

Teacher-facing scripts ("Teaches") for the games I own, kept as plain text and
built into printable sheets.

Rulebooks are arbitration documents, written for mid-game lookup.
Board Game Arena tutorials teach a learner sitting alone at a screen, and videos
teach passively.
None of them help the person standing at the table who has to get four people
playing in ten minutes, and almost nobody publishes that script.
So I'm writing my own, starting with Looot, Long Shot: The Dice Game, Risk: Europe, Wavelength, Decrypto, and Pax Pamir 2e.

## What a Teach optimizes for

A Teach gets players making real decisions as early as possible, with enough
guidance that those decisions are their own.
Most instructions and tutorials miss that second half.
They either dump every rule up front or hide the payoff structure, so a first
game becomes four turns of guessing what matters.

The working principles:

- Teach backwards from the win condition, then show the loop that reaches it
- Progressive disclosure:
  chunk the game, announce the chunks, and reveal each rule at the moment it
  becomes live.
  Wavelength's left/right bet is taught right before the first reveal, not during
  setup, and scoring lands better as a reveal than a preamble
- Run a coached first turn with open hands instead of finishing the lecture.
  People learn faster when making real choices
- Signpost decisions instead of prescribing moves.
  The standard advice says never teach strategy, since it biases the game and
  steals the fun of working it out.
  I split that rule in two.
  Never say "open with X".
  Always say what a choice pays off, because players can't make independent
  decisions if they can't see the payoff structure.
  "Looot scores (base + bonuses) × quantity, so collecting a bit of everything
  loses" is orientation, not coaching.
  For a genuinely opaque opening like Pax Pamir's, a labeled strategy section is a
  deliberate exception, not a slip
- Don't narrate what components already say.
  For Risk: Europe, "read your two cards, ask me about any icon" replaces four minutes of
  explanation.
  Reading dense text while listening to the same content adds load rather than
  removing it (the redundancy effect)
- Most edge cases are consequences of a rule nobody stated.
  Write the rule ("intercepting is free", "success earns nothing") and the
  exception table collapses to the few genuine trigger-and-ruling entries

## Layout

- `teaches/<game>/<game>.typ` is the source for each game, plus any expansion
  patch files
- `archive/<game>/` has the same layout for games that left the collection. They
  still build, into an `archive/` folder in each output, so a template change can't break them unseen
- `template/teach.typ` defines the styled functions (`beat`, `say`, `do`,
  `branch`, `rule`, `exception`, `strategy`, `patch`) and the low-ink page
  setup
- `template/render.typ` renders a `<game>.toml` data file, either as the paper
  view or as one path resolved for a player count and module list.
  7 Wonders Duel is the worked example; see `docs/interactive-delivery.md`
- `docs/teach-format.md` defines the format:
  content types, conventions, sheet scaling, and the print pipeline
- `exports/` keeps the original markdown drafts from the design session
- `research/` holds the numbered research chapters behind the format:
  pedagogy, script styles, history, video teaches, interactive teaching, and
  the evaluation rubric
- `docs/proposals.md` ranks the interactive ideas to try next, and
  `prototypes/teach-lab.html` is a working demo of the first four.
  Its rules are tested with `node prototypes/teach-lab.test.mjs`
- `docs/scoring-app.md` is the first plan for the scoring app, which now has its own repo, and
  `prototypes/fantasy-realms-score.html` is a draft of its hardest case
- `scripts/odds.mjs` computes the odds and card counts printed on the Risk:
  Europe and Forest Shuffle sheets
- `teaches/risk-europe/ideas.toml` tracks every house rule considered, kept or not.
  `testkit.typ` prints it as a verdict page, and each `sim` line reruns its numbers
  with `node scripts/risk-europe-sim.mjs try 3 300 <sim>`
- `teaches/set-a-watch/ideas.toml` does the same for Set a Watch, with `growth.typ`, `testkit.typ`, and `scripts/set-a-watch-sim.mjs`
- `teaches/veiled-fate/` has the same kit: `practice.typ` to rehearse the teach,
  `rivals.typ` for solo play, `testkit.typ`, `ideas.toml`, and
  `node scripts/veiled-fate-sim.mjs`
- `docs/visual-guides.md` covers setup cards, trigger cards, and the iPad table
  view in `prototypes/table-view.html`
- `docs/scans-needed.md` lists the photos and pages the sheets still need
- `docs/chrome-reading-list.md` lists BGG pages that need a real browser
- `HANDOFF.md` lists open questions and next steps
- Generated PDFs stay untracked. `out/ipad/` has landscape pages, which `mise run build` also copies to `Downloads/Boardgame-Teaches` in iCloud Drive. `out/print/` has booklets: print at 100 percent on both sides, flipped on the short edge, and fold. `docs/outputs.md` has the reasons

Typst is the authoring format because the content types carry semantics that
plain markdown can't hold.
One source builds a folded half-letter booklet and a landscape iPad page.
Tooling runs through mise and hk (`hk install --mise` once per clone):

```sh
mise run build            # iPad and print PDFs for every game
mise run changes clank 2026-12-30 b92e1a8 # what changed since a printout
mise run watch wavelength # recompile one game on save
mise run format           # typstyle + mdformat + taplo
mise run spell            # typos
```

## Games

| Game                  | Status                                                            |
| --------------------- | ----------------------------------------------------------------- |
| 7 Wonders Duel        | final, Agora and Pantheon not checked against my copies           |
| Bullet                | draft, gaps in the smaller sets                                   |
| Cavern Shuffle        | draft, final difficulty unconfirmed                               |
| Clank!                | new, Master Thief Edition with Wandering Monsters                 |
| Deception             | ready for a table test                                            |
| Decrypto              | final, ready for a table test                                     |
| Forest Shuffle        | ready for a table test, with a sheet for playing every expansion  |
| Gather Your Party     | ready for a table test                                            |
| Long Shot             | draft, needs the odds column from the player board                |
| Looot                 | final, our own rulings marked °                                   |
| Moon Colony Bloodbath | draft, gaps marked on the sheet                                   |
| Pax Pamir 2e          | corrected against the rulebook, with optional goal cards          |
| Risk: Europe          | Official rules played once, `free-cities.typ` and `solo.typ` next |
| Set a Watch           | ready for a table test, with an unplayed growth variant           |
| Sky Team              | new, with every module and Turbulence                             |
| Take Time             | draft, Mirage rules unread                                        |
| Unstoppable           | Harbinger only, with a drawn two-player reference                 |
| Veiled Fate           | ready for a table test, with practice, solo, and Tribunal sheets  |
| Wavelength            | final, ready for a table test                                     |

### Archived

Games no longer in the collection. To archive one, `git mv` its folder from `teaches/` to `archive/` and move its row here. To bring it back, do the reverse.

| Game           | Status                                                                              |
| -------------- | ----------------------------------------------------------------------------------- |
| Fantasy Realms | Deluxe Edition with every module, and a two-player first-game page. Given away 2026 |

The original drafts are archived in `exports/`, from
[this design session](https://claude.ai/chat/2e675106-c0ba-4515-a109-102028308202)
with the finalized versions now in `teaches/`.

## Sources

- [Forbes Advisor on teaching backwards from the win condition and coached first turns](https://www.forbes.com/advisor/t/how-to-teach-board-games/)
- [BoardGameGeek: a professional educator on chunking and cognitive load](https://boardgamegeek.com/thread/3430117/teaching-games-a-professional-educators-perspectiv)
- [Hobbystack on deferring exceptions and watching the table](https://hobbystack.net/guides/board-games-beginners-guide)
- [My Kind of Meeple on balancing awareness of options against strategy tips](https://mykindofmeeple.com/teaching-board-games-to-new-players/)
- [Don't Eat the Meeples on agency and letting players probe the mechanics](https://donteatthemeeples.substack.com/p/nine-tips-for-teaching-board-games)
- [Exhaustion Austin on cognitive load theory and rulebooks](https://exhaustionaustin.blog/2023/03/21/cognitive-load-theory-and-board-game-rules/)
- [UXPin on progressive disclosure](https://www.uxpin.com/studio/blog/what-is-progressive-disclosure/)
