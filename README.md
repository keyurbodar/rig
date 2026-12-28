# rig

CT content & intel workspace built on [leech](https://github.com/keyurbodar/leech) + [sieve](https://github.com/keyurbodar/sieve).

## Install Deps (Linux `x86_64`)

```bash
curl -fsSL https://raw.githubusercontent.com/keyurbodar/leech/main/install.sh | sh
curl -fsSL https://raw.githubusercontent.com/keyurbodar/sieve/main/install.sh | sh
```

Open this folder in any agent (T3 Code, Claude Code, Cursor, OpenClaw) and say:

> "Setup rig using `AGENTS.md` and `skills/ops-setup/SKILL.md`."

## Layout

```text
rig/
  AGENTS.md                        # Task router + hard rules
  config/
    sieve.toml                     # Pages, X lists, own-page perf, RSS/SEC, partners_sheet, webhooks
    lint.toml                      # Anti-slop bans
    hooks/
      vip_alert.lua                # Sandboxed Lua 5.1 breakout/breaking alerts
    entities/                      # Organic ecosystem projects only (zero partners mixed in)
      base.csv
      aionbase.csv
      robinhood.csv
      elysium.csv
  skills/
    voice/SKILL.md                 # Plain CT voice, metric rules, page notes, anti-slop bans
    tier1-recap/SKILL.md           # Daily (24h), AIonBase (48h), Weekly recaps
    tier2-curated/SKILL.md         # Launches, Top Projects, Tier Lists, Spotlights, Alpha
    tier3-narrative/SKILL.md       # State of X, Breaking News, Quotes, Debates
    hooks/SKILL.md                 # Reverse-engineer viral CT posts/threads into templates
    competitors/SKILL.md           # Benchmark rival CT pages & winning formats
    ops-setup/SKILL.md             # Turnkey install, cookies, MCP, daemon, webhooks
    ops-discovery/SKILL.md         # Daily NEW project discovery
    ops-hygiene/SKILL.md           # Weekly active/dormant audit & doctor
    ops-partners/SKILL.md          # Partner sheet cadence, deltas, strict separation
    ops-perf/SKILL.md              # 30-day own-page telemetry & posting hours
    ops-evolve/SKILL.md            # How to add pages, edit config/Lua hooks, or add skills cleanly
```
