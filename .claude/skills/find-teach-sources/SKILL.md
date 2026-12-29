______________________________________________________________________

## name: find-teach-sources description: Find and cite sources for a board game Teach script, balance tips, or expansion patch. Use when researching how to teach a game, what the rulebook says, community balance findings, or house rules, from rulebooks, YouTube teach transcripts, BoardGameGeek threads and files, and review sites. Produces a sources.md and a gitignored local cache.

# Find teach sources

Output for game `<slug>`:

- `teaches/<slug>/sources.md`: committed citation list, never compiled into the PDF
- `research/cache/<slug>/`: gitignored raw text and notes, one file per source
- Claims that reach the teach carry a source id (`[S3]`) in `sources.md`, and anything unverified becomes `#gap[...]` in the teach

Read `docs/teach-format.md` and `research/06-evaluation.md` first. The teach is judged by that rubric, so collect material for it: the goal, the keystone mechanism, the first-turn decisions, the payoff structure, genuine exceptions, and per-expansion deltas.

## Source order and how to read each

1. Publisher rulebook and expansion rulebooks (PDF). This is the only authority for rules. Use `WebSearch` for "<game> rulebook pdf", then the `web-fetch` agent or `WebFetch`. Record the version or date printed in the PDF
1. Publisher or designer FAQ and errata. Official balance changes live here, so search "<game> errata" and "<game> FAQ" before trusting any fan fix
1. YouTube teach and how-to-play videos. Search "<game> how to play", "<game> rules teach", and the publisher channel. Transcripts: try `yt-dlp --skip-download --write-auto-subs --sub-langs en --convert-subs srt -o "research/cache/<slug>/%(id)s" <url>`, then strip timestamps. If `yt-dlp` is missing or blocked, open the video in Chrome, expand "Show transcript", and read it with `get_page_text`. Prefer Watch It Played, publisher channels, and teachers who restructure the rulebook. Note what order they teach in and what they defer
1. BoardGameGeek threads, files, and forums. Use `WebSearch` with `site:boardgamegeek.com <game> <topic>` to find them, then read in Chrome (see below). Forum posts are claims, so classify each as rule, ruling by a designer or publisher, house rule, or opinion
1. Review and guide sites (Dice Tower, Meeple Mountain, BGA tips pages, blogs). Use them for strategy signposts and for what new players get wrong
1. Reddit and Discord only to confirm a pain point that appears elsewhere

Official beats fan, newer beats older, and a ruling by the designer or publisher beats everything. Two independent sources agreeing is enough to state a rule. One fan claim stays marked `◇` or `°`.

## Reading BGG

- `WebFetch` and the `web-fetch` agent get 403 from BGG. Use Chrome
- `tabs_context_mcp` first, then your own tab. Never reuse another session's tab
- Cloudflare shows "Just a moment" on first load. Wait about 6 seconds and re-read. Never click through or solve a challenge. If it persists, ask the user to clear it
- `get_page_text` returns only the first post of a thread or file page. To read the rest, use `find` or `read_page` to locate later posts and scroll, or open the thread's numbered pages (`/thread/<id>?pageid=2`) one at a time
- `javascript_tool` is blocked on BGG pages, so do not rely on it
- Subagents must not share a Chrome tab group. Run Chrome reads from one agent at a time, or from the main session

## Cache and citation hygiene

- Save each source as `research/cache/<slug>/<id>-<short-name>.md`: URL, retrieved date, then a faithful excerpt or summary of only the parts used. Do not store whole copyrighted rulebooks or videos, only what supports a claim
- `sources.md` is a table: id, URL, type (rulebook, video, bga-thread, review, ...), retrieved date, what it supported, trust (official, designer, fan, opinion)
- Every house rule in the teach (`°`) and every fan-made patch (`◇`) must trace to a source id
- Quote nothing longer than a short phrase into the teach, and rewrite everything else in your own beats

## Balance and expansion questions

For "is X balanced" or "which cards to remove": search the BGG forum and files for the game name plus "balance", "house rule", "variant", "too strong", and each named card or strategy. Report the proposal, who proposed it, whether anyone tested it, and the counter-argument. Do not present a fan fix as official. Check the expansion rulebooks for official component-removal tables before proposing any.

## Iteration

Each run, append to the `## Log` section below one line per problem hit (a blocked site, a search query that found nothing, a source type that paid off), then fix the instructions above so the next run avoids it. Delete log lines once the instructions absorb them.

## Log

- Treat user-supplied titles as possible typos or shorthand. If a title matches nothing, search the expansion name and designer for the likely real game, then confirm the title with the user before naming files (the "Make Time" request was Take Time)
- Rulebook mirrors (RulesPal, boardgamegeek file mirrors, publisher CDN) are the fallback when the publisher page is dead. Record the mirror URL and the date printed in the PDF
- YouTube auto-captions garble proper names (designers, card names). Check them against the rulebook before using
- With BGG blocked for subagents, list each unread BGG page with the one thing to extract, so the main session reads it through Chrome
- RulesPal FAQ entries do not say whether a ruling is official. Treat them as fan until the same ruling appears in a publisher FAQ or a designer post. The exception is an answer that names the designer's handle and date: cite it as designer, second hand
- Auto-caption transcripts repeat each line across cue boundaries. Dedupe consecutive repeated lines before saving to the cache
- WebFetch returns unreadable binary for PDFs. Download the PDF into research/cache/<slug>/ with curl, then run `pdftotext -layout file.pdf file.txt` and read the text
- Prototype or pre-release games often have no rulebook. Use designer play-through videos, the predecessor game's rulebook, and campaign pages, and mark every value from a prototype `#gap` with the build date. Do not assume a "Shuffle", "Duel", or similar title shares a publisher or rules with a better-known game: verify the publisher
- Cache yt-dlp output as research/cache/<slug>/<videoid>.<lang>.txt after cleaning, one file per video
- WebSearch summaries can be wrong (a designer or publisher named incorrectly). Confirm credits on the BGG game page or the publisher site before writing them down
- When WebFetch gets 403, 429, or 404 on a publisher or Kickstarter page, try plain `curl -sL` (it reads some publisher stores), then the Wayback Machine: `curl -s "https://archive.org/wayback/available?url=<url>"` and fetch the snapshot it names
- Quote every URL passed to yt-dlp in zsh (`?` and `&` otherwise glob or background)
- pdftotext garbles multi-column layouts. Use `pdftotext -layout`, and read rulebook text section by section against the PDF page numbers
- Expansion rulebook PDFs often appear only on the publisher's per-game page or retailer mirrors (for example gamers-hq.de), not in search. Check the game page's downloads section before searching
- Search and BGG hits only prove a rule exists. Do not state a video's claim as a rule until the rulebook confirms it (a Forest Shuffle video claimed a no-tree mulligan the rulebook lacks)
- Third-party PDF hosts (retailer and fan mirrors) are the route when publisher and BGG pages return 403. Search "<game> rulebook pdf" and read the host's text
- For a game with many expansions, give sources.md one section per expansion with its own trust column, so unconfirmed products (named only in campaign updates) stay visibly unconfirmed
- Review photos are the best source for card text when no card list exists. Open the full-size images, transcribe each card, and note anything a piece covers
- YouTube may ask for a sign-in to prove you are not a bot. Don't work around it. The listing still gives video lengths, which are real evidence of play time
- BGG threads read well in the signed-in Chrome, but one page read can return a single post, so scroll or use `read_page` for replies. The extension blocks Reddit, so ask for pasted threads
- A publisher's rulebooks page often covers every expansion. Read the expansion rulebooks even for a base-game sheet, because they hold official short modes and variants
