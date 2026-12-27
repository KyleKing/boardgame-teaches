# Polling and cached-data tool

Moved out of `HANDOFF.md` on 2026-12-27, otherwise unchanged from 2026-12-26.
This is a separate tool that will live in its own repo.

## State

Research and design only. No code was written and no repo exists yet. The research ran as three web-search agents (PR review polling, deal-monitoring tools, scraper architecture). Findings marked unverified were not confirmed by a primary source.

## Goal

Build a personal-use Python tool that serves this repo first and generalizes later.

- Deal alerts for games I want to buy under $80 landed (item plus shipping to Mexico or the US, in USD). First targets are [Warp's Edge: Viren Invasion](https://boardgamegeek.com/boardgameexpansion/321438/warps-edge-viren-invasion) and [Stone Age: The Expansion](https://boardgamegeek.com/boardgameexpansion/107576/stone-age-the-expansion). The sources are BGG GeekMarket, new want-to-trades the same day, and sites BGG doesn't aggregate or gets wrong (Game Nerdz, Noble Knight, eBay, Mercado Libre MX). BGG shows stale prices and 404 links, so the tool must check the vendor page.
- A local cache of BGG data (forum threads and game metadata) for this repo, so research like `research/cache/<game>/S1..S7` stops being hand-collected, and BGG sees one polite fetch per URL.
- Later, the same fetch-and-diff core reused for PR review polling (below).

## Architecture decisions

Stitch tiers together.

- Push sources need no polling. eBay saved-search emails, BGG subscription emails, and "notify me" restock forms land in Gmail. A mail-ingest adapter turns each email into a `Listing` event.
- Pull sources get polled only where no push exists: GeekMarket, Noble Knight, Game Nerdz, Mercado Libre MX search.
- Both tiers write to one SQLite observations table. Alert only on a change in price, availability, or currency.

Shared fetch cache (used by deals, the BGG cache, and boardgame-teaches research).

- Stores raw responses on disk keyed by URL, with ETag, Last-Modified, and a TTL. Parsing reads from the cache, so a parser fix replays without refetching.
- Mirrors the layout `research/cache/` already uses by hand.

BGG cache.

- Forum thread watcher: per game, remember the last-seen article ID and fetch only newer posts.
- Game metadata via the official XML API2. It needs a registration token, wants about 5 seconds between requests, is non-commercial, and bars AI/LLM training. Confirm the current terms text before relying on any of this (the agent read it from search snippets because the wiki returned 403).
- GeekMarket has no documented listing endpoint. Inspect "Buy a copy" in DevTools for the internal JSON call. That endpoint is unsupported and outside the API terms, so keep it to personal-scale, low-rate use.

Extraction order per adapter: JSON-LD, then `__NEXT_DATA__` or XHR JSON, then Shopify or WooCommerce APIs, then selectors (`selectolax`, `parsel`).

Validation and state: pydantic `Listing` (price, currency, availability, shipping, `fetched_at`, status enum `ok|gone|blocked|ambiguous`), canary checks per adapter (item count, price above 0, field set) so a silent zero never reads as success, and a saved-HTML fixture per adapter for replay tests.

Where AI fits: generate selectors once (Crawl4AI `generate_schema()`), cache them, regenerate on adapter failure only, and require the patch to pass the fixtures plus my review. At runtime an LLM only classifies listings that fail validation (for example "is this the Viren Invasion expansion or the base game"). No browser agents in the scheduled loop.

Runner: `launchd` timer, one short process per run, lock file, jitter, per-site rate limit, ntfy for alerts and for "solve me" prompts.

```
timer -> runner (lock, jitter, per-site rate limit, ETag)
  -> Adapter.fetch(): curl_cffi, else Patchright, else CDP Chrome
  -> Adapter.parse(): hidden JSON, then selectors (cached LLM-generated)
  -> pydantic Listing -> canary checks -> SQLite -> diff -> ntfy
mail-ingest adapter -> Listing (no fetch)
challenge detected -> ntfy "solve me" -> wait on visible Chrome -> resume
canary fails -> save HTML snapshot -> LLM proposes patch -> must pass fixtures -> human review
```

Each adapter exposes `fetch`, `parse`, and `canary_url`. The runner owns retries, rate limits, and state.

## Reuse from web-to-kindle

Source: `~/Developer/local-code/web-to-kindle/main.py` (442 lines, sync Playwright). Copy these patterns into the new repo. Decision: Python, new repo, copy patterns, no shared library yet.

- Persistent real-Chrome profile (`launch_persistent_context`, profile in `~/.cache/...`) with a human-solved Cloudflare check
- 1Password item for login (`_op_field`, `ensure_signed_in`)
- Raw HTML on disk plus a manifest (`book.json`), so reruns fetch only what is missing
- Jittered delays, a longer pause every so often, and `caffeinate` for long runs
- A failing item is logged and skipped, and the run exits nonzero naming it

It does not cover scheduling, diffing, alerting, canaries, or multiple sites. Its headful window opening every run does not suit a 3-minute poll.

## Open decision: browser strategy

Decide in the build session. Prototype both against one real login/captcha site (Game Nerdz or Noble Knight) and pick on evidence.

- Attach to my Chrome over CDP (`connect_over_cdp`, dedicated `--user-data-dir`). Quiet polling, and I solve captchas when ntfy asks. Risks: profile lock when Chrome is already open, expired sessions that look logged out. The pause-and-resume loop had no write-up, so it is unproven.
- Reuse the headful persistent context. Proven on Royal Road, simplest, but a window opens each run, so it suits a few runs a day and not every few minutes.

Prefer `curl_cffi` with no browser wherever a site allows it, and only drop to a browser on a block. Patchright is the Playwright fork to try first if a browser is needed (Chromium only, pin the version). Camoufox and Zendriver are fallbacks, and their maintenance status is unverified.

## Existing tools (do not rebuild these)

- changedetection.io (self-hosted): Playwright fetcher, scripted login steps, price and restock mode, Apprise notifications. Good for plain vendor pages. Captcha handling is unverified. Try it on Noble Knight and Game Nerdz before writing adapters for them.
- eBay: use native saved-search email alerts (this feeds the mail-ingest adapter). The Finding API is gone. The Browse API replaces it and reportedly lags 10 to 15 minutes on new listings.
- BGG wishlist alerts via boardgameprices.com: one review says it works. Unverified.
- Nothing found does the GeekMarket landed-price filter (item plus shipping, converted to USD). That is the custom part.

## PR review polling (later, then generalize)

Goal: know within 3 minutes that a review is ready, across dozens of PRs in several repos, without the GraphQL budget becoming a problem. This shares the poller shape (timer, state, diff, ntfy), so build it as the second adapter family once the board game runner works. If it holds up, the runner is the general tool.

- One batched GraphQL query every 60 to 120 seconds: `nodes(ids:[...])` over cached PR node IDs with `reviews(last:1)` and `comments(last:1)` (bots like CodeRabbit may post issue comments, not reviews).
- Expected cost is about 1 point per poll, so 30 to 60 of the 5,000 hourly points. Unverified. Check `rateLimit{cost}` on the first run.
- Refresh the PR list every 10 to 15 minutes with one `viewer.pullRequests` query.
- Optional cross-check: REST `/notifications` with `If-Modified-Since` (free `304`s, needs a classic PAT). Whether bot reviews reliably appear there is unverified.
- Skip HTML scraping of GitHub (acceptable-use policy, and the GraphQL cost makes it unnecessary), `gh webhook forward` and smee.io (dev tools), and per-repo Actions workflows (do not scale).
- Not evaluated: gh-dash, gh-notify, Octobox. Look at them before building.
- Follow the GitHub API budget section in my global CLAUDE.md (`gh-budget.sh`, `gh-spend.py`).

## Stack

Python 3.13, `uv`, `pydantic`, `curl_cffi`, Patchright or Playwright, `selectolax` and `parsel`, `extruct`, SQLite (stdlib), `pytest` with saved fixtures, `launchd`, `ntfy`. Skip Scrapy and Crawlee (built for large crawls). `pytest-recording` may not capture `curl_cffi` traffic (unverified), so use saved files at the boundary if it does not.

## Common failures to design against

- Silent zero results (canaries)
- Soft 404s that redirect to a category or search page (the BGG 404 case)
- Price semantics: sale versus list, VAT, shipping added at checkout, currency chosen by geo
- Expired sessions that look like a logged-out page
- Chrome profile left locked by another process
- Stealth forks lagging upstream Playwright

## Next

1. Pick a repo name and create it under `~/Developer/kyleking/` (I choose, then tell the agent).
1. Spike: inspect GeekMarket "Buy a copy" for game 321438 in DevTools and record the endpoint, auth, and fields in the repo.
1. Try changedetection.io on Noble Knight and Game Nerdz for the two targets before writing those adapters.
1. Build runner, Listing model, SQLite, ntfy, and the fetch cache with one adapter end to end, with a fixture and canary.
1. Add the mail-ingest adapter for eBay alerts.
1. Add the BGG thread watcher and point `research/cache/` at the shared cache.
1. PR poller as the second adapter family.

## Conflict with an earlier constraint

The constraints in `HANDOFF.md` say not to bypass the BGG Cloudflare check and to ask Kyle to paste threads. The BGG thread watcher and GeekMarket spike must respect that. Use the official XML API with a token, or Kyle's own signed-in browser session at human pace, and never a stealth fork against BGG. Resolve this with Kyle before step 2 or step 6 of Next.

## Unverified

- GraphQL cost of about 1 point per poll, and bot reviews appearing in `/notifications`
- Any GeekMarket endpoint
- changedetection.io captcha handling
- BGG API token requirement and exact terms
- Camoufox, nodriver, and Zendriver maintenance
- boardgameprices.com wishlist alert coverage
- Whether `pytest-recording` captures `curl_cffi`
