# TapBelt MCP Quickstart

Connect any MCP-compatible AI client, coding agent, or IDE to TapBelt's hosted 81-tool Streamable HTTP MCP server (`https://tapbelt.com/mcp`) in under 60 seconds, with zero local servers, binaries, or manual Meta API keys required.

- **Hosted MCP Endpoint:** `https://tapbelt.com/mcp`
- **Official Claude Connector (1-Click):** [https://claude.ai/directory/connectors/tapbelt](https://claude.ai/directory/connectors/tapbelt)
- **Transport:** Stateless Streamable HTTP (JSON-RPC 2.0: `2025-11-25`, `2025-06-18`, `2025-03-26`, `2024-11-05`)
- **Discovery Manifest:** `https://tapbelt.com/.well-known/mcp.json`
- **Live Canonical Docs:** `https://tapbelt.com/llms.txt` | `https://tapbelt.com/docs/quickstart.md`

---

## Connect by AI Client

### Claude (Web, Desktop & Mobile)
- **1-Click Official Directory:** Install from [https://claude.ai/directory/connectors/tapbelt](https://claude.ai/directory/connectors/tapbelt).
- **Or Manual Custom Connector:** Open `https://claude.ai/` -> **Settings -> Connectors -> Add custom connector** -> Name `TapBelt`, URL `https://tapbelt.com/mcp` (leave OAuth Client ID and Client Secret blank) -> **Add -> Connect**.

### Claude Code
```bash
claude mcp add --transport http tapbelt https://tapbelt.com/mcp
```
Inside Claude Code, run `/mcp` (or `claude mcp login tapbelt`) to finish OAuth 2.1 in your browser.

### ChatGPT
1. Open `https://chatgpt.com/` -> **Settings -> Apps & Connectors -> Add MCP server**.
2. Enter `https://tapbelt.com/mcp` with OAuth authentication (leave Client ID & Secret blank).
3. Approve access in your browser and run `whoami`.

### Muse (`muse.ai`)
Connect TapBelt via the Muse Connector catalog (once listed) or configure `https://tapbelt.com/mcp` (Streamable HTTP + OAuth 2.1). See [docs/muse.md](./muse.md).

### Codex CLI
```bash
codex mcp add tapbelt --url https://tapbelt.com/mcp
codex mcp login tapbelt
```

### Gemini CLI
**Option 1: Direct remote MCP server:**
```bash
gemini mcp add --transport http --scope user tapbelt https://tapbelt.com/mcp
```
> Always pass `--transport http` so Gemini CLI writes `"httpUrl"` (Streamable HTTP) instead of legacy SSE.

**Option 2: Install this repository as a Gemini CLI Extension (includes `GEMINI.md` + `/tapbelt:*` commands):**
```bash
gemini extensions install https://github.com/TapBelt/tapbelt-mcp
```
Then inside `gemini`, run `/mcp auth tapbelt` and try `/tapbelt:status`.

### Cursor
Add to `.cursor/mcp.json`:
```json
{
  "mcpServers": {
    "tapbelt": {
      "url": "https://tapbelt.com/mcp"
    }
  }
}
```

### VS Code / GitHub Copilot
```bash
code --add-mcp '{"name":"tapbelt","type":"http","url":"https://tapbelt.com/mcp"}'
```
Or add to `.vscode/mcp.json` (see `examples/vscode-mcp.json`).

### Windsurf
Add to `~/.codeium/windsurf/mcp_config.json` (uses `serverUrl`):
```json
{
  "mcpServers": {
    "tapbelt": {
      "serverUrl": "https://tapbelt.com/mcp"
    }
  }
}
```

### Antigravity CLI / App
- **CLI:** `agy mcp add --type http tapbelt https://tapbelt.com/mcp`
- **App:** Plugins -> Installed -> MCP Servers -> + Custom -> `https://tapbelt.com/mcp` (OAuth client: Automatic) -> **Authenticate**.

### OpenCode
Add to `~/.config/opencode/opencode.jsonc` under `"mcp"`:
```json
"tapbelt": { "type": "remote", "url": "https://tapbelt.com/mcp", "enabled": true, "oauth": {} }
```
Then run `opencode mcp auth tapbelt`.

---

## Headless / Terminal Agents (RFC 8628 Device Flow)

For terminal agents without interactive OAuth UI, TapBelt supports RFC 8628 Device Authorization (`POST https://tapbelt.com/api/oauth/device/start` and `POST https://tapbelt.com/api/oauth/device/poll`). See [authentication.md](./authentication.md) for full details.

---

## Verify Your Connection

Ask your connected AI assistant:
> Check my TapBelt workspace status and list connected Instagram, Facebook Pages, and Threads accounts.

Your assistant will call `whoami` and `list_accounts`. If no social channel is linked yet, ask it to run `connect_instagram`, `connect_facebook`, or `connect_threads` to generate an official Meta OAuth authorization URL.
