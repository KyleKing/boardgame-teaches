# Risk: Europe (teach slug: risk-europe) sources

Risk: Europe (Hasbro, 2015) is a 2 to 4 player medieval game with King's Orders cards, crowns, and ranked combat. The teach predated this file, so every claim in it was rechecked against the rulebook (retrieved 2026-12-16).

| id  | URL                                                                                                           | type                                 | supported                                                                | trust                                |
| --- | ------------------------------------------------------------------------------------------------------------- | ------------------------------------ | ------------------------------------------------------------------------ | ------------------------------------ |
| S1  | https://www.hasbro.com/common/documents/430e4f3f6bfd10148a8ef35124427085/D6960E0C50569047F508CBC4D6DB222E.pdf | rulebook (UK, B74091020_I_15)        | every rule on the patch sheet (p. 13 to 22 read as page images, 2026-12-27) | official                             |
| S2  | https://juegosdemesadivertidos.com/wp-content/uploads/2020/11/RISK-EUROPE-B74091050.pdf                       | rulebook (ES, B74091050_I_16)        | 3P target 8, 2P target 10, mercenary setup                               | official (Spanish, third-party host) |
| S3  | https://www.ultraboardgames.com/risk/europe-game-rules.php                                                    | rules transcription                  | every rule in the teach, line by line against S1 and S2                  | fan transcription of official        |
| S4  | https://www.ultraboardgames.com/risk/europe-variants.php                                                      | rules transcription (variants)       | Kingdom Missions, Mercenaries, 8 and 10 crown targets                    | fan transcription of official        |
| S5  | http://notesfromthefallen.blogspot.com/2017/10/risk-europe.html                                               | review                               | 2P and 3P rules feel weaker, recommends 4P                               | opinion                              |
| S6  | https://www.youtube.com/watch?v=kMNGGrBMqPA                                                                   | video (Hasbro official instructions) | three ways to win crowns, tie-break order                                | official                             |
| S7  | https://www.youtube.com/watch?v=V1uhow7etQo                                                                   | video (combat tutorial)              | transcript fetched, nothing beyond S3 used                               | fan                                  |
| S8  | https://rockymountainnavy.com/2017/10/08/to-be-king-riskeurope-hasbro-2015-gamenight/                         | session report, 3 players            | 2.5 hours, unfinished, crowns 5, 4, 3 and 4 mercenary, no cards bought   | first-hand, one game, read in full   |
| S9  | https://boardgamegeek.com/thread/1920853/risk-europe-a-detailed-review                                        | review                               | about 3 hours with 3, 2.5 to 3.5 with 4, longer when evenly matched      | first-hand, search summary only      |
| S10 | https://boardgamegeek.com/video/122834/risk-europe/risk-europe-time-lapse-of-full-game                        | video                                | one 3.5 hour game with two mercenary armies                              | first-hand, search summary only      |
| S11 | https://spieletest.at/gesellschaftsspiel/24013/Risiko-Europa                                                  | review (German)                      | a player left alone can win quickly without winning battles              | opinion, read in full                |
| S12 | https://letsplayriskonline.com/risk-board-games/risk-europe/                                                  | review                               | "normally" 60 to 90 minutes, player count not given                      | opinion, read in full                |
| S13 | https://boardgamegeek.com/thread/2283050/automatedbot-player-for-risk-europe                                  | thread                               | mercenary bidding can be unsatisfying                                    | opinion, search summary only         |
| S14 | https://boardgamegeek.com/filepage/137627/empires-alternate-rules-for-2-or-3-players                          | fan rules page                       | replaces mercenaries because they are unpredictable                      | opinion, search summary only         |
| S15 | https://fischpott.com/risiko-europa-brettspiel/                                                               | review (German)                      | three tax or spend turns, then five other orders before the next         | first-hand, read in full             |

Reddit returned a network-policy block to curl. BGG returned 403, so the threads below appear only as search snippets.

## House rules and common confusions

**House rules**

- None found in play reports. The Kingdom Missions and Mercenary rules are official variants (S4), not house rules. The only `°` rules are our own, on `pace.typ`, and none has been played.
- The one recurring opinion is that 2 and 3 players play worse than 4 (S5). It is an opinion, not a rule change.

**Common confusions**

- Players ask whether Expand can enter your own or a disputed territory. It cannot, Manoeuvre does (S3). In the teach as an exception.
- Split Expand says "up to two" territories, and a BGG thread concludes moving into one is allowed (snippet only, unread). Rulebook wording agrees (S3). In the teach as an exception.
- The tax value is paid only to the first player to claim a city, not for taking it in battle (S3). In the teach as an exception.
- Crown card backs show missions. They apply only to the Kingdom Missions variant (S3, S4). In the teach on the crown card exception.
- A defender may Expand out of a dispute, leaving as many units as the attacker has, while Manoeuvre out is forbidden. Sources read as contradictory until the two orders are separated (search snippet, S3). Already in the teach.

