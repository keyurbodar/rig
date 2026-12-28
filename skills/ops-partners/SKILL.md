---
name: ops-partners
description: Manage partner sheet sync cadence, status deltas (active/expired/blacklisted), strict separation from ecosystem CSVs, and webhook alerts.
---

# Ops: Partner Management

## Hard boundaries
- **Never mix partners into `config/entities/*.csv`.** Ecosystem CSVs are organic projects/builders only.
- Partner status (`active`, `expired`, `blacklisted`) is owned strictly by `partners_sheet` (live Google Sheet) or a separate `config/partners.csv`.
- Blacklisted handles are enforced fail-closed by `sieve lint` and excluded automatically from `sieve graph` VIP seeds and `sieve brief` candidates.

## Cadence & delta detection
1. Set `partners_sheet` cron in `config/sieve.toml` to your desired interval (default every 6h: `0 */6 * * *`, or daily / every 30h via cron/daemon).
2. On every `sieve sync partners_sheet`:
   - `sieve` compares incoming statuses against `sieve.db` before upserting.
   - Any transition (`none -> active`, `active -> expired`, `* -> blacklisted`, etc.) emits a `partner_change` event and fires any configured `[[webhooks]]` subscribed to `"partner_change"`.
3. Inspect current partner counts anytime (0 API calls):
   ```bash
   sieve sql "SELECT partner_status, COUNT(*) AS n FROM entities WHERE partner_status != 'none' GROUP BY partner_status"
   ```
4. List recently updated blacklisted or active partners:
   ```bash
   sieve sql "SELECT handle, partner_status, tags_csv FROM entities WHERE partner_status IN ('active', 'blacklisted') ORDER BY partner_status, handle"
   ```
