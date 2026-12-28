---
name: ops-perf
description: Weekly closed-loop distribution telemetry across all 5 media pages using sieve perf.
---

# Ops: Performance Telemetry

## Loop
1. Sync your 5 own-page `x_user` sources (or let `sieve daemon` sync them every 6h):
   ```bash
   sieve sync own_basehub
   sieve sync own_aionbase
   sieve sync own_robinhub
   sieve sync own_robinhoodhub
   sieve sync own_elysiumhub
   ```
2. Run 30-day telemetry per page (0 API calls):
   ```bash
   sieve perf basehub --window 720
   sieve perf aionbase --window 720
   sieve perf robinhub --window 720
   sieve perf robinhoodhub --window 720
   sieve perf elysiumhub --window 720
   ```
3. Review the 4 X-algorithm signals:
   - **`breakout_ratio` (`median_views / followers`)**: measures out-of-network (`oon`) reach.
   - **`quote/like` and `reply/like` bps**: high-weight positive signals in X ranking.
   - **`Best Posting Hours (UTC)`**: schedule your 3 daily posts spaced >=3h apart around top UTC hours to avoid `author_diversity` decay.
   - **`Top Posts`**: inspect hook length and formatting of top 5 posts and feed winning patterns into `skills/voice/SKILL.md`.
