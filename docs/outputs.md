# iPad pages and printed booklets

Decided 2026-12-30. Every teach is written once and built twice.

| Output | What it is                                                | Where it goes                             |
| ------ | --------------------------------------------------------- | ----------------------------------------- |
| iPad   | Landscape, 9 × 6.3 in, two columns, tabs along the bottom | `out/ipad/`, copied to iCloud Drive       |
| Print  | Half-letter pages, folded into a booklet                  | `out/print/`, which stays on the computer |

## Which shape fits every iPad

iPad screens run from 1.33:1 (12.9 and 13 inch) to 1.52:1 (mini). A 10:7 page sits between them, so every model fills at least 93% of its screen.

Text size as it looks on the screen, in points, with the page fitted to the screen:

| Page                                | Mini | 10.9 inch | 13 inch | Result                                           |
| ----------------------------------- | ---: | --------: | ------: | ------------------------------------------------ |
| Half-letter teach, portrait, 9.5pt  |  7.8 |      10.0 |    11.7 | What we had. Small on a mini                     |
| Risk booklet page, portrait, 11.5pt |  9.4 |      12.1 |    14.1 | Reads well, but shows half as much at once       |
| Two booklet pages, landscape        |  6.2 |       8.4 |    10.6 | Too small, so the printed spread can't be reused |
| 9 × 6.3 in, landscape, 11.5pt       |  8.3 |      11.3 |    13.3 | Chosen                                           |
| 10 × 7 in, landscape, 11.5pt        |  7.5 |      10.2 |    12.0 | More on a page, and too small on a mini          |

Landscape won for these reasons:

- An iPad on a stand at the table is usually landscape
- Two columns hold a whole topic, such as the battle chart beside its exceptions, so nobody turns a page in the middle of a rule
- The tabs reach every page in one tap

Portrait text is about 13% larger on a mini. If the landscape text is hard to read there, raise the sizes in `template/teach.typ` and `art/booklet.typ` before changing the shape. The sizes are calculated, and nobody has checked these pages on an iPad yet.

Three kinds of sheet keep their own shape and are built once:

- The test kits are for writing on, so they stay letter portrait
- `risk-europe/tonight.typ` and `unstoppable/reference.typ` are drawn for portrait. They could move later
- Cards, score sheets, and boxes to cut out are only for printing, so they aren't in iCloud Drive

A comment near the top of the sheet says so: `// outputs: ipad` or `// outputs: print`. A sheet without one gets both.

## Printing a booklet

Letter paper, landscape, both sides, flipped on the short edge, at 100 percent. Stack the sheets and fold them in the middle. `template/fold.typ` puts the pages in order. One or two pages come out side by side on one sheet.

## Finding what changed since a printout

Every printout has a version in small gray text, such as `2026-12-30 b92e1a8`. It's the date and commit that last touched that sheet or anything it uses. A `+` means the sheet had changes that weren't committed yet.

```sh
mise run changes risk-europe 2026-12-30 b92e1a8
```

This lists the commits since then and marks each changed word. Merging a pull request can leave a branch's commit behind, so the command starts from the date when it can't find the commit.

## House rules and variants

- A small shield with an H marks a rule that isn't in the rulebook. Type `°` in a teach, or `ours` in the Risk booklet
- The Risk booklet lists what we changed beside the official rule on the last page
- Variants aren't in the rules. They're listed on the last page, and the cover has a box to tick for each one you're using. The text comes from `short` in `ideas.toml`

## Notes made on the iPad

The build remembers what it copied. When a sheet changes and the copy in iCloud Drive is different from the one it left there, the build moves that copy to `Boardgame-Teaches/annotated/` before adding the new one.
