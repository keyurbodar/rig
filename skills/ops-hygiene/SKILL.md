---
name: ops-hygiene
description: Weekly ecosystem freshness, active vs dormant audit, partner sheet separation, and system health.
---

# Ops: Ecosystem Hygiene & Partner Separation

## Rules
- **Strict separation**: ecosystem projects live ONLY in `config/entities/<eco>.csv`. Partners (`active`, `expired`, `blacklisted`) live strictly in the live Google Sheet (`partners_sheet`) and `config/partners.csv`; never mix partners into ecosystem CSVs.
- **Open-ended categories**: use starter categories (`defi`, `ai`, `infra`, `consumer`, `perps`, `rwa`, `gaming`, `wallet`, `social`, `memecoin`) or define new ones as needed.

## Weekly sweep
1. Check active vs dormant projects (0 API calls):
   ```bash
   sieve sql "SELECT e.handle, e.entity_type, e.followers, COUNT(i.id) AS posts_14d FROM entities e LEFT JOIN items i ON LOWER(i.author_handle) = LOWER(e.handle) AND i.created_at_epoch >= strftime('%s','now') - 1209600 WHERE e.partner_status = 'none' GROUP BY e.handle ORDER BY posts_14d DESC LIMIT 40"
   ```
2. Batch-check account health for dormant candidates via `leech user @h1 @h2 ...` (up to 100 per call).
   - Mark `Suspended` / `NotFound` or 14d+ silent accounts (not protected by a recent Tier List in `content_items`) as `dormant` or `archived`.
3. Reconcile partners (runs automatically on cron; run manually anytime):
   ```bash
   sieve sync partners_sheet
   ```
   Any status change (`none`/`active`/`expired`/`blacklisted`) automatically fires `partner_change` webhooks configured in `sieve.toml`.
4. Audit system health:
   ```bash
   sieve doctor
   ```
   Must report `HEALTHY` (7/7 checks).
