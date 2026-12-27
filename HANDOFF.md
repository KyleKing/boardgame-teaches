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
