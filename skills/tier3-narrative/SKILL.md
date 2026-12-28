---
name: tier3-narrative
description: Write Tier 3 high-impact posts (State of X on Y, Breaking News, Quotes, Debates, Trending / Unique narratives).
---

# Tier 3: Narrative & Breaking

Read `skills/voice/SKILL.md` alongside this file.

## Loop
1. Detect live breakouts and debates (0 API calls):
   ```bash
   sieve trends <tag> --window 24          # p90 breakout items + high distinct-author terms
   sieve graph <tag> --window 48           # Tarjan SCC debate clusters
   sieve query "<topic>" -n 20             # FTS5 history across all ingested items
   ```
2. Drill into primary sources before forming an angle:
   - `leech thread <post_id>` for full conversation context.
   - `leech article <post_id>` for full X Article Markdown.
3. Choose the right shape for dwell and read-through:
   - **Breaking News**: 1 sharp headline (<120 chars), 2-3 spaced factual bullets (what happened, numbers/source, why it matters for the ecosystem).
   - **Quote Post**: 1-2 punchy lines adding concrete data, context, or a sharp counter-angle (never "Great thread!").
   - **State of X on Y / Unique Post**: strong opening thesis (<140 chars), 3-5 spaced data-backed points naming real projects and numbers, zero filler wrap-up.
4. Gate with `sieve lint draft.md --page <page> --algo` and save via `sieve content add`.
