# Scoring app

**Overtaken on 2026-12-31.** The scoring app moved to its own repo and became a native iOS app that reads cards, tiles, and boards on the device. That answers the five decisions at the end. What still holds: no language model scores anything, a person confirms doubtful pieces, and rules are code while facts are data. The Fantasy Realms findings below still apply too.

A plan, not a decision.
One app that scores any game in the collection.
It reads cards with the camera where that helps, and plain rules code does all the scoring.
Written on 2026-12-28, after a draft scorer for Fantasy Realms showed what the hard case needs.

## What "no AI" means here

- No language model anywhere in the app, at the table or behind it
- Nothing leaves the device, and it works in airplane mode
- Rules are ordinary code with tests, so the same cards always give the same score
- OCR only suggests card names. A person confirms the list before anything is scored

One honest limit: current OCR engines, Tesseract and Apple's included, use small trained recognizers inside.
If that is still too much, drop the camera and keep everything else, because typing and tapping work without it.

## How it fits together

```text
camera ─> OCR ─> name matcher ─┐
                               ├─> confirmed cards ─> game pack: score() ─> lines, total, reasons
tap or search ─────────────────┘
```

Each part knows nothing about the next one's insides:

- **OCR** turns a photo into text and a confidence. It knows no games, so the engine can be swapped
- **Name matcher** compares that text with the closed list of names in tonight's game. A close match is offered, a poor one is left blank, and it never guesses silently
- **Game pack** is all the app knows about one game: its facts, its choices, and one `score()` function
- **Screen** draws any pack from its declared inputs. Adding a game should need no screen code

## What a game pack holds

```text
games/<game>/
  facts.toml     names, suits, values, with a rulebook page for each
  score.mjs      inputs, choices, score(), tiebreak()
  examples.json  scored examples with their expected totals and sources
```

`score()` returns lines, never only a total:

```js
{ points: 50, reason: "with Smoke and Wildfire", from: ["smoke", "wildfire"], to: "mountain", rule: "official" }
```

Lines make the breakdown, the "why did I lose" view, and useful test failures.
`rule` carries the same provenance marks as the teaches, so a house rule shows up as one.

**Use code for the rules and data for the facts.**
The earlier plan proposed scoring primitives in TOML with a formula escape hatch.
Fantasy Realms argues against that: 53 cards need blanking loops, wild cards, and runs, and a small language that covers them becomes a programming language.
Start with plain functions, and share a helper only once two games need it.

## The two shapes of game

| Shape       | What you enter                      | Examples                       | Does OCR help?                      |
| ----------- | ----------------------------------- | ------------------------------ | ----------------------------------- |
| **Counts**  | How many of each thing              | Looot, Risk: Europe            | No. Tiles and pieces carry no names |
| **Tableau** | Which cards, and they affect others | Fantasy Realms, Forest Shuffle | Yes, if each card prints its name   |

Icons and colors are image recognition, a different job from OCR, and out of scope.

A tableau game also needs an order of steps, which the pack states: choose, change, clear, cancel, then add up.

## What the Fantasy Realms draft taught

`prototypes/fantasy-realms-score.html` covers the 53 base cards.
It was compared with the publisher's scoring page on 400,000 random hands.

- **Rulebook examples are not enough.** It passed every scored example in the rulebook and still got 962 hands wrong. "For each Army" must count the card itself when another card turns it into an Army. Fixing that left 39
- **The 39 are rulings, not arithmetic.** The ones inspected are about which blanking happens first, when three or more cards are involved. Each needs a written ruling, and in some of them the publisher's page may be the one at odds with the rulebook
- **Choices need a solver.** Wild cards are set to the best score by trying every use that could matter, in under a second for the worst hands tried. The owner can still change it
- **So every pack gets:** the rulebook examples, a comparison with another scorer where one exists, and a list of open rulings

## OCR options

Checked 2026-12-28. None has been tried on real cards.

| Option                                                                                      | Runs in                      | For                                                                                                                                                                           | Against                                                              |
| ------------------------------------------------------------------------------------------- | ---------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------- |
| [Tesseract.js](https://github.com/naptha/tesseract.js) 7.0                                  | The web page                 | Apache-2.0, and its files [can be hosted locally](https://github.com/naptha/tesseract.js/blob/master/docs/local-installation.md) for offline use                              | Built for documents, so decorative card lettering is a risk          |
| PaddleOCR in the browser                                                                    | The web page                 | A second engine to compare, also run on the device                                                                                                                            | Larger download, young browser package (0.4), memory on iPad unknown |
| [Apple Vision](https://developer.apple.com/documentation/vision/recognizing-text-in-images) | A native iPhone and iPad app | Runs on the device, and [accepts a list of custom words](https://developer.apple.com/documentation/vision/vnrecognizetextrequest/customwords), which suits a closed name list | Needs a Swift shell, Xcode, and signing                              |

The browser's own `TextDetector` is not an option, because [Safari doesn't support it](https://github.com/mdn/browser-compat-data/blob/main/api/TextDetector.json).

**Suggested order:** Tesseract.js first, since it keeps one web page for everything.
Go native only if it fails the test in step 3.

## Existing apps come first

Build a pack only where nothing good exists, or where the reasons matter more than the total.

- **Fantasy Realms:** [Score Realms](https://apps.apple.com/us/app/score-realms/id1639701372) scans the Deluxe cards, and the [publisher's page](https://fantasy-realms.github.io/) scores by tapping. The game has left the collection, so this pack is only a test bed
- **Forest Shuffle:** a [scanning counter](https://apps.apple.com/us/app/id6544800532) exists. Try it before building a pack

## Steps, each worth keeping on its own

1. **Shared contract and Looot.** Counts only, no camera. Looot was already the first milestone in `research/11-digitize-and-simulate.md`
   - Pass: 33 for the rulebook's three-castle example, a hand count of one real game matches line by line, and it works in airplane mode
1. **Move Fantasy Realms onto the same contract.** This proves one screen can serve both shapes
   - Pass: the same totals as the draft on 100,000 random hands, and no code in the screen that names a game
   - Fail: if the contract needs a special case, change the contract before adding a third game
1. **OCR trial, with no app around it.** Photograph 30 cards from one owned card game in evening light, some at an angle
   - Pass: at least 27 names read correctly, no wrong name offered as certain, and faster than tapping the same cards in
   - Fail: try the next engine in the table, and if none passes, ship without the camera
1. **Camera in the app.** One photo of a fanned hand or a row, then a confirm screen that marks unsure reads
1. **A third game**, picked by which one people argue about at scoring time

## Out of scope for now

- Accounts, sync, and online play
- Recognizing icons, tiles, or boards
- Card art, scans, or printed card text in git. Packs hold facts, and every sentence is our own

## Decisions for Kyle

1. **Is a small on-device OCR model acceptable under "no AI"?** This plan assumes yes
1. **Web page or native app?** Suggested: a web page, until OCR forces the question
1. **Which owned card game is the OCR trial?** It needs names printed on the cards. The Fantasy Realms cards are gone, unless your brother sends photos
1. **Plain JavaScript or TypeScript?** Suggested: plain modules, which run in the page, in tests, and in the simulators with no build step. `research/11-digitize-and-simulate.md` suggested TypeScript
1. **Save game results?** Suggested: on the device only, with an export, because the play log already wants them
