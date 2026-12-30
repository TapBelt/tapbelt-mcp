# TapBelt for Muse (`muse.ai`)

Connect **Muse** (`https://muse.ai/`) to your authorized **Instagram Business & Creator** (Direct Meta Unified Login, no Facebook Page required), **Facebook Pages**, and **Threads** accounts through TapBelt's hosted 81-tool Streamable HTTP MCP server (`https://tapbelt.com/mcp`) using OAuth 2.1.

- **Remote MCP Server URL:** `https://tapbelt.com/mcp`
- **Transport:** Stateless Streamable HTTP (`POST /mcp`, JSON-RPC 2.0)
- **Authentication:** OAuth 2.1 Authorization Code + PKCE (`S256`) + Dynamic Client Registration (RFC 7591) + RFC 6749-compliant token responses
- **OAuth Discovery:** `https://tapbelt.com/.well-known/oauth-protected-resource` + `https://tapbelt.com/.well-known/oauth-authorization-server`
- **Square Connector Icon:** [`assets/icon-square.svg`](../assets/icon-square.svg)

---

## Connecting TapBelt in Muse

1. In Muse, connect **TapBelt** from the Muse Connector catalog (once listed) or add `https://tapbelt.com/mcp` as a hosted Streamable HTTP MCP server with OAuth 2.1 enabled.
2. Complete browser OAuth sign-in on TapBelt and choose your scope:
   - **`mcp:read`** for read-only workspace inspection and analytics.
   - **`mcp:read mcp:write`** for scheduling & publishing posts, rendering 30fps MP4 videos, managing DMs & comments, and running Comment-to-DM + Follow Gate automations.
3. Verify the connection by asking Muse:
   > Check my TapBelt workspace status and list connected Instagram, Facebook Pages, and Threads accounts.

---

## Safety & Transparency

- **Official Meta APIs Only:** Connect accounts via official Meta OAuth (`connect_instagram`, `connect_facebook`, `connect_threads`). TapBelt never requests social passwords.
- **Write Approval Gate:** Enable `requireWriteApproval: true` in TapBelt settings (`/app/`) to require explicit `confirmed: true` approval on mutating calls.
- **Third-Party AI Processing:** `ai_assist` and `manage_ai_automation` use **xAI (Grok)** (`https://x.ai`) to generate or rewrite captions, ideas, and replies; all other 79 tools communicate strictly with your TapBelt workspace and official Meta Graph APIs.
- **Revoke Anytime:** Disconnect Muse anytime from **TapBelt -> Settings -> Developers / OAuth Grants** (`https://tapbelt.com/app/`).
