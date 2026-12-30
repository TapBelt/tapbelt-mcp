# Authentication & Safety Architecture

TapBelt supports three clean authentication methods depending on your client type, plus two layers of server-side safety guardrails.

- **Live Canonical Reference:** `https://tapbelt.com/docs/authentication.md`

---

## 1. MCP OAuth 2.1 (GUI Clients, Automatic)

Every unauthenticated request to `https://tapbelt.com/mcp` returns `401 Unauthorized` with:

```http
WWW-Authenticate: Bearer resource_metadata="https://tapbelt.com/.well-known/oauth-protected-resource", scope="mcp:read mcp:write"
```

### Discovery & OAuth Endpoints
- **Protected Resource Metadata (RFC 9728):** `https://tapbelt.com/.well-known/oauth-protected-resource`
- **Authorization Server Metadata (RFC 8414):** `https://tapbelt.com/.well-known/oauth-authorization-server`
- **OpenID Configuration:** `https://tapbelt.com/.well-known/openid-configuration`
- **Authorization Endpoint:** `https://tapbelt.com/api/oauth/authorize` (PKCE `S256`, RFC 8707 `resource`, RFC 9207 `iss`)
- **Token Endpoint:** `POST https://tapbelt.com/api/oauth/token` (`authorization_code`, `refresh_token`, `urn:ietf:params:oauth:grant-type:device_code`)
- **Dynamic Client Registration (RFC 7591):** `POST https://tapbelt.com/api/oauth/register`
- **Client ID Metadata Documents (CIMD):** Enabled (`client_id_metadata_document_supported: true`)
- **Token Revocation:** `POST https://tapbelt.com/api/oauth/revoke`

### OAuth Scopes
- **`mcp:read` (Read-Only):** All mutating, publishing, messaging, and automation tools are hidden from `tools/list` and rejected server-side with JSON-RPC error `-32003`.
- **`mcp:read mcp:write` (Full Access):** Enables scheduling, publishing, inbox replies, Comment-to-DM automations, CRM updates, and workspace management.

Access tokens use prefix `tbo_...` (7-day expiry with rotating `tbr_...` refresh tokens) and can be revoked anytime in TapBelt (**Settings -> Developers** at `https://tapbelt.com/app/`).

---

## 2. OAuth 2.0 Device Authorization (RFC 8628, CLI & Headless Agents)

For terminal agents that cannot render interactive browser OAuth dialogs inside the host:

1. `POST https://tapbelt.com/api/oauth/device/start` with `{"client_name":"AI Agent CLI","scope":"mcp:read mcp:write"}`
2. Open `verification_uri_complete` (`https://tapbelt.com/auth/device?code=TB-XXXX-XXXX`) in the user's browser.
3. Poll `POST https://tapbelt.com/api/oauth/device/poll` with `{"device_code":"tbd_..."}` every 2 seconds (returns HTTP `200` JSON with `status: "pending" | "approved" | "denied" | "expired"`).
4. Store the returned revocable `tbo_...` token as `Authorization: Bearer <access_token>` (90-day revocable grant). **Never print raw tokens to stdout or chat logs.**

---

## 3. Scoped API Keys (`sk_...`) for REST Automation

For scripts, CI/CD, or server-to-server calls against `https://tapbelt.com/api/v1/*` (OpenAPI 3.1 schema at `https://tapbelt.com/openapi.json`), generate a workspace-wide or single-profile key in TapBelt (**Settings -> Developers**):

```http
Authorization: Bearer sk_...
```

Keys are stored as SHA-256 hashes only and support zero-downtime key rolling and instant revocation.

---

## 4. Social Channel OAuth (Zero Passwords)

- **Instagram Business & Creator:** Direct Meta Unified Login (**no Facebook Page required**) via `connect_instagram` or `https://tapbelt.com/login/`.
- **Facebook Pages:** Official Meta OAuth via `connect_facebook`.
- **Threads:** Official Threads OAuth via `connect_threads`.
- **Agency Client Onboarding Links:** Create 30-day connect invites (`manage_profiles` / `POST /api/v1/connect-invites`) so clients authorize their own social accounts without sharing passwords or logging into your TapBelt workspace.

Channel OAuth tokens are encrypted at rest with AES-256-GCM and never exposed to MCP clients or agents.

---

## 5. Server-Side Write Approval Gate (`requireWriteApproval`)

Workspaces can enable `requireWriteApproval: true` in TapBelt settings (or via `manage_workspace_settings`). When enabled, every mutating MCP tool call returns a structured preview and blocks execution until the caller explicitly re-invokes the tool with `confirmed: true` after human approval. Read-only sub-actions remain frictionless.
