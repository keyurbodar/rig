---
name: ops-evolve
description: Safe checklist for adding new pages, editing config/sieve.toml, updating Lua hooks, or adding/editing skills in rig.
---

# Ops: Updating & Evolving rig

Follow the matching checklist whenever you change `rig` so nothing drifts or breaks silently.

## 1. Adding a new page
1. Add a `[[pages]]` block to `config/sieve.toml` (`name`, `handle`, `tag`, `recap_window_hours`, `bullet`, `min_followers`, `spotlight_cooldown_days`).
2. Add its `[[sources]]` blocks in `config/sieve.toml`:
   - Ecosystem feed(s) (`x_list`, `x_search`, `rss`) tagged with the new `tag`.
   - Own-page telemetry source (`name = "own_<page>"`, `kind = "x_user"`, `target = "<handle>"`, `cron = "0 */6 * * *"`).
3. Create `config/entities/<tag>.csv` with header `handle,category,role,status,chain_proof,notes` (organic projects only, zero partners) and wire it as a `csv_sheet` source.
4. Add 1 line under `## Page notes` in `skills/voice/SKILL.md`.
5. Verify:
   ```bash
   sieve sync own_<page>
   sieve doctor
   ```

## 2. Editing `config/sieve.toml` or `config/lint.toml`
- `sieve daemon` hot-reloads `sieve.toml` automatically on its next tick (no restart needed).
- Always run `sieve doctor` after any TOML edit to catch syntax errors, duplicate names, or broken file paths.
- After editing `config/lint.toml`, test on a sample draft: `sieve lint sample.md --algo`.

## 3. Adding or editing a Lua hook (`config/hooks/*.lua`)
- Every hook receives globals `source_name` (string) and `items` (array of item tables) and **must return a table** of `{ topic = "...", message = "...", item_ids = { ... } }`.
- Wire it on a source via `on_ingest = "~/.config/sieve/hooks/<name>.lua"`.
- Test immediately before walking away:
  ```bash
  sieve sync <source_name>
  ```
  Confirm zero `RulesError.Lua` errors on stderr and verify alerts print cleanly.

## 4. Adding or editing a skill (`skills/<name>/SKILL.md`)
- Keep every skill short (~30-60 lines), plain CT English, zero fluff or duplicated rules.
- Put YAML frontmatter (`name`, `description`) at the top.
- Add or update its 1-line row in `AGENTS.md` so agents actually route to it.
- Commit changes in `rig` (`git status` -> `git commit` -> `git push`) so every machine/agent pulls the latest version.
