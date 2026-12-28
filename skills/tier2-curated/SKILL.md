---
name: tier2-curated
description: Write Tier 2 curated series (Top Launches, Top Projects, Category Top-X, Tier Lists, Spotlights, Alpha of the Week).
---

# Tier 2: Curated Series

Read `skills/voice/SKILL.md` alongside this file.

## Loop
1. Gather ranked candidates (0 API calls):
   ```bash
   sieve graph <tag> --window 168
   sieve brief <page> <series> --window 168
   ```
   `sieve brief` already filters out the page's own handle, blacklisted handles, accounts below `min_followers`, and handles inside `spotlight_cooldown_days`.
2. For **Category Top-X** (e.g. Top AI / Top DeFi / Top Perps / any custom category):
   ```bash
   sieve sql "SELECT handle, entity_type, followers, notes FROM entities WHERE tags_csv LIKE '%<tag>%' AND entity_type = '<category>' AND partner_status != 'blacklisted' ORDER BY followers DESC LIMIT 20"
   ```
3. Pick by subtype:
   - **Top Launches / Projects to Watch**: prioritize `hop1_alpha` and `hop2_alpha` from `sieve graph` (projects quoted by VIPs) + confirmed shipping in the last 7d.
   - **Builder / Project / AI Spotlight**: pick 1 eligible candidate with concrete recent milestones; inspect their last 5 posts via `leech posts @handle -n 5` before writing.
   - **Tier Lists**: compare against last week's file with `sieve diff old_tier.md new_tier.md --tierlist` to call out promotions, demotions, and new entries.
   - **Alpha of the Week**: focus on `discovered_new` or `hop2_alpha` handles with high `vip_in_degree` before mainstream coverage.
4. Never mix partner obligations into organic rankings; check `partner_status` in `sieve.db` if needed.
5. Gate with `sieve lint draft.md --page <page> --algo` and record via `sieve content add` (include `--handles` so spotlight cooldowns activate automatically).
