# Security Policy

TapBelt is built specifically so creators, brands, and agencies can connect AI agents to social media accounts **without** sharing social passwords, leaking raw Meta access tokens, or letting runaway agents publish unapproved content.

## Built-In Safety & Authentication Controls

- **Official Platform OAuth APIs Only:** Instagram Business & Creator (Direct Meta Unified Login, no Facebook Page required), Facebook Pages, and Threads connect exclusively over official Meta Graph API (`v27.0`) OAuth flows. TapBelt never asks for social account passwords and never scrapes unauthorized profiles.
- **OAuth 2.1 + PKCE (`S256`) + DCR / CIMD + RFC 8628 Device Flow:** MCP clients authenticate via revocable OAuth tokens (`tbo_...`) with RFC 6749-compliant token responses rather than static passwords or raw Meta tokens.
- **Least-Privilege Scopes (`mcp:read` vs `mcp:read mcp:write`):** Choose read-only mode (`mcp:read`) during OAuth consent to completely hide all mutating, publishing, messaging, and automation tools in `tools/list` and reject any write call server-side (`-32003`).
- **Optional Server-Side Write Confirmation Gate (`requireWriteApproval`):** By default, write tools execute when `mcp:write` is granted. Enable `requireWriteApproval: true` in your TapBelt workspace settings (`/app/`) so every mutating MCP tool returns a structured confirmation preview and refuses execution until re-invoked with `confirmed: true`.
- **Platform Compliance Guardrails:** Enforces Meta's 24-hour DM reply window (`windowExpiresAt`), 7-day Comment-to-DM private-reply rules, and per-workspace tenant isolation.
- **Instant Revocation:** Revoke any connected MCP app, OAuth grant, or API key anytime at `https://tapbelt.com/app/` (**Settings -> Developers**).
- **Encrypted Tokens at Rest:** Social channel OAuth tokens are encrypted at rest with AES-256-GCM and are never returned by any MCP tool or REST API response.

## Third-Party AI Model Processing (xAI / Grok)

Two optional TapBelt MCP tools send your prompts, captions, brand voice, or inbound message context to **xAI** (`https://x.ai`, **Grok** models) to generate or rewrite text:
- **`ai_assist`:** Generates or rewrites captions, brainstorms content ideas, or drafts comment/DM replies via xAI (Grok).
- **`manage_ai_automation`:** Configures TapBelt's Always-On AI auto-reply rules and runs playground simulations powered by xAI (Grok).

All other 79 TapBelt MCP tools operate strictly against your TapBelt workspace and official Meta Graph APIs without calling xAI.

## Reporting a Vulnerability

If you discover a security vulnerability in TapBelt's hosted MCP server (`https://tapbelt.com/mcp`), OAuth flow, or any manifest in this repository:

1. **Do not** open a public GitHub issue for undisclosed security vulnerabilities.
2. Report privately via **[https://tapbelt.com/contact/](https://tapbelt.com/contact/)** or email **`contact@tapbelt.com`** with reproduction steps and impact details.
3. We acknowledge security reports promptly and coordinate disclosure after remediation.
