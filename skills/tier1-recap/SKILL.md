---
name: tier1-recap
description: Write Tier 1 daily (24h), AIonBase (48h), and weekly recaps using sieve brief.
---

# Tier 1: Recaps

Read `skills/voice/SKILL.md` alongside this file.

## Loop
1. Pull pre-clustered, deduped context:
   ```bash
   sieve brief <page> daily_recap --window 24     # 48 for aionbase, 168 for weekly_recap
   ```
   `sieve brief` automatically excludes items already covered in `approved`/`published` ledger entries.
2. Select **8 to 12** highest-signal clusters (never pad weak news; never exceed 14).
3. Verify each selected cluster has a primary source (official post, blog, or SEC filing). If a cluster references a long thread or X Article, inspect it with `leech thread <id>` or `leech article <id>`.
4. Format:
   - Punchy opening hook line (<140 chars, names the page/window).
   - Blank line between every bullet for dwell and read-through.
   - 1 crisp fact per project, **8-14 words**, using the page's configured bullet (`■` or `-`).
   - No source URLs in the main post body (put references in a reply if needed), no empty sections, no generic wrap-up sentence.
5. For **Weekly Recaps**: start from the page's published dailies (`sieve content list --page <page> --status published`) plus a 7d `sieve brief <page> weekly_recap --window 168` gap pass.
6. Gate and record:
   ```bash
   sieve lint draft.md --page <page> --algo
   sieve content add --page <page> --series daily_recap --title "<title>" --body "$(cat draft.md)" --item-ids "<csv_ids>" --handles "<csv_handles>"
   ```
