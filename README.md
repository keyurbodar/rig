# rig

Our CT content and ecosystem intel workspace.

It connects two tools into one simple workflow for the team and AI agents:
- **[leech](https://github.com/keyurbodar/leech)** pulls X posts, lists, threads, and articles fast without burning quota.
- **[sieve](https://github.com/keyurbodar/sieve)** stores everything in one searchable DB, clusters stories, ranks who VIPs are quoting, tracks page performance, watches partner changes, and lints drafts before posting.
- **`rig` (this repo)** holds our config, Lua alerts, organic ecosystem project lists, and step-by-step agent skills for writing and ops.

## Quick Setup

Install the two binaries (Linux `x86_64`, no extra runtimes needed):

```bash
curl -fsSL https://raw.githubusercontent.com/keyurbodar/leech/main/install.sh | sh
curl -fsSL https://raw.githubusercontent.com/keyurbodar/sieve/main/install.sh | sh
```

Then clone this repo, open it in T3 Code, Claude Code, Cursor, or OpenClaw, and tell your agent:

> "Setup rig"

The agent handles config symlinks, cookie checks, initial sync, MCP wiring, and optional daemon/webhook setup automatically via [skills/ops-setup/SKILL.md](skills/ops-setup/SKILL.md).

## Where Everything Lives

- **[AGENTS.md](AGENTS.md)** - task router and rules for agents
- **`config/`** - `sieve.toml`, `lint.toml`, Lua hooks (`hooks/`), and organic project lists (`entities/*.csv`, kept strictly separate from partners)
- **`skills/`** - short, focused playbooks for recaps, curated lists, narratives, hook teardowns, competitor checks, project discovery, partner sync, page perf, and updating `rig`
