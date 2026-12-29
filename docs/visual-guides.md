# Visual guides

Ways to show a game while teaching it, on paper and on an iPad, and what an app
like Dized could do differently.
Three are built and none has been used at a table.

## What is built

| Prototype           | File                               | What it tests                                                       |
| ------------------- | ---------------------------------- | ------------------------------------------------------------------- |
| **Setup cards**     | `teaches/sky-team/setup-cards.typ` | Can a drawing of tonight's setup replace flipping between booklets? |
| **Trigger cards**   | `teaches/clank/trigger-cards.typ`  | Can the board deliver the rules, with players reading them out?     |
| **iPad table view** | `prototypes/table-view.html`       | Can the teacher follow the game, and not a fixed script?            |

**Setup cards.** One quarter-page card for each of the 41 Sky Team flights.
The control panel is drawn the same way every time, and only tonight's parts are
heavy and numbered.
The numbers match the steps underneath.
For one flight, use `--input code=SXM`.

**Trigger cards.** Eight folded cards that sit beside the place where a rule
becomes live: the dragon bag, the line across the board, the first Ghost.
The front says when to turn it over.
Whoever gets there reads the back aloud, so the teacher stops being the only
voice.
Print one side of one sheet, cut, and fold.

**iPad table view.** The bottom row lists things that happen in a game.
Tap the one that just happened, and the script and picture for it appear.
The picture can turn to face the people across the table.
Before the dragon attacks, everyone points at who will be hit, and then the page
pulls the cubes.

## How this differs from Dized

Dized runs a scripted lesson that the table follows.
These ideas try the reverse, where the table plays and the guide follows.

1. **The game sets the order.** Rules are filed under the event that makes them
   matter, and the guide shows what is still untaught
1. **The screen belongs to everyone.** One picture for the table, one script for
   the teacher, and no passing the tablet round
1. **Commit, then reveal.** The screen asks before it tells
1. **Tonight's game only.** Player count, modules, and house rules are chosen
   once, and nothing else is shown
1. **It learns from your lookups.** What you searched for mid-game is what the
   sheet failed to teach. Next time, the refresher opens with those
1. **Paper and screen share one source.** `flights.toml` already feeds both the
   Sky Team table and its cards. The same file could draw the setup on an iPad

## Ideas not built

| Idea                     | What it would be                                                                    | Try first on                         | Main risk                                         |
| ------------------------ | ----------------------------------------------------------------------------------- | ------------------------------------ | ------------------------------------------------- |
| **Lookup log**           | The search box keeps what you asked, then builds a refresher and a list of fixes    | Clank!, in the table view            | Nobody searches the tablet mid-game               |
| **Setup race**           | Each player gets a card for one part of setup, and all build at once                | Unstoppable, Risk: Europe            | One slow card holds everyone                      |
| **Placemat**             | A printed mat with outlines for every pile, so setup is filling in shapes           | Set a Watch                          | One sheet of paper for each player count          |
| **Setup check by photo** | Photograph the table, and the app says what is missing                              | Sky Team, since there are few pieces | Wrong answers cost more trust than they save time |
| **What changed overlay** | One picture, tap between the edition you know and tonight's                         | Clank! 2016 to Master Thief          | Needs a drawing for each version                  |
| **Ghost player**         | The app plays a fifth, open hand through one round and explains nothing until asked | Fantasy Realms                       | A lot of rules code for one round                 |

## How to choose

Teach Clank! twice to different groups, once with the trigger cards and once with
the table view.
Note three things each time: minutes until the first real turn, how often the
teacher was asked something the guide had already covered, and who read things
aloud.

- **Keep the trigger cards** if players read them without being told to
- **Keep the table view** if the teacher taps at least half of the events as they
  happen
- **Drop either** if the table waits for it

Setup cards need a simpler test: set up two Sky Team flights, one from the card
and one from the booklets, and time both.

## Limits today

- The table view holds its own copy of the Clank! wording. Before a second game
  uses it, the wording should move to a data file that the sheet also reads
- A published page needs a connection to open. An app for the table would have to
  work without one
- Every drawing is ours. Photos or art from a rulebook would limit this to private
  use
