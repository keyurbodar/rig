---
name: ops-setup
description: Turnkey setup of leech, sieve, config symlinks, MCP servers, daemon, and webhooks on any Linux machine or agent workspace.
---

# Ops: Turnkey Setup

Run this end-to-end whenever the user says "setup rig" or bootstraps a new machine.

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
Symlink this repo's `config/` directory (or files) into `~/.config/sieve/` so `sieve.toml`, `lint.toml`, `hooks/`, and `entities/` resolve automatically:
```bash
mkdir -p ~/.config/sieve
ln -sf "$(pwd)/config/sieve.toml" ~/.config/sieve/sieve.toml
ln -sf "$(pwd)/config/lint.toml" ~/.config/sieve/lint.toml
ln -sfn "$(pwd)/config/hooks" ~/.config/sieve/hooks
ln -sfn "$(pwd)/config/entities" ~/.config/sieve/entities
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
- **Local mode (default — zero tokens required):**
  - `sieve`: `sieve mcp --transport stdio`
  - `leech`: `leech mcp --transport stdio`
- **Hosted HTTP MCP mode (only when exposing over a VPS / network):**
  - Generate `SIEVE_API_TOKEN` automatically if not already set (store in `~/.config/sieve/.env`, `chmod 600`, never commit to git):
    ```bash
    mkdir -p ~/.config/sieve
    if [ ! -f ~/.config/sieve/.env ] || ! grep -q '^SIEVE_API_TOKEN=' ~/.config/sieve/.env; then
      printf 'SIEVE_API_TOKEN=%s\n' "$(openssl rand -hex 32)" >> ~/.config/sieve/.env
      chmod 600 ~/.config/sieve/.env
    fi
    set -a && . ~/.config/sieve/.env && set +a
    sieve mcp --transport http --listen 0.0.0.0:8788
    ```

## 6. Start background daemon & optional webhooks
- **Optional webhooks:** if the user provides a webhook URL (Discord/Slack/Telegram/n8n/agent endpoint), add a `[[webhooks]]` block in `config/sieve.toml`.
  - For plain Discord/Slack/Telegram webhooks, omit `secret_env`.
  - If the receiver supports HMAC-SHA256 (`X-Sieve-Signature`), generate `SIEVE_WEBHOOK_SECRET` automatically into `~/.config/sieve/.env`:
    ```bash
    if ! grep -q '^SIEVE_WEBHOOK_SECRET=' ~/.config/sieve/.env 2>/dev/null; then
      printf 'SIEVE_WEBHOOK_SECRET=%s\n' "$(openssl rand -hex 32)" >> ~/.config/sieve/.env
      chmod 600 ~/.config/sieve/.env
    fi
    ```
- Run the scheduler (hot-reloads `sieve.toml` automatically):
  ```bash
  [ -f ~/.config/sieve/.env ] && { set -a && . ~/.config/sieve/.env && set +a; }
  sieve daemon --tick-sec 30
  ```
