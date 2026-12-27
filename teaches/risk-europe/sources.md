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

Reddit returned a network-policy block to curl. BGG returned 403, so the threads below appear only as search snippets.

## House rules and common confusions

**House rules**

- None found. Search hits showed no tested house rule for the base game. The Kingdom Missions and Mercenary rules are official variants (S4), not house rules. The teach has no `°` markers.
- The one recurring opinion is that 2 and 3 players play worse than 4 (S5). It is an opinion, not a rule change.

**Common confusions**

- Players ask whether Expand can enter your own or a disputed territory. It cannot, Manoeuvre does (S3). In the teach as an exception.
- Split Expand says "up to two" territories, and a BGG thread concludes moving into one is allowed (snippet only, unread). Rulebook wording agrees (S3). In the teach as an exception.
- The tax value is paid only to the first player to claim a city, not for taking it in battle (S3). In the teach as an exception.
- Crown card backs show missions. They apply only to the Kingdom Missions variant (S3, S4). In the teach on the crown card exception.
- A defender may Expand out of a dispute, leaving as many units as the attacker has, while Manoeuvre out is forbidden. Sources read as contradictory until the two orders are separated (search snippet, S3). Already in the teach.

**Fixed claims.** The teach carried `#gap` for the 3-player crown target and said 2-player rules were on the rulebook's back page. The target is 8 for 3 players and 10 for 2 players, using mercenary armies (S2, S4), and the Mercenaries section is on page 20 (S1 contents). The English rulebook's page images confirm both (S1).

Unread: BGG threads 1920853 (detailed review), 1814574 (Split Expand), 1686449 (Hasbro mission and mercenary clarification), 1850964 (2-player setup), 3249602 (review series), the BGG files page and condensed rules, the Event Cards expansion rules on Scribd, video u_mo8nNq66o (YouTube 429).

**Strategy claim corrected, 2026-12-27.** The teach said new players overbuy specialists. Exact odds from `scripts/odds.mjs` say the reverse for a mixed army: 6 footmen with 2 cavalry beats 10 footmen 92% of the time, against 72% for the same 12 silver in footmen. Specialists with no footmen in front do worse. The model assumes each side loses its cheapest units first, and leaves out castles.

**City bonuses.** The crib shortens each tile. London, Paris, and Madrid all trigger when you collect that city's tax (S2 for Paris and Madrid).

Raw excerpts: `research/cache/risk-europe/`.
