# 10 · Rules over years: rulings, house rules, deltas, and refreshers

A Teach is written once and used for a decade. This chapter covers what gets added to it: answers to questions, rules the table invented, differences from a cousin game, and what a returning group needs. Sources are linked. Claims marked (inference) are mine, and (snippet) means I saw only a search summary, not the page.

The short version: most of this needs no new document. Two record types (`rulings`, `log`), one new module provenance (`house`), one list of differences (`deltas`), and a refresher that is mostly computed from them.

## Rulings: what the mature systems do

- Separate the rule from the ruling. Netrunner publishes [versioned Comprehensive Rules](https://nullsignal.games/rules/comp-rules/) (v26.03, plus a PDF "with the most recent changes highlighted"), while question-and-answer rulings live per card on NetrunnerDB. Magic splits the same way: a [dated rules document](https://media.wizards.com/2026/downloads/MagicCompRules%2020260619.pdf) and per-card notes on Gatherer
- Attach the ruling to the thing it's about. ArkhamDB hangs each Q and A on [a card](https://arkhamdb.com/faqs/7), with source and month in parentheses. One answer there carries "(Ruling, April 2025)" and then "NOTE: This is clarified in FAQ v2.4 below." The early answer stays and points at the later one
- Make authority a field. NetrunnerDB's [public API](https://api.netrunnerdb.com/api/v3/public/rulings) returns `question`, `answer`, `updated_at`, and a boolean `nsg_rules_team_verified`. When I counted, 275 of 886 rulings were verified. The source sits as free text inside the question, which is the part to do better
- Admit provisional answers. The Spirit Island FAQ is the best model I found. A ruling ["under examination"](https://querki.net/raw/darker/spirit-island-faq/Rulings+Under+Examination) "is preliminary and might be changed later", because "not having a ruling leaves the question unanswered for years." It names the cost too: players must relearn, "with many not even realizing that it ever changed"
- Say what the old answer was. That FAQ's [Changed rulings](https://querki.net/raw/darker/spirit-island-faq/Changed+Rulings) entries say when the answer flipped and cite the page. Deleting is the alternative: after a reinterpretation, Null Signal said it would [remove conflicting rulings](https://nullsignal.games/blog/ashes-remaster-rules-update) from NetrunnerDB. Fine for a tournament database, bad for a group that remembers the old one (inference)
- Mark changes in the text. GMT's Time of Crisis living rules put ["updates and clarifications" in blue](https://cs.uwaterloo.ca/~dtompkin/archive/dtlib/base/Time%20of%20Crisis%20-%20The%20Roman%20Empire%20in%20Turmoil,%20235-284%20AD.pdf); ArkhamDB's [rules page](https://arkhamdb.com/rules) uses red for expansions and blue for the FAQ. I found no GMT-wide policy
- Have a rule for the night itself. Arkham's [Grim Rule](https://arkhamdb.com/rules): if you can't find the answer, resolve it the worst way for the players and continue. It exists "to keep the game moving". Competitive games lack that neutral default, so pick one before play: whoever teaches decides, it applies to everyone until the game ends, and it gets written down (inference)

What to record: the question, the answer, who said it, where, when, and the previous answer if it changed. Status is derivable. No answer means open. An answer by `table` is provisional. An answer by `publisher` or `designer` is settled until someone replaces it.

## House rules

- Nearly nobody writes them down. ["Games have oral traditions"](https://www.meeplemountain.com/articles/welcome-to-our-house-why-we-keep-rewriting-the-rules-of-games-we-claim-to-love/): rules get "passed down until nobody remembers where they came from." I found no study of how home groups record or retire them
- Misremembered rules pass as house rules. The [CSCW 2012 study of poker and Halo variants](https://jeffhuang.com/Final_RuleVariants_CSCW12.pdf) opens with an author hunting the Monopoly rulebook for the Free Parking jackpot and not finding it. So the first question for any house rule is whether you chose it
- One change breaks another. The same study describes a "chain of necessity": a rule disrupts the game, which demands a further rule. Some rules are "spoiling" and get removed rather than patched. It covers 62 Hold'em and 91 Halo 2 variants and is exploratory
- Hence: trial one change at a time, write down the complaint it answers, and say in advance what would make you drop it (inference)
- "We prefer it" and "this is better designed" are ["very different claims"](https://www.meeplemountain.com/articles/welcome-to-our-house-why-we-keep-rewriting-the-rules-of-games-we-claim-to-love/), and the first is enough. Three plays can't show balance. When the simulator exists, its result is a second kind of evidence and should be labelled as such
- Consent comes first: the same piece calls consent the main line between a house rule and cheating. Announce the active ones before setup, including to the player who "already knows this game"

Keep provenance and status apart. "Official", "fan", and "ours" say where a rule came from. "Trial", "adopted", and "retired" say what we do with it. An official variant we dislike is still official.

| Mark | Meaning                                               |
| ---- | ----------------------------------------------------- |
| ◆    | official, including publisher variants                |
| ◇    | fan-made                                              |
| °    | our house rule, adopted                               |
| °?   | our house rule, on trial: say so aloud before playing |

A retired rule prints nowhere but stays in the file with its reason, so nobody proposes it again in two years.

## Delta teaches

### What transfers badly

- The classic danger is the same cue with a new response. In paired-word experiments, learning A–B and then A–D [hurts recall of D](https://pmc.ncbi.nlm.nih.gov/articles/PMC3030918/) compared with fresh pairs, and the old answer can intrude with high confidence. In a game, that's the same card, icon, or word with a different rule
- Showing the change can reverse the damage. When people [recollected that a pair had changed](https://pmc.ncbi.nlm.nih.gov/articles/PMC4315171/), they beat the control; when they didn't, they did worse. So a delta should state the old rule and the new one together: "there, X; here, Y"
- Refutation text (name the wrong idea, then correct it) has a moderate average benefit, [g = 0.41 over 44 comparisons](https://link.springer.com/article/10.1007/s10648-021-09656-z) (snippet)
- Applying word lists and science misconceptions to board games is inference. I found no study of rules transfer between games

Ranked by danger (inference):

1. Same component, different rule, and nothing on the table says so
1. Same slot, opposite obligation: the old special card was "may", the new one is "must"
1. A setup or turn-order change so small that nobody announces it
1. Something removed. Players look for it, notice, and ask
1. Something new. No old habit competes with it

### Precedents

- Frosthaven prints Frosthaven-only scenario rules in blue and tells experienced Gloomhaven players to [read only those](https://www.rulespal.com/rulebooks/frosthaven.pdf). It also says that if you know only Jaws of the Lion, you should read everything. A delta is valid for one exact baseline, never "the series"
- Dune: Imperium – Uprising puts a ["Played Dune: Imperium?" symbol](https://www.rulespal.com/rulebooks/dune-imperium-uprising.pdf) beside each difference
- Pandemic Legacy has an ["If you have played Pandemic…"](https://cdn.shopify.com/s/files/1/2546/6116/files/rules-pandemic-legacy-season-1-red.pdf) section promising "a few changes, explained in the next few pages", while newcomers are told to play at least two games without the added rules
- Jaws of the Lion against Gloomhaven shows the quiet kind: [ambiguous advantage draws](https://steamcommunity.com/app/780290/discussions/0/3370405530908814457) let the player choose instead of taking the first card (snippet, player-written)

The first two mark differences in place, which is good for reading and useless for talking. A teacher needs them pulled out and ordered.

### Worked example: The Fellowship of the Ring to The Two Towers

Checked line by line against both rulebooks: [Fellowship](https://cdn.svc.asmodee.net/production-officedog/uploads/2024/11/ODLO01_Rulebook.pdf) from the publisher's server, and [The Two Towers](https://www.rulespal.com/rulebooks/two-towers-trick-taking.pdf) from a third-party mirror, because I couldn't find it on the publisher's. Not checked against a physical copy or later errata. Card-level rules outside the rulebooks are not covered. Later chapter content is a mild spoiler.

Same: must follow suit, pick a character and meet their goal, everyone succeeds or all fail, exchange, long and short chapters, no talking about hands, normally 9 cards each at four players and 12 at two or three.

Chapters 19–28 (Part 1):

| Change           | In Fellowship                                                                        | In The Two Towers                                                                                            |
| ---------------- | ------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------ |
| Auto-win card    | 1 of Rings, and you *choose* whether it wins                                         | White and Black Tower *always* win, unless both are in the trick, when they cancel and the lead suit decides |
| When it's legal  | Follows the normal rules for its suit                                                | Has no suit: lead it, or play it only when you can't follow                                                  |
| Leading it       | It is a Rings card, so Rings must be broken first                                    | Allowed any time. The next suited card sets the suit                                                         |
| Who starts       | Whoever holds the 1 of Rings is Frodo and leads                                      | Usually whoever holds the White Tower is Aragorn and leads. Some chapters name someone else                  |
| Setup actions    | Start to the *left* of Frodo                                                         | Start *with* Aragorn                                                                                         |
| Two-player dummy | Holder of the 1 of Rings controls it; if the dummy holds it, the player to its right | The first player assigned a character controls it                                                            |
| Stopping early   | When all goals are safely met                                                        | Also requires every Orcs card to have been played                                                            |
| Gone             | Rings suit (until chapter 29), Threat deck, gifts                                    | —                                                                                                            |
| New              | —                                                                                    | 3 Orcs cards: never win, only when you can't follow, and being forced to lead one loses the chapter          |
| New general rule | —                                                                                    | Tuck: set a card aside, and it doesn't count as in hand                                                      |

From chapter 29 (Part 2), a second delta: remove the 8s and the Orcs; add the five Rings and 2 Weariness cards; deal no lost card; Frodo returns and *chooses* a Burden token (2–5), where Fellowship characters drew or selected a Threat card. The 1 of Rings beats Towers. Weariness is the trap inside the trap: Orcs lose if you must lead them, Weariness loses if you must play it *without* leading.

Three lessons from it:

- The box holds two deltas at different moments. Teaching Part 2 in the first session would create the interference it's meant to prevent
- The obvious differences (Towers, Orcs) are printed on the cards. The setup order and the dummy's controller aren't, and those are what a veteran gets wrong
- Reviews are poor delta sources. One [says the One Ring is "the game's only trump card"](https://opinionatedgamers.com/2026/02/05/dale-yu-review-of-the-lord-of-the-rings-the-two-towers-trick-taking-game/), which is wrong for the opening chapters, and none I checked mentioned setup order

### Order for a delta

1. The exact baseline, and one line on what stays the same, so veterans can relax
1. What's gone
1. The flips, as "there / here" pairs, most dangerous first, five at most
1. What's new, held until it matters
1. Ask, don't tell: "you're void in Hills holding a Tower. If you play it, can you decline the trick?"

The order is inference; the pairing in step 3 has the best support. A table with one newcomer gets the full Teach. Give the veterans the flips on a card, or they'll "correct" the teacher with the old game.

## Returning after months

- Skill fades more than people expect. A review of 53 articles found loss from [d = −0.01 right after training to −1.4 past a year](https://gwern.net/doc/psychology/spaced-repetition/1998-arthur.pdf), worse for cognitive and accuracy tasks, and less when conditions matched the original learning or the test was recognition
- A 2025 meta-analysis puts half of the gains lost at [about 6.5 months for accuracy and 13 for speed](https://ifp.nyu.edu/2025/meta-analyses-systematic-reviews/bul0000481/). Those are motor-involving skills, so treat it as a rough guide that half a year away warrants a refresher
- Relearning is cheaper than learning. That gap is ["savings"](https://pmc.ncbi.nlm.nih.gov/articles/PMC4492928/), replicated from Ebbinghaus with one subject over intervals up to 31 days. Nobody has measured it for rulebooks that I could find
- So prompt memory instead of repeating the lecture: put the board out, ask the table, and correct (inference)

| First teach                    | Refresher                                                     |
| ------------------------------ | ------------------------------------------------------------- |
| Theme and who you are          | Skip                                                          |
| Goal and end condition         | Keep, one line                                                |
| Every action, taught           | Turn outline only                                             |
| Coached first turn, open hands | Three to five recall questions                                |
| Setup done by the teacher      | Setup checklist. This is what gaps break                      |
| Exceptions deferred            | Lead with what *we* got wrong last time                       |
| Strategy signposts             | One line per player on what they meant to try, if logged      |
| No history                     | Rulings changed since the last play, and house rules in force |

Player count: show what differs between tonight's count and the *last count played*. A group that played four-handed in March and sits down as two needs the two-player changes and nothing else. In The Two Towers that's 12 cards instead of 9, the three-player side of the character cards, and the dummy hand. Changed numbers go on the refresher; a changed structure (a dummy, an automated opponent) needs a real teach of that piece.

## Player aids

- Contents, in priority order, from [Dale Yu's long-running cards](https://opinionatedgamers.com/2011/03/21/building-the-perfect-miniature-rules-reference/): turn outline, scoring, setup notes, then definitions. He'd "rather leave little things out" than use tiny type, and notes that setup lines prevent errors "when it's been a long time"
- The Esoteric Order of Gamers sheets began with exactly this problem: having to ["re-familiarise myself with the rules by reading through an entire rulebook"](https://www.orderofgamers.com/?p=5244). They fit "a single sheet or two", match the game's look, and carry version numbers. Copy the version number
- Praised in [Meeple Mountain's survey](https://meeplemountain.com/articles/every-game-needs-a-player-aid): SETI ("everything you need is there, in a very compact format", including round end and milestone scoring), Hegemony, Lisboa (long as a menu, and right for its weight), Salton Sea (each action cites its rulebook page), The Gang (a separate poker-hand card for people who don't know poker), and Station to Station (printed on the shared board)
- Criticized there: Stephens, a small tile of icons that only decodes for those who already know them
- The test: does it settle a question between turns without asking the teacher? One each, turn order first, a pointer for the rest, no rule that appears nowhere else
- An aid isn't a refresher. An aid is the same every time and belongs to a player. A refresher is about this group since last time, and the teacher reads it once

## Proposal

All of it lives in the existing `<game>.toml`. Reading `render.typ`, it never looks at unknown top-level tables, so these shouldn't disturb the current output (not compiled to confirm).

Rulings. `step` is a spine key, `when` is the existing predicate. The question is real, marked as a gap on the Looot sheet today; the step number, date, and `by` are placeholders, since no table has ruled on it:

```toml
[[rulings]]
id = "watchtower-through-tower"
step = "4"
q = "A–B and B–C are linked through watchtower B. Does A–C score too?"
a = "No. A tower is an endpoint, so A–C needs its own path."
by = "table"      # table | community | designer | publisher
source = ""       # link or page; empty is allowed only for table
date = 2026-01-01 # placeholder
# was = "..."     # previous answer, added when this one changes
```

House rules. A house rule is a module, so it composes with everything already built, and an untested mix with an expansion raises the existing banner. The rule text is an ordinary patch:

```toml
[[modules]]
id = "open-first-hand" # illustrative, not a real rule of ours
name = "Open first hand"
provenance = "house" # joins official and fan
players = [3, 4]
status = "trial" # trial | adopted | retired
why = "New players froze on the first character pick."
drop_if = "Veterans say it solved the round for them."

[[blocks]]
kind = "patch"
op = "amend"
target = "2"
when = { modules_all = ["open-first-hand"] }
body = "First round only: play with hands face up."
```

Deltas. They live in the *new* game's file, one per baseline, listed in teaching order:

```toml
[[deltas]]
from = "fellowship-trick-taking"
same = "Follow suit, pick a character, everyone meets their goal or all lose."

[[deltas.items]]
kind = "flip" # gone | flip | new
was = "The 1 of Rings wins only if you choose."
now = "A Tower always wins, unless both are in the trick."

[[deltas.items]]
kind = "new"
from_chapter = 29
now = "Weariness can only be led. Forced to play it otherwise, you lose."
```

Refresher. Only two things are written by hand:

```toml
[refresher]
keep = ["1", "3", "5"] # spine beats to reprint
recall = [
  { q = "Can you decline a trick with a Tower?", a = "No." },
]
```

The rest is derived: rulings dated after the last play, house modules not retired, blocks whose `players` condition differs between the last count and tonight's, and the last log entry's `wrong` list.

Play log. One entry per night, thirty seconds, no names:

```toml
[[log]]
date = 2026-01-01
players = 4
new = 1
modules = ["open-first-hand"]
wrong = ["Started setup actions left of Aragorn, not with him"]
note = "Open hand helped; nobody froze."
```

This extends chapter 6's improvement loop: `wrong` feeds the refresher, and an error that appears twice is a fault in the Teach, so fix the beat. A trial rule's evidence is the log entries that list its module, so nothing is copied.

### Who sees what, when

| Reader and moment            | Sees                                                                         |
| ---------------------------- | ---------------------------------------------------------------------------- |
| Teacher, preparing           | Everything, including open rulings, `why`, `drop_if`, and retired rules      |
| Teacher, before setup        | Refresher or delta; house rules to announce, with °? called out              |
| New player, during the teach | The Teach with house rules folded in and marked. No rulings, history, or log |
| Veteran of the cousin game   | The delta card only                                                          |
| Anyone, mid-game question    | Search over rulings for tonight's setup, with who said it                    |
| Table, unanswered question   | One box: question, our answer. Saves as `by = "table"`                       |
| Teacher, packing up          | The log form, then any table rulings still to look up                        |

On paper: rulings join the back side as exceptions with a small "(table)" or "(publisher)" tag, and the refresher is one half-letter panel.

### Changes the renderer needs

- `group-provenance` treats anything that isn't `fan` as official, so a `house` module would print ◆ today. Fix this before writing the first one
- The renderer ignores `status`, so a retired module could still be selected
- `first_game` is described in the delivery doc but not implemented in `matches`. The log replaces most of its purpose

### Leave out

- Status fields on rulings, confidence scores, votes, comment threads. `by` and `was` cover a household
- Automatic diffs between two games' files. They'd find differences and miss which ones are dangerous
- Scores, win rates, and player names. Use a play-tracking app; the simulator will want its own data
- A copy of the official FAQ. Record only questions this table asked, and link the rest
- Deltas for every pair. Write one when someone at the table actually knows the other game

### Try first

Write the Two Towers delta as one panel and teach it to a Fellowship veteran. Count the old-game errors in setup and the first three tricks. If the flips on the panel still go wrong, "there / here" isn't enough and the coached trick has to carry them.
