---
name: tapbelt
version: 2.5.0
description: Connect an AI agent to TapBelt's hosted 81-tool MCP server (https://tapbelt.com/mcp) with automatic browser OAuth 2.1 or CLI Device Flow to publish, schedule, and delete posts across Instagram Business/Creator, Facebook Pages, and Threads, upload or render 30fps MP4 videos, send DMs, broadcasts, sequences, and comment replies, hide or delete comments, automate Comment-to-DM + Follow Gate, manage CRM contacts, team access, API keys, webhooks, and Stripe billing links, pull official analytics, and generate captions or replies via xAI (Grok).
homepage: https://tapbelt.com/
mcp_endpoint: https://tapbelt.com/mcp
mcp_manifest: https://tapbelt.com/.well-known/mcp.json
docs_index: https://tapbelt.com/llms.txt
search_endpoint: https://tapbelt.com/.well-known/search?q={query}
---

# TapBelt Agent Skill

Use this skill whenever the user wants to connect or operate **TapBelt** (`https://tapbelt.com/mcp`) to schedule, publish, or delete organic social posts, upload or render media, manage their DM inbox and comments, run Comment-to-DM + Follow Gate or xAI (Grok) Always-On automations, organize Create Studio ideas and CRM contacts, manage workspace/team/webhook/developer/billing links, or read official analytics.

- **Live Networks (Official Meta Graph API `v27.0`):** Instagram Business & Creator (Direct Meta Unified Login, no Facebook Page required), Facebook Pages, and Threads.
- **Roadmap Networks:** TikTok, YouTube, LinkedIn, X, Bluesky.
- **Scope:** Organic social scheduling, automated posting, AI/MCP workflows, auto-reply / Comment-to-DM, CRM, and analytics (not paid ad buying).
- **Third-Party AI Disclosure:** `ai_assist` and `manage_ai_automation` send prompts, captions, brand voice, or inbound message context to **xAI** (`https://x.ai`, Grok models) to generate or rewrite text.

## 1. Authentication & Zero-Manual-Key Setup

Never ask the user for social media passwords or raw Meta tokens.

- **Claude Web / Desktop / Mobile:** Install in 1 click from `https://claude.ai/directory/connectors/tapbelt` or add `https://tapbelt.com/mcp` as a custom connector.
- **GUI MCP Clients (ChatGPT, Muse, Cursor, VS Code, Windsurf, Antigravity App):** Register `https://tapbelt.com/mcp` with no custom headers. Unauthenticated calls return `401 Unauthorized` with `WWW-Authenticate` pointing to `https://tapbelt.com/.well-known/oauth-protected-resource`, triggering automatic OAuth 2.1 (PKCE `S256` + DCR / CIMD).
- **CLI Clients with Native OAuth:**
  - Claude Code: `claude mcp add --transport http tapbelt https://tapbelt.com/mcp` then `/mcp` (or `claude mcp login tapbelt`)
  - Gemini CLI: `gemini mcp add --transport http --scope user tapbelt https://tapbelt.com/mcp` then `/mcp auth tapbelt`
  - Codex: `codex mcp add tapbelt --url https://tapbelt.com/mcp` then `codex mcp login tapbelt`
  - Antigravity CLI: `agy mcp add --type http tapbelt https://tapbelt.com/mcp`
- **Headless / Terminal Agents (RFC 8628 Device Flow):** If an MCP call returns `401 Unauthorized` in a shell agent without interactive OAuth UI:
  1. `POST https://tapbelt.com/api/oauth/device/start` with `{"client_name":"AI Agent CLI","scope":"mcp:read mcp:write"}`
  2. Open `verification_uri_complete` in the user's browser and print the link.
  3. Poll `POST https://tapbelt.com/api/oauth/device/poll` with `{"device_code":"..."}` every 2 seconds until `status == "approved"`.
  4. Save the returned revocable `tbo_...` token into the agent's MCP config as `Authorization: Bearer <access_token>`. **Never print or echo the raw access token to stdout or chat output.**

## 2. First-Step Verification & Account Onboarding

1. Call `whoami` first to inspect the workspace, plan, write permissions (`canWrite`), and connected account counts (`connectedInstagramAccounts`, `connectedFacebookPages`, `connectedThreadsAccounts`).
2. If the target channel is not connected yet, call `connect_instagram`, `connect_facebook`, or `connect_threads` and share the returned official Meta OAuth URL so the user authorizes in their browser.
3. If `canWrite` is `false` (`mcp:read` read-only scope), explain that write tools are intentionally hidden and disabled, and tell the user they can reconnect with `mcp:read mcp:write` to enable publishing, replies, and automations.

## 3. Core Workflows & Rules

