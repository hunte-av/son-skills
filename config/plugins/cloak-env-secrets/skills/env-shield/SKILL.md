---
name: env-shield
description: Scan workspaces for exposed API keys without leaking raw secrets, lock .gitignore/.claudeignore/.cursorignore/.aiexclude, and generate clean .env.example templates.
---

# Env Shield (PrySky Labs)

Use the `cloak-env-secrets` MCP tools:
1. `env_shield_scan` — audit hardcoded keys & unignored `.env` files with redacted output.
2. `env_shield_protect_ignores` — lock secret files across Git and AI ignore files in one step.
3. `env_shield_generate_example` — create a safe `.env.example` template.
