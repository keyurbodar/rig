---
name: tier2-curated
description: Write Tier 2 posts (Top Launches, Projects to Watch, Category Top-X, Tier Lists, Spotlights, Alpha of the Week).
---

# Tier 2: Curated Lists & Spotlights

Read `skills/voice/SKILL.md` alongside this file.

## Loop
1. Pull ranked picks (0 API calls; `sieve brief` already drops blacklisted handles, own page, low followers, and cooldown handles):
   ```bash
   sieve graph <tag> --window 168
   sieve brief <page> <series> --window 168
   ```
2. For **Category Top-X** (Top AI, Top DeFi, Top Perps, or any custom category):
   ```bash
   sieve sql "SELECT handle, entity_type, followers, notes FROM entities WHERE tags_csv LIKE '%<tag>%' AND entity_type = '<category>' AND partner_status != 'blacklisted' ORDER BY followers DESC LIMIT 20"
   ```
3. Pick by format:
   - **Top Launches / Projects to Watch**: prioritize `hop1_alpha` and `hop2_alpha` from `sieve graph` (projects VIPs are quoting) + real shipping in the last 7d.
   - **Builder / Project / AI Spotlight**: pick 1 eligible account, check their last 5 posts via `leech posts @handle -n 5`, explain what users can actually do in plain English.
   - **Tier Lists**: diff against last week with `sieve diff old_tier.md new_tier.md --tierlist` to highlight promotions, drops, and newcomers.
   - **Alpha of the Week**: pull from `discovered_new` or `hop2_alpha` with high `vip_in_degree` before CT notices.
4. Keep partners separate from organic picks; check `partner_status` in `sieve.db` before finalizing.
5. Gate with `sieve lint draft.md --page <page> --algo` and log via `sieve content add` (pass `--handles` so cooldowns track automatically).
