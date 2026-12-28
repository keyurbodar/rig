---
name: tier3-narrative
description: Write Tier 3 CT posts (State of X on Y, Breaking News, Quotes, Debates, Trending / Unique takes).
---

# Tier 3: Breaking, Quotes & Narratives

Read `skills/voice/SKILL.md` alongside this file.

## Loop
1. Spot live breakouts and debates (0 API calls):
   ```bash
   sieve trends <tag> --window 24          # p90 breakouts + high distinct-author surges
   sieve graph <tag> --window 48           # live back-and-forth debates (SCCs)
   sieve query "<topic>" -n 20             # FTS5 history
   ```
2. Verify primary sources before writing:
   - `leech thread <post_id>` for full thread context.
   - `leech article <post_id>` for full X Article text.
3. Match the shape to CT:
   - **Breaking**: 1 sharp line with the exact number/comparison (`$87.6M today vs $2.1M usual`), then 2-3 spaced factual lines. Skip bare "BREAKING:" spam.
   - **Quote Post**: 1-2 blunt lines adding data, context, or a sharp angle (never "Great thread!").
   - **State of X on Y / Unique**: strong hook (<140 chars), 3-5 spaced data-backed points naming real projects and numbers, no filler closer.
   - **Casual CT Watchlist / Question**: plain text, no graphics clutter (`my top picks on Base right now: ... what am i missing?`) to drive replies.
4. Offer 2-3 quick hook options when helpful so the owner picks the energy.
5. Gate with `sieve lint draft.md --page <page> --algo` and log via `sieve content add`.
