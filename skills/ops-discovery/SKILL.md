---
name: ops-discovery
description: Daily discovery of new active projects and builders getting VIP or ecosystem attention.
---

# Ops: Ecosystem Discovery

## Loop
1. Pull newly discovered handles (0 API calls):
   ```bash
   sieve graph <tag> --window 48
   sieve trends <tag> --window 48
   ```
   Focus on `discovered_new` (`NEW`) handles ranked by `vip_in_degree` and `score_bps`.
2. Batch-verify top candidates in 1 API call:
   ```bash
   leech user @cand1 @cand2 @cand3 --format json
   ```
   For promising accounts (real product/builder, active within 14d, not a generic KOL or partner/blacklisted handle), check their last 5 posts with `leech posts @cand1 -n 5` to capture a `chain_proof` URL.
3. Propose a compact table for human approval (`handle`, `category`, `role`, `followers`, `chain_proof`, `notes`).
   - Categories are **open-ended**: starter examples include `defi`, `ai`, `infra`, `consumer`, `perps`, `rwa`, `gaming`, `wallet`, `social`, `memecoin`, and you may define new categories freely when an ecosystem evolves.
4. On approval:
   - **`add`**: append 1 row to `config/entities/<eco>.csv` (never add partners to ecosystem CSVs) and run `sieve sync entities_<eco>`.
   - **`ignore`**: record with `status = archived` so it is not pitched again.
