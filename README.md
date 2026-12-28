# rig

Editorial operations workspace built on [leech](https://github.com/keyurbodar/leech) + [sieve](https://github.com/keyurbodar/sieve).

## Dependencies (Prebuilt Linux `x86_64`)

```bash
curl -fsSL https://raw.githubusercontent.com/keyurbodar/leech/main/install.sh | sh
curl -fsSL https://raw.githubusercontent.com/keyurbodar/sieve/main/install.sh | sh
```

To bootstrap on any machine or agent (T3 Code, Claude Code, Cursor, OpenClaw), open this folder and say:

> "Setup rig using `AGENTS.md` and `skills/ops-setup/SKILL.md`."

## Layout

```text
rig/
  AGENTS.md                        # Rattle-style router (setup, 3 content tiers, 4 ops skills)
  config/
    sieve.toml                     # Pages, X lists, own-page telemetry, RSS/SEC, partners_sheet, webhooks
    lint.toml                      # Fail-closed anti-slop rules
    hooks/
      vip_alert.lua                # Sandboxed Lua 5.1 breakout/breaking alerts
    entities/                      # Strictly organic ecosystem projects (zero partners mixed in)
      base.csv
      aionbase.csv
      robinhood.csv
      elysium.csv
  skills/
    voice/SKILL.md                 # Shared house voice and 5-page nuances
    tier1-recap/SKILL.md           # Daily (24h), AIonBase (48h), Weekly recaps
    tier2-curated/SKILL.md         # Launches, Top Projects, Tier Lists, Spotlights, Alpha
    tier3-narrative/SKILL.md       # State of X, Breaking News, Quotes, Debates
    ops-setup/SKILL.md             # Turnkey install, cookies, MCP wiring, daemon, webhooks
    ops-discovery/SKILL.md         # Daily NEW project discovery and verification
    ops-hygiene/SKILL.md           # Weekly active/dormant audit, open-ended categories, doctor
    ops-partners/SKILL.md          # Partner sheet cadence, delta webhooks, strict separation
    ops-perf/SKILL.md              # 30-day own-page distribution telemetry
```
