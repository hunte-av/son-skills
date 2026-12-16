**Env Shield** — zero-dependency local secret leak scanner, `.env.example` sanitizer, and one-step `.gitignore / .claudeignore / .cursorignore / .aiexclude` lock by **[PrySky Labs](https://prysky.com)**.

![Env Shield Demo](https://raw.githubusercontent.com/alter7/alter7/main/cloak-env-secrets-demo.gif)

*[Full product overview & documentation at **prysky.com/extensions/hide-env-secrets/**](https://prysky.com/extensions/hide-env-secrets/)*

---

## ⚡ Quick Install (Agent CLI & MCP)

### 1. Google Antigravity 2.0 (`agy`)
```bash
agy plugin install https://github.com/PrySky-Labs/cloak-env-secrets
```

### 2. Claude Code (`/plugin`)
```text
/plugin install PrySky-Labs/cloak-env-secrets
```
*(For Claude Code versions older than `v2.1.337`: first run `/plugin marketplace add PrySky-Labs/cloak-env-secrets`, then `/plugin install cloak-env-secrets@prysky-labs`.)*

### 3. GitHub Copilot CLI
```bash
copilot plugin marketplace add PrySky-Labs/cloak-env-secrets
```
*(Then install `Env Shield` via `/plugin install` inside `copilot`.)*

### 4. Google Gemini CLI
```bash
gemini extensions install https://github.com/PrySky-Labs/cloak-env-secrets
```

### 5. Cursor / Grok Build / Any MCP Client (`mcp.json`)
```json
{
  "mcpServers": {
    "cloak-env-secrets": {
      "command": "npx",
      "args": ["-y", "github:PrySky-Labs/cloak-env-secrets", "mcp"]
    }
  }
}
```

---

## Features
- **Redacted Workspace Leak Audit (`env_shield_scan`):** Detects hardcoded OpenAI, Anthropic, Gemini, GitHub, AWS, Slack, and DB credentials without echoing raw secret values into AI chat context.
- **1-Step Git & AI Ignore Shield (`env_shield_protect_ignores`):** Locks `.env`, `.pem`, and `.key` across `.gitignore`, `.claudeignore`, `.cursorignore`, and `.aiexclude`.
- **Safe Template Builder (`env_shield_generate_example`):** Generates shareable `.env.example` files with comments preserved and secrets stripped.
- **Full Guides & Overview:** Step-by-step documentation at **[prysky.com/extensions/hide-env-secrets/](https://prysky.com/extensions/hide-env-secrets/)**.
