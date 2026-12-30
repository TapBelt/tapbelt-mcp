# TapBelt for Gemini CLI & Gemini Enterprise

Connect **TapBelt** (`https://tapbelt.com/mcp`) to **Gemini CLI** (as an extension or direct remote MCP server) and **Gemini Enterprise** (Google Cloud Console custom remote MCP server).

- **Remote MCP Server URL:** `https://tapbelt.com/mcp`
- **Transport:** Stateless Streamable HTTP (`POST /mcp`, JSON-RPC 2.0)
- **OAuth 2.1 Discovery:** `https://tapbelt.com/.well-known/oauth-protected-resource` + `https://tapbelt.com/.well-known/oauth-authorization-server`

---

## Option 1: Install the Gemini CLI Extension (Recommended)

Installing this repository as a Gemini CLI extension automatically registers `mcpServers.tapbelt`, loads `GEMINI.md` workflow guardrails, and adds 4 slash commands (`/tapbelt:status`, `/tapbelt:publish`, `/tapbelt:inbox`, `/tapbelt:report`):

```bash
gemini extensions install https://github.com/TapBelt/tapbelt-mcp
```

Then launch `gemini`, run `/mcp auth tapbelt` to sign in via browser OAuth 2.1, and test `/tapbelt:status`.

---

## Option 2: Direct Remote MCP Command (Zero Install)

```bash
gemini mcp add --transport http --scope user tapbelt https://tapbelt.com/mcp
```

> **Important:** Always use `--transport http` (which writes `"httpUrl"` in `~/.gemini/settings.json`). Using `"url"` causes Gemini CLI to attempt legacy SSE and show `Disconnected`.

Then run `/mcp auth tapbelt` inside `gemini`.

### Manual `~/.gemini/settings.json` Snippet
```json
{
  "mcpServers": {
    "tapbelt": {
      "httpUrl": "https://tapbelt.com/mcp",
      "authProviderType": "dynamic_discovery",
      "oauth": {
        "enabled": true,
        "scopes": ["mcp:read", "mcp:write"]
      }
    }
  }
}
```

---

## Option 3: Connect Gemini Enterprise (Google Cloud Console)

When registering TapBelt as a custom remote MCP server in **Gemini Enterprise**:

1. **MCP Server URL:** `https://tapbelt.com/mcp`
2. **Transport:** Streamable HTTP (`POST`)
3. **Authentication:** OAuth 2.0 Authorization Code (PKCE `S256`)
   - **Client ID:** `tapbelt-gemini-enterprise` *(public PKCE client pinned to Google's official callback URI)*
   - **Client Secret:** *(leave blank if optional, or enter `public-pkce` if the form requires a non-empty string)*
   - **Authorization URL:** `https://tapbelt.com/api/oauth/authorize`
   - **Token URL:** `https://tapbelt.com/api/oauth/token`
   - **Scopes:** `mcp:read mcp:write` (or `mcp:read` for read-only)
   - **Redirect URI (configured by Google):** `https://vertexaisearch.cloud.google.com/oauth-redirect`
