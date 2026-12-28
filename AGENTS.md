# rig

Editorial operations workspace powered by `leech` (X collector) and `sieve` (intelligence, attention graph, telemetry, ledger, linter, webhooks).

## Dependencies

- **[leech](https://github.com/keyurbodar/leech)** (X collector, cookie pool, self-healing GraphQL):
  `curl -fsSL https://raw.githubusercontent.com/keyurbodar/leech/main/install.sh | sh`
- **[sieve](https://github.com/keyurbodar/sieve)** (SQLite/FTS5 store, VIP attention graph, trends, telemetry, linter, webhooks, MCP):
  `curl -fsSL https://raw.githubusercontent.com/keyurbodar/sieve/main/install.sh | sh`

| Task | Read | Primary Tool |
|---|---|---|
| First-time setup, install, MCP wiring, daemon, webhooks | [skills/ops-setup/SKILL.md](skills/ops-setup/SKILL.md) | `curl` + `sieve doctor` |
| Tier 1: Daily (24h), AIonBase (48h), Weekly Recaps | [skills/tier1-recap/SKILL.md](skills/tier1-recap/SKILL.md), then [skills/voice/SKILL.md](skills/voice/SKILL.md) | `sieve brief <page> <series>` |
| Tier 2: Launches, Top Projects, Tier Lists, Spotlights, Alpha | [skills/tier2-curated/SKILL.md](skills/tier2-curated/SKILL.md), then [skills/voice/SKILL.md](skills/voice/SKILL.md) | `sieve graph` + `sieve brief` |
| Tier 3: State of X, Breaking News, Quotes, Debates | [skills/tier3-narrative/SKILL.md](skills/tier3-narrative/SKILL.md), then [skills/voice/SKILL.md](skills/voice/SKILL.md) | `sieve trends` + `sieve graph` + `leech thread` |
| Discovery: Find and verify new active projects | [skills/ops-discovery/SKILL.md](skills/ops-discovery/SKILL.md) | `sieve graph` + `leech user` |
| Hygiene: Active/dormant audit, categorizing, pruning, doctor | [skills/ops-hygiene/SKILL.md](skills/ops-hygiene/SKILL.md) | `sieve sql` + `sieve doctor` |
| Partners: Partner sheet cadence, deltas, blacklist isolation | [skills/ops-partners/SKILL.md](skills/ops-partners/SKILL.md) | `sieve sync partners_sheet` |
| Telemetry: Own-page reach, posting hours, format review | [skills/ops-perf/SKILL.md](skills/ops-perf/SKILL.md) | `sieve perf <page>` |

## Non-negotiable rules
1. Never scrape X manually when `sieve` already has the data (`query`, `brief`, `graph`, `trends`, `perf`, `sql`).
2. Never mix partners into `config/entities/*.csv`. Partners live strictly in `partners_sheet` / `config/partners.csv`.
3. Categories are open-ended: agents may use starter categories or define new ones freely.
4. Every draft must pass `sieve lint <draft> --page <page> --algo` (exit 0) and be logged via `sieve content add` (human approves/publishes).