### Media Upload, Server-Side Video Rendering & Publishing
- Call `list_accounts` (optionally filtered by `platform`) and `list_media` first so you use real `acc_*` and `med_*` IDs (or public HTTPS image/video URLs in `mediaItems`).
- **Uploading media directly (`upload_media`):** Upload images or videos into the Media Vault via `file` (supports MCP `io.modelcontextprotocol/files` out-of-band uploads up to 100 MB and ChatGPT `openai/fileParams`), public HTTPS `url`, or `dataBase64` + `mimeType` (images and small videos up to ~150 KB).
- **Rendering a new video (`render_video`):** Call `render_video` with `scenes` to render a social-ready 30fps H.264/AAC MP4 directly on TapBelt's server into Media Vault (supports animated `<svg>` `layers` with `x`/`y`/`rotate`/`opacity` math expressions, custom `<svg>` backgrounds, styled text slides, or existing `imageMediaId` photos) and immediately receive `mediaId` + `publicUrl` with zero external uploads.
- **Browser upload link (`create_upload_url`):** For pre-existing local files from the user's device, mint a 30-minute single-use upload link.
- Platform constraints:
  - **Instagram:** At least 1 image/video required; caption max 2,200 chars; supports `post`, `reel` (including Trial Reels), `story`, and carousels (2 to 10 items), plus optional `firstComment` and `collaborators`.
  - **Facebook Pages:** Text, link, photo, multi-photo (up to 10 images), feed video, `reel`, and `story`; max 63,206 chars.
  - **Threads:** Text, link, photo, video, and mixed carousels (up to 20 items); max 500 chars; no Stories.
  - **Cross-posting:** Pass multiple `accountIds` in one `create_post` call.
- **Async publishing:** Immediate publishes return `status: "publishing"`. Call `get_post(postId)` afterward to confirm final published status and share live `platformPostUrl` permalinks.

### DM Inbox, Comments & Contacts CRM
- **24-hour DM window:** Always check `windowExpiresAt` returned by `list_conversations` before proposing or sending a DM reply (`send_dm`) or broadcast (`send_broadcast`).
- **7-day private reply rule:** Comment-to-DM private replies are strictly scoped to Meta's official comment private-reply rules (1 private reply per comment ID within 7 days).

### Comment-to-DM Automations, Playbooks, Sequences & Broadcasts
- Confirm trigger keywords, post scope (`any`, `specific`, `next`), DM copy, CTA button link, rotating public replies, and Follow Gate copy before calling `create_comment_automation` or `install_playbook`.

### Analytics & Reporting
- Use `analytics_summary`, `analytics_overview` (KPIs, 7x24 `best_times`, followers, timeseries, account comparisons), `analytics_posts`, and `get_analytics_export`.
- Only call `analytics_sync` when the user explicitly requests a live refresh from Meta Graph API.

## 4. Available MCP Surface (81 Tools, 5 Resources, 3 Prompts)

- **Workspace, Discovery & Accounts (11):** `whoami`, `search`, `fetch`, `get_home_summary`, `list_profiles`, `manage_profiles`, `list_accounts`, `manage_accounts`, `connect_instagram`, `connect_facebook`, `connect_threads`
- **Create Studio & AI Assist (8):** `list_ideas`, `create_idea`, `manage_ideas`, `convert_idea_to_post`, `list_templates`, `manage_templates`, `manage_rss_feeds`, `ai_assist`
- **Media Vault, Video Rendering & Publishing (13):** `list_media`, `upload_media`, `render_video`, `create_upload_url`, `manage_media`, `list_posts`, `get_post`, `create_post`, `update_post`, `publish_post`, `delete_post`, `manage_post_workflow`, `manage_channel_schedule`
- **Unified DM Inbox & Comments (10):** `sync_inbox`, `list_conversations`, `get_conversation_messages`, `send_dm`, `manage_conversation`, `manage_inbox_labels`, `list_engagement`, `reply_comment`, `hide_comment`, `moderate_comment`
- **Contacts CRM & Custom Fields (7):** `list_contacts`, `get_contact`, `upsert_contact`, `tag_contact`, `add_contact_note`, `manage_contacts`, `manage_custom_fields`
- **Automations, Playbooks, Sequences, Broadcasts, Keywords & TapBelt AI (18):** `list_comment_automations`, `create_comment_automation`, `update_comment_automation`, `delete_comment_automation`, `list_automation_runs`, `list_playbooks`, `install_playbook`, `manage_playbooks`, `list_sequences`, `create_sequence`, `enroll_sequence`, `manage_sequences`, `list_broadcasts`, `create_broadcast`, `send_broadcast`, `manage_broadcasts`, `manage_keywords`, `manage_ai_automation`
- **Insights & Exports (5):** `analytics_summary`, `analytics_overview`, `analytics_posts`, `analytics_sync`, `get_analytics_export`
- **Workspace Features, Team, Settings, Billing & Developers (9):** `manage_tags`, `manage_channel_groups`, `manage_snippets`, `manage_saved_replies`, `manage_team`, `manage_workspace_settings`, `manage_billing`, `manage_webhooks`, `manage_developer_access`
- **Live MCP Resources (5):** `tapbelt://workspace/summary`, `tapbelt://publish/queue`, `tapbelt://community/pending`, `tapbelt://automations/active`, `tapbelt://analytics/30d.md`
- **Built-in Prompts (3):** `publish`, `inbox`, `report`

## 5. Mandatory Safety & Confirmation Guardrails

- Act strictly on authorized accounts inside the user's TapBelt workspace (`list_accounts`).
- Never scrape public profiles, automate unauthorized or personal (non-Professional) accounts, or bypass Meta rate limits or messaging windows.
- Always show a clear preview and ask for explicit user confirmation before any externally visible, irreversible, or sensitive write action (`create_post`, `publish_post`, `delete_post`, `send_dm`, `send_broadcast`, `reply_comment`, `hide_comment`, `create_comment_automation`, `delete_comment_automation`, `install_playbook`, `manage_accounts` disconnect, `manage_team`, `manage_webhooks`, `manage_developer_access`).
- When a workspace has `requireWriteApproval: true`, pass `confirmed: true` **only** after the user explicitly approves the preview.
