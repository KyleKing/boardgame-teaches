# 8 · Interactive and visual explainers

What a screen can teach that a sheet, a video, or a rulebook can't. The short answer: interactivity is worth building when it makes someone commit to a decision and then shows the consequence. Tapping to see more is worth almost nothing.

Evidence marks: *[snippet]* means I saw only a search summary or abstract, not the page. *[inference]* is ours. Everything else was read.

## Does interactivity help? The evidence is about doing, not tapping

- For: in a [Carnegie Mellon psychology course](https://www.cmu.edu/news/stories/archives/2015/september/moocs-vs-oli.html), each practice activity completed went with roughly six times the learning of each video watched or page read. Students with the activities averaged 66% on the final against 57% without. It's correlational with causal modelling on top, and the activities were practice with feedback, not sliders
- For, conditionally: problem-first teaching beats instruction-first by a moderate margin across 53 studies (g = 0.36), more when done well ([Sinha & Kapur 2021](https://www.research-collection.ethz.ch/handle/20.500.11850/492056)) *[snippet]*. School and college material, not game rules
- Against, on uptake: [Archie Tse's 2016 slides](https://raw.githubusercontent.com/archietse/malofiej-2016/master/tse-malofiej-2016-slides.pdf) on why the New York Times cut back. Steppers, tabs, and sliders were "often just a way for the reader to see more stuff," and readers weren't reaching it. His rules: if you make people click, "something spectacular has to happen," and if you hide something in a tooltip, "assume no one will ever see it"
- The number, corrected: Gregor Aisch [traced the "85% ignore interactives" line](https://www.vis4.net/blog/in-defense-of-interactive-graphics/) to his own count of clicks on one prominent button. They "didn't ignore the graphic, they just didn't click the button." He still concludes: never put crucial information behind an interaction
- Against, on cost: [Distill's hiatus post](https://distill.pub/2021/distill-hiatus/) isn't a verdict that interactivity fails. It names effort as the main bottleneck, with volunteer editors often spending "50 or more hours" improving an article, and burnout as the result
- Unproven: Distill's own survey says there is ["limited empirical evaluation"](https://distill.pub/2020/communicating-with-interactive-articles/) of interactive articles. For board games specifically I found no controlled comparison of rulebook, video, and app. The nearest, [16 students learning Dark Souls: The Board Game](https://www.frontiersin.org/articles/10.3389/fcomp.2025.1714046/full) from a chatbot or a handholding tutorial, found no difference in quiz scores, and most participants said the tutorial had too much text

Our situation differs from the Times reader in one way that helps: a facilitator drives and the table is waiting, so uptake is less of a problem *[inference]*. The risk moves to attention, below.

## Interaction patterns worth stealing

- **Bet, then reveal.** Nicky Case calls it ["Place Your Bets"](https://blog.ncase.me/explorable-explanations-4-more-design-patterns/): give the answer only after they've "wrestled with the *question*." Best fit for a table, because a bet can be made with fingers and argued about
- **Puzzle as proof.** Same post: puzzles make players prove they "actually understand the underlying ideas"
- **Guided, not sandbox.** Bret Victor on widgets that ["dump the user in a sandbox"](https://worrydream.com/ExplorableExplanations/) and say work it out: "Those are not explanations." The author must guide. Free play belongs at the end, if anywhere
- **Same scenario, two rules.** Red Blob Games' [A\* page](https://www.redblobgames.com/pathfinding/a-star/introduction.html) runs competing algorithms side by side on one map with draggable endpoints. This is the natural shape for "you know Fellowship, here's what Two Towers changes": one trick, resolved under both rule sets *[inference]*
- **Step, don't autoplay.** Amit Patel's [notes](https://redblobgames.com/x/2306-educ432) cite research favouring learner-controlled over system-controlled animation. They also warn that "not everything benefits from being interactive" and name the failure mode: "playing around without understanding"
- **Constrain instead of instructing.** PhET builds guidance into what can be touched rather than into text, a method developed over [125 simulations](https://arxiv.org/abs/1306.6544) *[snippet]*. For us: only legal, currently relevant pieces respond

I looked for Bartosz Ciechanowski describing his process or time per article and found nothing.

## Board-game teaching products

- **Dized** is closest to our goal and is alive: [still shipping app updates](https://apps.apple.com/us/app/-/id1041701520) and new titles on [its site](https://dized.com/). It teaches during real play, tapers its guidance, and [quizzes the table in Kingdomino](https://geekdad.com/2018/10/throwing-away-the-rulebook-with-the-dized-app). When a player picks an action it teaches only that one, ["leaving the rest of the detailed walkthroughs for later"](https://tabletopia.com/news/dized)
  - What held it back is content supply. Tutorials are hand-built branching flowcharts, "a few days to two weeks" each with familiar tools. The team reported [13 tutorials in six months](https://dized-kickstarter.backerkit.com/hosted_preorders/project_updates?page=2) in 2021, and that complex games had been "too time consuming." [Gizmodo counted 39 games](https://gizmodo.com.au/2022/04/let-this-free-app-explain-how-to-play-a-new-board-game-so-you-dont-have-to/) in 2022 *[snippet]*
  - Users complain of ads mid-session, a clunky interface, and no way to jump to the section they need *[last one snippet]*
- **Board Game Arena** tutorials are [community-made](https://en.boardgamearena.com/news?id=572), built as annotated replays, and authors are told to teach [rules, not strategy](https://boardgamearena.com/tutorialfaq) *[snippet]*. That is the exact half this repo says is missing. They are also fragile: [one thread](https://forum.boardgamearena.com/viewtopic.php?p=171940) has several players stuck after stepping off the script
- **Through the Ages** (CGE) earns its praise by cutting the game down. [Ten chapters](https://www.cardboardrepublic.com/?p=17661), pausable and replayable as reference, with military held back to near the end and jokes to carry the dense parts. It takes [about 45 minutes](https://www.boardgamequest.com/through-the-ages-a-new-story-of-civilization-ios-review), fine alone and far too long for a waiting table. Take the subsetting, not the length
- **Root** (Dire Wolf) adds a tutorial per faction. A [positive review](https://www.boardgamequest.com/root-digital-board-game-review/) sets the bar: "Nothing is worse than a tutorial that explains the how but not the why." Its main complaint is the missing undo
- **Wingspan** digital gets [credit for brevity](https://www.nintendolife.com/reviews/switch-eshop/wingspan), since it stops before a full game and trusts the player. [Another reviewer](https://twinfinite.net/?p=641397) says it never tells you what the goal is *[snippet]*
- **[Rulepop](https://rulepop.com/)** doesn't teach. It ships cross-linked rules, cheat sheets, and some scoring calculators as offline installable sites with no account. Evidence that our delivery model works, and that lookup and teaching are separate products
- Gather Together Games' site shows ordinary how-to-play guides for games like Rummikub and Sorry. I found no Triton Noir teaching app

The best counterargument is from [Scorpion Masqué](https://scorpionmasque.com/en/node/134), a publisher: tutorial games left testers less enthusiastic, felt longer than an explanation, and didn't prevent rules mistakes. A cut-down game that isn't fun poisons the real one.

## What video games contribute

- **Tutorials pay only for complexity.** Across [three games and 45,000 players](https://grail.cs.washington.edu/projects/game-abtesting/chi2012/chi2012.pdf), tutorials helped only the most complex, by up to 29% more play time. There, instructions given in context beat an up-front manual (40% more levels). Locking players into the taught move showed no benefit in any game. The measure is engagement, not learning. For us: build for Pax Pamir, not Wavelength, and don't grey out every other choice
- **One action, once.** George Fan on [Plants vs. Zombies](https://gamedeveloper.com/design/gdc-2012-10-tutorial-tips-from-i-plants-vs-zombies-i-creator-george-fan): do it once, see the result, and "that's often all it takes." Also "a maximum of eight words on the screen," and don't lecture someone already doing it right
- **Show the effect.** Into the Breach's team would ["sacrifice cool ideas for the sake of clarity every time"](https://gamedeveloper.com/design/-i-into-the-breach-i-dev-on-ui-design-sacrifice-cool-ideas-for-the-sake-of-clarity-every-time-). Testers still failed to understand weapons after three sentences, while a small looping animation was "a thousand times more effective"
- **Safe to fail.** Undo is the digital form of the declared takeback (ch. 5). Every explainer decision should be replayable down the other branch
- **Position puzzles.** Chess trainers show the format scales: one position, one question, one reason. I found no equivalent practice for modern hobby games, and no study of whether puzzles transfer to a first play. Open space, and unproven

## The screen at the table

- Industry interviewees are blunt. In [Rogerson et al.'s study of 18 professionals](https://cdn.svc.asmodee.net/gil/uploads/2022/01/Rogerson-al-More-Than-a-Gimmick-2021.pdf) one designer says that in playtests "when a phone comes out, it's a really bad sign for engagement." The authors conclude that when focus leaves the board, players "become lost to the game." These are opinions, not measurements
- The same paper reports awkwardness about handing over personal phones, and trouble seeing one screen. It also reports support for **audio**, which leaves eyes on the pieces. The teacher's voice already does this, so the screen should show and the human should talk
- Personal devices pull people apart. In [Wallace's thesis](https://uwspace.uwaterloo.ca/items/22580702-83aa-4aa0-ad2e-5166b1cd4e0a), adding laptops to a shared display helped an optimization task but hurt coordination, and people favoured their own screens. A shared tabletop helped groups make sense of material together. Teaching is closer to the second task *[inference]*
- Automation costs understanding. A digital Pandemic study found it can reduce [enjoyment, state awareness, and flexibility](https://uwaterloo.ca/touchlab/references/exploring-automation-digital-tabletop-board-game) *[snippet]*. If the tablet computes a score, players must predict it first and do it by hand after
- Don't overclaim the phone problem. The "mere presence of a phone ruins conversation" result [failed to replicate](https://pmc.ncbi.nlm.nih.gov/articles/PMC8189469/). Use is the issue, not presence
- Flat on the table is tolerable for labels, poor for prose. With text turned 90°, reading slowed by [26% for words and 54% for phrases](https://www.dgp.toronto.edu/public_user/ravin/papers/ecscw2005_textorientation.pdf), far below older estimates. So: big diagrams, few words, tablet propped up when the group is on one side
- Hybrid-game guidelines ask that the game [survive the app failing](https://dl.digra.org/index.php/dl/article/download/1098/1098/1095). Print stays primary

The rule that follows: **screen for a moment, hands for the move.** Each screen ends by sending the table back to the components *[inference]*.

## Visual techniques

- **Animate change, not structure.** Animation beats static pictures modestly overall (g = 0.23), but the gain sits where the change itself is what's being learned (g = 0.34 to 0.65) and vanishes otherwise (g = 0.04) ([2021 paper reporting the re-analysis](https://link.springer.com/article/10.1007/s11251-021-09541-w)) *[snippet]*. Animate Pamir's map wipe after a successful check. Keep the turn menu static
- **Annotated board states.** Dim everything irrelevant and put two or three labels on the art itself, not in a legend. Before and after sit side by side so nobody has to remember the first
- **What-if scoring.** Best where the formula is the strategy. In Looot, (base + bonuses) × quantity comes alive when the same castle adds 4 points to a bare Fjord and 11 to one with +3 and +4 bonuses
- **Flow diagrams** for branches only, such as "does a coalition dominate?" A sequence is a numbered list, and a printed one is better
- **Icon decoding.** Teach the grammar (position, colour, verb) on one large real card, then ask the table to read a second. Don't build a glossary tour. I found no usability study of hobby-game icon languages

## Patterns to try, ranked

All designs below are ours *[inference]*. Cost is relative: S is a parameterised template, M needs a small rules model for one mechanism, L needs real game state or per-game art. Dized's history says favour templates that take data over bespoke scenes.

1. **Commit, then reveal.** A real position fills the screen with one question and two or three plausible moves. Everyone points at once, says why, then the teacher steps through each consequence. Pamir: "a check is likely next turn; buy influence or place a cylinder?"
   - Suits: opaque payoffs and decision paralysis. Cost: S once the board drawing exists
   - Failed if: everyone picks the same answer, nobody argues, or players still can't say why a move was good on turn one
1. **What-if scoring bench.** Add or remove a tile and watch the total move. The table must guess the direction before each change, then score one example with physical pieces
   - Suits: multiplicative, set, or end-loaded scoring (Looot, 7 Wonders Duel). Cost: M
   - Failed if: people poke at it without predicting, or can't score a fresh hand without the tablet
1. **Mirrored first turn.** The table seeds the real board to match the screen, then each player takes a genuine turn. The screen teaches only the action chosen, then goes dark
   - Suits: action-menu games with recoverable openings. Cost: M, plus a tested seeded setup and a "we went off script" exit to the printed sheet
   - Failed if: eyes stay on the tablet, setup costs more than it saves, or an unplanned move breaks it
1. **Same position, other rules.** One situation resolved under the game you know and the one you're learning, with only the differences lit
   - Suits: sequels, expansions, player-count variants, returning players. Cost: S to M, and it reuses the module conditions already in the data files
   - Failed if: experienced players still apply the old rule in round one, or newcomers are shown it by mistake
1. **State-change stepper.** Three to six frames of one confusing event, moved forward and back by hand
   - Suits: cascades, wipes, chain captures, combat. Cost: S to M
   - Failed if: the teacher ends up redoing it with real pieces. Then cut it
1. **Read-this-card.** One real card, enlarged. Tap parts to decode, then a second card with no help
   - Suits: icon-dense tableau games. Cost: S in code, but needs card images for private use or redrawn stand-ins
   - Failed if: icon questions in the first two rounds don't drop
1. **Pass-the-phone private brief.** Each player sees a role or suggested goal alone, then puts the phone away
   - Suits: asymmetry and hidden goals. Cost: S, though a printed card may do the same job. Build it only if goals must be dealt to fit the mix of new players
   - Failed if: phones stay out, or the brief gets read aloud

Build 1 and 2 first, on Pax Pamir and Looot, and test each against the printed sheet alone. Three checks work for all of them: minutes until the first real decision, rules questions in the first two rounds, and whether each player can say unprompted what they're trying to do. With tables this small it will show gross failure, not fine differences. If the paper version ties, keep the paper.
