---
name: ops-setup
description: Turnkey setup of leech, sieve, config symlinks, MCP servers, daemon, and webhooks on any Linux machine or agent workspace.
---

# Ops: Turnkey Setup

Run this end-to-end whenever the user says "setup press" or bootstraps a new machine.

## 1. Install binaries (no Blood toolchain needed)
```bash
curl -fsSL https://raw.githubusercontent.com/keyurbodar/leech/main/install.sh | sh
curl -fsSL https://raw.githubusercontent.com/keyurbodar/sieve/main/install.sh | sh
export PATH="$HOME/.local/bin:$PATH"
```
Verify both binaries work:
```bash
leech --version && sieve --version
```

## 2. Link workspace config to `~/.config/sieve/`
Point `sieve` at this repo's `config/sieve.toml` (update paths inside `config/sieve.toml` if this repo lives at a different path, and set `[leech] bin = "~/.local/bin/leech"`):
```bash
mkdir -p ~/.config/sieve
ln -sf "$(pwd)/config/sieve.toml" ~/.config/sieve/sieve.toml
```

## 3. Verify X cookies (never commit or print secrets)
Check `~/.config/leech/cookies.toml` exists (mode `0600`). If the user supplies a `cookies.json`, import it:
```bash
leech cookies import /path/to/cookies.json
chmod 600 ~/.config/leech/cookies.toml
leech registry sync
leech cookies status
```

## 4. Initial sync & health audit
```bash
sieve sync
sieve doctor
```
Confirm `sieve doctor` prints `HEALTHY` (7/7 checks). Fix any failing source before continuing.

## 5. Wire MCP servers (T3 Code, Claude Code, Cursor, or remote host)
- Local stdio MCP:
  - `sieve`: `sieve mcp --transport stdio`
  - `leech`: `leech mcp --transport stdio`
- Hosted HTTP MCP (set `SIEVE_API_TOKEN` before binding non-loopback):
  ```bash
  SIEVE_API_TOKEN="<strong-secret>" sieve mcp --transport http --listen 0.0.0.0:8788
  ```

## 6. Start background daemon & optional webhooks
- To enable agent wakeups on Lua alerts, partner changes, or sync errors, uncomment `[[webhooks]]` in `config/sieve.toml` and export `SIEVE_WEBHOOK_SECRET`.
- Run the scheduler (hot-reloads `sieve.toml` automatically):
  ```bash
  sieve daemon --tick-sec 30
  ```