**Fixed claims.** The teach carried `#gap` for the 3-player crown target and said 2-player rules were on the rulebook's back page. The target is 8 for 3 players and 10 for 2 players, using mercenary armies (S2, S4), and the Mercenaries section is on page 20 (S1 contents). The English rulebook's page images confirm both (S1).

Unread: BGG threads 1920853 (detailed review), 1814574 (Split Expand), 1686449 (Hasbro mission and mercenary clarification), 1850964 (2-player setup), 3249602 (review series), 3542295 (why it is a favorite), the BGG files page and condensed rules, the Event Cards expansion rules on Scribd, video u_mo8nNq66o (YouTube 429).

**Strategy claim corrected, 2026-12-27.** The teach said new players overbuy specialists. Exact odds from `scripts/odds.mjs` say the reverse for a mixed army: 6 footmen with 2 cavalry beats 10 footmen 92% of the time, against 72% for the same 12 silver in footmen. Specialists with no footmen in front do worse. The model assumes each side loses its cheapest units first, and leaves out castles.

**City bonuses.** The crib shortens each tile. London, Paris, and Madrid all trigger when you collect that city's tax (S2 for Paris and Madrid).

## Why the listed time is 45 to 180 minutes

Researched 2026-12-28. Only three reports time actual play: S8 (3 players), S9 (3 and 4), and S10 (two mercenary armies, which is the 2-player setup). They run from 2.5 to 3.5 hours. No first-hand report of a 45-minute game turned up, and the fast claims (S12) don't say how many played.

| Cause                          | Evidence                                                                                      | Strength                           |
| ------------------------------ | --------------------------------------------------------------------------------------------- | ---------------------------------- |
| Evenly matched players         | S9 says so. S8 stalled at 5, 4, 3, and 4 for the mercenaries                                  | two reports                        |
| Nobody buys crown cards        | S8 bought none. Its crowns add up to 16, every crown on the board                             | one report, plus arithmetic        |
| No built-in timer              | S9 contrasts classic Risk, where card sets pay out more over time                             | one report                         |
| Leader gets attacked           | S9, which adds that buying crown cards softens it                                             | one report                         |
| Mercenaries swing              | S8 used them to batter a rival. S13 and S14 dislike the variant                               | three opinions, no timing evidence |
| Slow planning in a first game  | S8 names analysis paralysis                                                                   | one report                         |
| Large footman battles          | `scripts/odds.mjs`: 10 against 10 averages 8.2 throws                                         | computed, share of play unknown    |
| A quick win by a neglected player | S11                                                                                        | one opinion, explains the short end |

With 3 players the target is 8. If the mercenaries hold only their two starting cities, an even split gives 4.7 crowns each without cards and 7.3 with all eight.

**Order deck.** Three Tax or Spend cards (one with King Me), two Expand or Manoeuvre with Fortify, one with Siege Assault, and two Split Expand or Manoeuvre. The card types are pictured in S1 (p. 10 to 13). The counts come from a search summary of S9, and S15 agrees on three and five. Count a real deck to close the `#gap` on the player aid.

## Simulation

`scripts/risk-europe-sim.mjs` plays whole games with simple bots on the real map. `pace.typ` shows the three-player results, 300 games a row.

| Players | Rules           | Rounds, 10th / 50th / 90th percentile | Minutes, same     | Reached the target |
| ------- | --------------- | ------------------------------------- | ----------------- | ------------------ |
| 2       | official        | 13 / 26 / 40, the simulation limit    | 166 / 306 / 484   | 74%                |
| 2       | `pace.typ`      | 5 / 10 / 14                           | 49 / 80 / 102     | 73%                |
| 3       | official        | 9 / 15 / 25                           | 114 / 176 / 303   | 98%                |
| 3       | `pace.typ`      | 5 / 8 / 10                            | 57 / 85 / 102     | 84%                |
| 4       | official        | 6 / 10 / 19                           | 79 / 119 / 218    | 100%               |
| 4       | `pace.typ`      | 5 / 6 / 8                             | 65 / 85 / 105     | 67%                |

- **Against real play:** the three-player median of 176 minutes sits near S9's 3 hours. The four-player median of 119 is shorter than S9's 2.5 to 3.5 hours, so the bots or the minute guesses run fast there
- **Without crown cards** three-player games usually had no winner by round 40, which matches the stall in S8
- **Slow tables:** if every round takes 30% longer, the slowest tenth of `pace.typ` games pass 125 minutes, so the 1:35 cutoff is needed
- **Limits:** the minutes per action are guesses, no source gives a round count, mercenary bids are random, Kiev's tax value is assumed to be 2, and the Berlin and Kiev bonuses, elimination, and buying castles are left out. "No luck" replaces each battle with a rough average result

**Rejected:** stopping after round 8 at the official target of 8. Only 6% of three-player games had a winner by then, 26% ended tied for most crowns, and the round-8 leader went on to win only 55% of the longer games.

**Next:** fill in the log on page 3 of `pace.typ` and replace the minute guesses.

Raw excerpts: `research/cache/risk-europe/`.
