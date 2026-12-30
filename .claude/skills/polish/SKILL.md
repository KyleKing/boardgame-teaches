---
name: polish
description: Find and fix problems in content, wording, layout, alignment, icons, and consistency in anything this repo prints or shows (teach sheets, booklets, reference cards, printables, prototypes, docs). Use when asked to polish, proofread, clean up, critique, or deslop something, when a page looks off and nobody can say why, and before sending a PDF or opening a PR that changes a sheet.
---

# Polish

`write-teach` decides what a teach says and in what order. This skill checks whether the finished pages are right, clear, and consistent.

If asked to review or critique, report and change nothing. List each fault with its page, the pass, what you saw, and whether it would mislead a player, slow them down, or only look off. Skip the formatter and the build, since both write files. If asked to fix, do the passes in order, because a cut in pass 1 saves the layout work in pass 3.

Polishing never changes a rule. If the wording and the rulebook disagree, or a house rule is unclear, say so and ask.

## Look at the real pages first

Render every page and open each one at full size. Contact sheets hide bad spacing and alignment.

```sh
d=$(mktemp -d)
typst compile --root . --font-path template/fonts --ppi 144 teaches/<game>/<sheet>.typ "$d/{0p}.png"
```

Without the `typst` CLI, use the Python package: `typst.compile(file, output="page-{0p}.png", root=".", font_paths=["template/fonts"], format="png", ppi=144)`. For a prototype, take screenshots at the size of the device it's for.

Judge each card or panel alone too, because the front and back of a card are never seen together.

Before editing, write down what's wrong on each page and which pass it belongs to. When one fault shows up on three pages, fix the shared helper and not the three pages.

## Pass 1: content

- Open the rulebook linked in `sources.md` and check every number, name, and rule against it. The notes in `sources.md` aren't enough. If you can't open it, say which claims you didn't check. Anything unverified is a `#gap[...]`, and house rules and interpretations say that they are
- List the rules before a rewrite and check them off after. Rewrites drop rules, and the small exceptions go first
- Each page answers one question that someone has at the table. The page they need most is the easiest to reach
- Say each thing once, where it's needed, and link or point to it from elsewhere. A quick reference is the exception
- Cut background, reasons, and advice from pages used during play. They can go in the docs
- If a picture carries the rule, cut the sentence that repeats it. If a process loops or branches, draw it as a flow chart, because a table loses the loop
- Costs and amounts name their unit, like "7 gold"
- Each side of a card makes sense alone, with nobody called "they" who was only named on the other side
- Pieces in the box that contradict the sheet get called out, with what to use in their place

## Pass 2: words

Use the `writing-voice` skill if it's installed, and run its `tells.py` on the text of the PDF. Use plain `pdftotext`, because `-layout` mixes up cards that sit side by side. Either way:

- Plain, complete sentences that you could read aloud to the table
- No dashes or semicolons joining clauses, no "not X but Y", and no clipped fragments standing in for sentences
- Titles name the thing: "Moving", "Battles". No slogans or clever titles
- One name for each thing, spelled the way the game's components spell it. Search for the synonyms
- Rows in one table share a shape. If one starts with a verb, they all do
- Row text and bullets have no final period. Paragraphs do
- Oxford commas, and numerals for anything a player counts

## Pass 3: layout

Choose one grid for the whole document before moving anything, and put its measurements in named variables at the top of the file.

- **Left edges:** titles, lines, labels, and pictures start on the same few vertical positions on every page
- **Headers:** clearly more space above than below, so a header belongs to what follows it
- **Dividers:** text above and below a line looks the same distance from it. Judge it by the letters in the render, since a text box has spare room at the top. Lines run unbroken, so make gaps with cell insets and not gutters
- **Rows:** the same kind of row has the same height and padding everywhere
- **Icons and text:** centered on each other, or both on the baseline, but the same way throughout
- **Boxes:** content sits centered between the edges and any divider inside
- **Wrapping:** nothing overflows a fixed row, and titles don't leave one word on the last line. In full-width text, fix a lone last word when it's easy. In narrow columns, leave it
- **White space:** leftover space goes at the bottom of the page, and isn't spread between rows. Something pinned to the bottom on purpose is fine
- **Sizes:** three or four text sizes in total. New printables use 9pt or larger. The shared template goes down to 7pt, so don't flag every teach for it. Raise it once as a template question
- **Printing:** text and cut lines stay at least 0.25in from the edge of the paper, since home printers clip. Both sides line up after the flip

Typst habits that cause these faults:

- Between two blocks the larger of `below` and `above` wins, so shrinking one side often changes nothing. Give the helper a `below:` parameter and avoid patching with a negative `#v`
- `top-edge: "cap-height"` and `bottom-edge: "baseline"` make text center properly in a box
- A variable called `h`, `v`, or `top` hides the built-in one. Use `std.h`
- Put each fixed page in a helper that asserts its content fits, so an overflow stops the build

## Pass 4: icons and color

- One meaning for each symbol, and one symbol for each meaning. Write the list down in a comment at the top of the file, then check every picture against it
- Attacker and defender, or you and them, look the same in every picture, including the odd ones out
- Use the shapes on the real components where there are any. Check a photo or the rulebook before drawing one from memory
- Icons are one family, with the same line weight and visual size
- Color carries a meaning that also shows some other way, so a black and white print still works
- An icon that needs a caption every time isn't helping. Use the word

## Pass 5: the rest of the repo

- House rules have the H mark, and variants have a box to tick on the cover
- The same rule reads the same on the sheet, the reference card, the script, and `ideas.toml`. Search the whole repo for the old wording and old numbers, since `prototypes/` and `docs/` hold copies
- Page references and links go to the right page
- Reuse helpers from `template/teach.typ` and the game's `art/` folder. Delete any that nothing uses now
- `HANDOFF.md`, the README table, and `sources.md` still describe what exists

## Check and report

1. Render again and look at every changed page at full size. Then look at the pages side by side, for differences between them
1. Look at both outputs, `--input target=ipad` and `--input target=print`. A table that fits one can be squeezed in the other
1. For a folded booklet, check the page order and which pages face each other
1. Run `mise run format`, `mise run spell`, and `mise run build`. Without `mise`, run `typstyle`, `typos`, and a compile of every sheet by hand. On an old branch, compile to a scratch folder, because the build moves PDFs it doesn't recognize to the Trash. Run the simulator snapshots if a rule or number moved
1. Compare the rules with the list from pass 1
1. Send the PDF with a short note: what changed, what you left alone and why, and what nobody has tested. Never call it ready to play when nobody has printed or played it

When Kyle corrects something this skill should have caught, add it to the pass where it belongs, as a general rule and not a note about one sheet.
