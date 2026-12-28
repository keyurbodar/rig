---
name: tier1-recap
description: Write daily (24h), AIonBase (48h), and weekly CT recaps using sieve brief.
---

# Tier 1: Recaps

Read `skills/voice/SKILL.md` alongside this file.

## Loop
1. Pull pre-clustered, deduped items (already skips covered items from `approved`/`published` posts):
   ```bash
   sieve brief <page> daily_recap --window 24     # 48 for aionbase, 168 for weekly_recap
   ```
2. Pick **8-12** strongest items (never pad weak news; cap at 14). Check threads/articles with `leech thread <id>` or `leech article <id>` if needed.
3. Categorize in strict order when using sections:
   - **NEWS**: official accounts only (e.g. `@base`, `@coinbase`, official protocol accounts).
   - **STATS**: main point is a real figure (volume, TVL, fees, supply).
   - **LAUNCHES**: product, vault, market, or app goes live.
   - **ECOSYSTEM**: everything else.
4. Format:
   - Short hook line (<140 chars, normal case, no all-caps).
   - Blank line between bullets for easy scanning and dwell.
   - One line per item: `<bullet> @handle plain fact with figure.` (8-14 words).
   - No URLs in the post body, no filler outro, no drafting notes inside the copy.
5. Include a short **Owner Check** block *below* the post listing: time window used, any non-official/unverified items, or chain-affiliation doubts.
6. For **Weekly Recaps**: check `sieve content list --page <page> --status published` + run `sieve brief <page> weekly_recap --window 168` to catch gaps.
7. Gate and log:
   ```bash
   sieve lint draft.md --page <page> --algo
   sieve content add --page <page> --series daily_recap --title "<title>" --body "$(cat draft.md)" --item-ids "<csv_ids>" --handles "<csv_handles>"
   ```
