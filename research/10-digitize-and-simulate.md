# 10 · Digitizing games and simulating house rules

How to get from a Teach to a simulator, and what to write down now so the work isn't repeated. Checked December 2026. Claims marked *(snippet)* rest on a search summary, *(inference)* on our own judgment.

The short version: write a small rules engine of your own in TypeScript, start from partial models that improve the Teach anyway, and treat every balance result as a claim about the bots until table logs agree.

## Frameworks and languages

| Option                                                                  | Status seen                                                                                                                                                                              | Hidden info, chance, 3+ players                                                                                                         | Licence                                                                                             | Verdict                                                |
| ----------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------- | ------------------------------------------------------ |
| [boardgame.io](https://github.com/boardgameio/boardgame.io) (JS/TS)     | [Commits to Oct 2026](https://github.com/boardgameio/boardgame.io/commits/main), but npm `latest` is still [0.50.2 from Nov 2022](https://registry.npmjs.org/boardgame.io)               | Yes: [`playerView` strips secrets](https://raw.githubusercontent.com/boardgameio/boardgame.io/main/docs/documentation/secret-state.md)  | MIT                                                                                                 | Later, if the app needs online play                    |
| [OpenSpiel](https://github.com/google-deepmind/open_spiel) (C++/Python) | [2.0.2, Aug 2026](https://pypi.org/project/open_spiel/)                                                                                                                                  | Yes: [explicit chance player, information states](https://raw.githubusercontent.com/google-deepmind/open_spiel/master/docs/concepts.md) | Apache-2.0                                                                                          | Borrow its state API; adapter if you ever train agents |
| [TAG](https://github.com/GAIGResearch/TabletopGames) (Java 21)          | [Commits to 25 Dec 2026](https://github.com/GAIGResearch/TabletopGames/commits/master); [67 game folders](https://github.com/GAIGResearch/TabletopGames/tree/master/src/main/java/games) | Yes, built for modern tabletop games                                                                                                    | MIT                                                                                                 | Best ready-made lab; runner-up if you accept Java      |
| [Ludii](https://github.com/Ludeme/Ludii) (Java, own language)           | [Last commit on master Feb 2025](https://github.com/Ludeme/Ludii/commits/master)                                                                                                         | [Yes](https://arxiv.org/html/2511.10593v1)                                                                                              | [CC BY-NC-ND](https://raw.githubusercontent.com/Ludeme/Ludii/master/LICENSE)                        | Avoid                                                  |
| [PettingZoo](https://github.com/Farama-Foundation/PettingZoo) (Python)  | [1.28.0, Nov 2026](https://pypi.org/project/pettingzoo/)                                                                                                                                 | An agent interface, not a rules toolkit                                                                                                 | MIT                                                                                                 | Only as a training wrapper                             |
| GDL / [RBG](https://github.com/marekesz/rbg1.0)                         | Research tools; RBG repo has 20 commits                                                                                                                                                  | [Base GDL and RBG: perfect information, no chance](https://arxiv.org/html/2511.10593v1). GDL-II adds both                               | Not checked                                                                                         | Avoid                                                  |
| [Board Game Arena Studio](https://en.doc.boardgamearena.com/Studio)     | Active platform                                                                                                                                                                          | Yes                                                                                                                                     | [Rights holder must authorise a licensed game](https://en.doc.boardgamearena.com/BGA_Game_licences) | Avoid for this: a publishing route, not a simulator    |

- Why our own engine: the tablet page is HTML, so a TypeScript rules core can run in the page and in a headless batch. Any Python or Java option means writing each game twice *(inference)*. [RLCard](https://pypi.org/project/rlcard/) is out as well: last PyPI release April 2023
- Description languages lose on card games. Ludii makes it easy to add games [from concepts it already has](https://arxiv.org/html/2511.10593v1); a deck of one-off card effects is the opposite case *(inference)*
- boardgame.io supplies turn order, sync, and an MCTS bot ([1,000 iterations a move by default](https://raw.githubusercontent.com/boardgameio/boardgame.io/main/docs/documentation/tutorial.md), given an `enumerate` function). We didn't test its bulk-simulation speed, or whether its bot plays fair with hidden cards
- "Already implemented" is not "correct". TAG's 7 Wonders says it is ["not fully implemented"](https://github.com/GAIGResearch/TabletopGames/blob/master/src/main/java/games/wonders7/Readme.txt): wonder powers and trade discounts are missing. That would wreck a balance study
- Effort for a medium-heavy card game *(inference, not measured)*: similar in our own code, boardgame.io, TAG, or [OpenSpiel](https://raw.githubusercontent.com/google-deepmind/open_spiel/master/docs/developer_guide.md), since all of them make you hand-code the rules. The last two add their own build and boilerplate. Unique card effects, data entry, and tests dominate, so estimate by counting distinct effects

## What published simulation work learned

- **7 Wonders Duel is the best precedent, and it is one of ours.** [ZeusAI](https://arxiv.org/abs/2406.00741) trained by self-play (about 420k games, up to 1k search steps a move, a 92M-parameter network) and beat top Board Game Arena players in 26 of 38 games
  - The first player won 66.8% of 10k self-play games, against 55.7% of 605 human games. Same rules, an 11-point gap, from who was playing
  - Extra coins only partly fix it, at about 2.7 points of win rate each; starting 6 to 10 still left the first player at 53.6%. Letting one player split all eight wonders and the other choose whether to start gave 51.6%. That figure is a value-network estimate, not played games, because the agent couldn't play the changed rules. The [code isn't released](https://sites.google.com/view/zeus-ai/faq)
- **Restricted Play** ([Jaffe et al. 2012](https://ojs.aaai.org/index.php/AIIDE/article/view/12513)): handicap one player ("never uses military") and measure how much they lose. It turns "is this strategy necessary?" into a win rate. The follow-on [thesis](https://digital.lib.washington.edu/researchworks/handle/1773/22797) is blunt that "AI play is not currently predictive of human play" and calls fairness of starting conditions the better-defined question
- **Dominion** ([Mahlmann et al. 2012](https://um.edu.mt/library/oar/bitstream/123456789/22933/1/Evolving_card_sets_towards_balancing_dominion.pdf)): three agents, 1,000 games per card set. Some cards helped balance whichever agent played. But the authors ignored turn order, and suspect some results came from agents exploiting or hindering each other
- **Ticket to Ride**: [four agents with different styles](https://doi.org/10.1145/3102071.3102105) were used to analyse the game *(abstract only; we couldn't open the full text for game counts or findings)*. A follow-up [evolved maps](https://pcgworkshop.com/archive/silva2018evolving.pdf) at 200 games per candidate and left playtests with people as future work
- **Pandemic** ([Sfikas and Liapis 2020](https://arxiv.org/abs/2103.11388)): the best planning agent won 29.3% on ten chosen setups at 100 runs each, about four times its scripted baseline. Reshuffling hidden decks hurt the baseline far more than the planner, so difficulty depends on the bot too
- **Terraforming Mars in TAG** ([Gaina et al. 2021](https://rdgain.github.io/tag-tm)): bots reached game states the rules don't cover *(snippet; we couldn't open the paper for win rates)*. Finding rule gaps is a benefit that needs no bot skill
- **MCTS as a skill dial** ([Zook et al. 2015](https://arxiv.org/abs/1908.01423)): vary search effort to imitate weaker and stronger players. ([Personas](https://arxiv.org/abs/1802.06881) vary the goal instead, which suits hidden goal hints; shown on a dungeon game, not a tabletop one.) In their own card game the second player was behind at every strength, which is what a trustworthy finding looks like. Their limits: search depth is only one kind of skill, and both test games were simplified to full information
- **Seeds and skill** ([Goodman et al. 2025](https://arxiv.org/abs/2503.02686)): across 15 tabletop games, the effect of the shuffle usually grew as agents improved. Balance measured with weak bots can therefore miss what strong players will exploit

How far to trust a result:

| Bots                            | Believe                                                     | Don't believe                 |
| ------------------------------- | ----------------------------------------------------------- | ----------------------------- |
| Random                          | Crashes, rule gaps, stuck states, longest and shortest game | Anything about balance        |
| Greedy or scripted              | Score arithmetic, tempo, "this plan loses even unopposed"   | Seat advantage, best strategy |
| Search, several strengths       | Differences that keep their direction at every strength     | Exact percentages             |
| Search plus matching table logs | A house-rule recommendation for that group                  | The same for other groups     |

## Comparing a house rule

1. Write the question first: one rule, one player count, one main metric, and the smallest change worth caring about
1. Run A against A. Two copies of the same rules must match game for game on the same seeds, and differ only by chance on different ones. This catches seat and seed bugs before they become findings
1. Pair the seeds: give the deck, the dice, and each bot a separate random stream, or one extra draw under the house rule reshuffles everything after it
1. Rotate every bot through every seat, and repeat at three bot strengths. A direction that flips is a finding about the bots
1. Retune the bots for the new rule. A bot built for the old rule under-uses the new option and the rule looks harmless

| Metric                                                 | Reads as                  | Trap                                                                       |
| ------------------------------------------------------ | ------------------------- | -------------------------------------------------------------------------- |
| Win rate by seat                                       | Fairness                  | Baseline is 1/players, not 50%                                             |
| Win rate by strategy                                   | Dominant or dead plans    | Bots only try plans you gave them                                          |
| Score spread, lead changes                             | Closeness, runaway leader | Spread isn't comparable once scoring changes; hidden scores hide the drama |
| Legal options per turn, how many are near-best, rounds | Decision load, length     | Many options can be one real choice; bots don't stall                      |

Sample size, worked. A house rule might move the first seat from 55% to 50%, so we want to detect 5 points, with 95% confidence and 80% power:

- Unpaired: n ≈ 2 × 7.85 × 0.25 ÷ 0.05² ≈ **1,570 games per version**, 3,140 in all
- For 2 points instead of 5: about 9,800 per version. Halving the effect quadruples the games
- Paired, if only 20% of seed pairs change winner: about **625 pairs**. Measure that percentage in a pilot. When agents were compared on [mirrored seeds](https://arxiv.org/abs/2503.02686) the interval usually tightened only 0.1–0.4%, so don't plan around a big saving
- Time: 3,140 games × 60 decisions × 50 ms is 2.6 hours on one core. The arithmetic is cheap; writing a bot worth asking is not
- One game is one observation, however many seats it has. Trying 20 house rules at 5% significance gives a 64% chance of at least one false winner. Confirm any winner on fresh seeds

**The trap.** A simulator answers "what happens when these bots play this rule". People misread, hold grudges, copy each other, and enjoy things that aren't optimal. Table logs alone won't settle a small effect either: 605 human games still leave ±4 points. So the bots propose, a few logged plays veto, and the write-up says "in simulation" every time.

## Which game first

| Game                 | First engine?                            | Why                                                                                                                                                | Cheap partial model for the Teach                                                       |
| -------------------- | ---------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------- |
| Long Shot            | **Best**, once its gaps close            | Few choices per roll, open information, 1–8 players. Needs the odds column, bet cap, and tiebreak still marked as gaps                             | Race-only simulator: chance each horse places, given its X's                            |
| Looot                | **Good second**                          | Nearly open: the longship bag is the main unknown. Board and Fjord geometry must be transcribed, and *where* each tile goes multiplies the options | Scoring calculator: "what is my next castle worth?"                                     |
| 7 Wonders Duel       | Good third, base game only               | Two players, short, and published numbers to check against. Weak bots won't reproduce them. Our data file is still placeholder content             | Wonder-draft and science-set tracker                                                    |
| Risk: Europe         | Later                                    | Secret orders, a map, and many units per turn                                                                                                      | **Battle odds table**, worth doing now                                                  |
| Pax Pamir 2e         | Worst first choice of the strategy games | Many unique cards, shifting loyalties, kingmaking at 3–5 players                                                                                   | **Opening enumerator**: type in the market, list the affordable first buys with reasons |
| Wavelength, Decrypto | No                                       | The game is people interpreting clues                                                                                                              | Decrypto: list the 24 possible codes and cross off                                      |

These pay off before any engine exists. Computed from our own sheets:

- **Risk: Europe.** Expected hits per silver in one ranked pass: Cavalry 0.22, Archers 0.17, Siege Weapons 0.13. Siege Weapons are bad dice per coin, which backs the sheet's "a mid-game key, not an opener". In a 3-on-2 general attack the attacker lands both hits 37%, trades one each 34%, and loses two 29%
- **Long Shot.** If the horse die is a fair eight-sider, a given number stays away for ten rolls about 26% of the time. That is a reason to value Jerseys and Wild Numbers that a new player can feel
- **Looot.** With three castles at +7 in bonuses, a fourth castle adds 11 and another +3 castle bonus adds 9. Show that live and the formula stops being abstract
- **Pax Pamir.** The enumerator is the engine behind optional goal hints: filter turn-one buys by the sheet's own criteria (reusable action, political stars, committed region), then deal different goals to different new players

[Rally the Troops](https://rally-the-troops.com/about) hosts a working Pax Pamir 2e and publishes source, useful as an answer key for rulings. Its module page lists CC BY-NC-SA for the game *(snippet; the repository blocked us)*, and the project bans AI-written contributions. Read it, don't copy it.

## Copyright basics (US)

General information, not legal advice.

- **Free to use:** the idea, name, and method of play. The Copyright Office says so [plainly](https://www.copyright.gov/register/tx-games.html), and its Compendium adds that methods of "playing and scoring a game" can't be registered "[regardless of how unique, clever, or fun they may be](https://www.copyright.gov/comp3/chap900/ch900-visual-art.pdf)" (§ 910; also [§ 714](https://www.copyright.gov/comp3/chap700/ch700-literary-works.pdf))
- **Protected:** rulebook wording, card text, art, and layout with enough original expression. In the *Bang!* clone case the court wrote that the instructions and card text "[are copyrightable](https://www.govinfo.gov/content/pkg/USCOURTS-txsd-4_13-cv-03415/pdf/USCOURTS-txsd-4_13-cv-03415-0.pdf)" while similar rules of play weren't actionable (2014). The clone's makers later [won on summary judgment](https://law.justia.com/cases/federal/district-courts/texas/txsdce/4:2013cv03415/1134359/73/) in 2016 *(snippet)*. One district court, so persuasive rather than settled
- **Names** aren't covered by copyright but [may be trademarks](https://www.copyright.gov/help/faq/faq-protect.html). **Private use** lowers the practical risk of scans on your own tablet; it isn't a blanket exemption *(inference)*. A public repository or website counts as publishing
- **House rule for this repo:** record numbers and effects as data, write every sentence fresh, draw our own icons or use openly licensed ones with credit, and keep rulebook PDFs, card scans, and long quotes out of git. Ask the publisher before releasing a playable version

## What a Teach should record today

- **Component facts:** counts, costs, and values by stable ID, each with a rulebook page. Player-count differences go in a table here, not in prose branches
- **Rulings:** every `gap` gets an ID, the question, our answer, its source, and the date. An engine is forced to answer all of them, so this list is its specification
- **House rules as switches:** ID, what it changes, default, and why the table wanted it. Prefer a changed number (`start_coins = [7, 7]`); name a new behaviour only when no number will do
- **Worked examples as tests:** any scoring or battle example with its inputs and expected answer
- **Scenario positions** as complete states, including whose turn it is, plus the legal moves and the lesson
- **Strategy hints as goals:** "castle player", with what to value and when to abandon it. The same record prints as a goal card and later weights a bot
- **Play logs:** date, players, seats, who was new, modules, house rules, final scores, minutes. Cheap to capture, impossible to reconstruct

## Recommended architecture

```text
teaches/<game>/
  <game>.toml      teach prose, beats, `when` conditions
  facts.toml       components, costs, player-count tables, variants, rulings
  positions/*.json full states + expected legal moves, scores, lesson
  plays.csv        real table logs
engine/<game>.ts   setup(), legalMoves(), apply(), score()
sim/               bots, batch runner, metrics
```

- **Shared by everything:** `facts.toml`, positions, and IDs. Print, tablet page, and engine all read them, so a cost is typed once
- **Kept separate:** prose never drives the engine and the engine never writes prose. Rules logic stays in code; don't grow the `when` conditions into a programming language, for the reason `docs/interactive-delivery.md` already gives
- **One variant list, two readers:** the config screen that filters the Teach passes the same IDs to the engine. The engine must refuse an ID it doesn't implement; silently ignoring one would compare a rule with itself
- **Positions link teaching to rules:** the Teach shows one as a puzzle, the engine proves its answer. A rulebook change then breaks a test, not a game night
- **Engine rules:** plain-data state, no clock or global randomness, a separate view of what each player can see, and a replayable log of version, seed, variants, and moves. No shared framework until two games exist

Stages: scorers and odds tables → one engine with random bots → greedy and goal-driven bots → search bots → house-rule comparisons → an app to play in. Stop at any stage and keep something useful.

**First milestone: the Looot scoring calculator.** Put base values, trophies, and site values in `facts.toml`, write `score()` in TypeScript, and show the result in the tablet page with "+1 of this" and "+1 bonus" buttons. It needs no board geometry.

- **Pass:** it returns 33 for the rulebook's three-castle example; it matches a hand count for every player in one real finished game, itemised by line; changing the castle base in `facts.toml` changes both the page and the printed sheet with no code edit; it works in airplane mode
- **Fail:** any value has to be typed in two places, or any player's total is off by a point. Fix the data model before migrating another game

The second milestone is the Long Shot engine: 10,000 random games with no illegal state, identical replays from a seed, one real game re-entered move by move to the same result, and a clean A-against-A run. Only then ask it about a house rule.
