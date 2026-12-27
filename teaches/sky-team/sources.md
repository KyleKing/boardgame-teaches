# Sky Team and Turbulence (teach slug: sky-team) sources

Sky Team (Le Scorpion Masqué, 2023, Luc Rémond) and its expansion Turbulence (2024). Read 2026-12-27.

| id  | URL                                                                                                  | type                                 | supported                                                                                      | trust                            |
| --- | ---------------------------------------------------------------------------------------------------- | ------------------------------------ | ---------------------------------------------------------------------------------------------- | -------------------------------- |
| S1  | https://www.scorpionmasque.com/sites/scorpionmasque.com/files/st_rules01_en_06jun2023.pdf            | rulebook (Landing Procedure, EN)     | every rule on the base sheet, strategy signposts (p. 12)                                       | official                         |
| S2  | https://www.scorpionmasque.com/sites/scorpionmasque.com/files/st_rules02_en_06jun2023.pdf            | rulebook (Flight Log, EN)            | traffic die, turns, abilities, modules (p. 3 to 5), flight table read from the cards (p. 6 to 8) | official                         |
| S3  | https://www.scorpionmasque.com/sites/scorpionmasque.com/files/st-ex_rules_en_21aug2024.pdf           | rulebook (Turbulence, EN)            | tracks, 5000, total trust, alarms, flights with their own rules, flight table (p. 7 to 11)     | official                         |
| S4  | https://www.boardgameblob.com/en/game/sky-team                                                       | rules Q&A with rulebook pages        | common mistakes                                                                                | fan, cites S1                    |
| S5  | https://en.doc.boardgamearena.com/Tips_skyteam                                                       | bga-tips                             | nothing on the sheet, since S1 p. 12 advises letting your partner open                                                                      | fan                              |

S1 to S3 were read in full. The flight tables were read from page images, because the module icons are not in the PDF text. The counts match the books: 21 flights in S2, 20 in S3.

## Derived, not quoted

- The speed band and brake tables are worked out from the marker positions in S1 (p. 3, 6, 7, 8, 9, 10). S1 gives the start and end positions, and its example of brakes 2 and 4 with a speed of 3 agrees
- `flights.toml` holds the flight table and setup steps, from S1 to S3. The altitude side is chosen by its colour stripe, seen in the pictures in S2 p. 2
- "Never move two with all flaps out" follows from the orange marker sitting past 12

## House rules and common confusions

**House rules.** None found with any testing behind them. The open-dice practice round on the sheet is a teaching convention of this repo, marked `°`. S5 describes a private signal (which die to keep), which is table convention and close to breaking the talking rule, so it is left out.

**Common confusions**

- Leaving an Axis or Engine space without both colours loses at once (S1 p. 5, S4). Step 2
- Reading the last round's speed against the markers, not the brakes (S1 p. 10, S4). Step 6 and back
- A reroll token lets both players reroll (S1 p. 4, S4). Step 5
- An airplane arriving in our space is not a collision. Moving while it is there is (S1 p. 6). Back

## Gaps

- What each ability card and each altitude track shows. Those are on the components, not in the rulebooks
- BGG threads were not read (no signed-in browser in this session)

## Scores

The 8 items in `write-teach` are blank until a real teach.
