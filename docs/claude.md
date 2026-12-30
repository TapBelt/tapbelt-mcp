# TapBelt for Claude (Web, Desktop, Mobile & Claude Code)

Connect **Claude** directly to your authorized **Instagram Business & Creator** (Direct Meta Unified Login, no Facebook Page required), **Facebook Pages**, and **Threads** accounts via TapBelt's hosted 81-tool MCP server (`https://tapbelt.com/mcp`) using official Meta APIs and OAuth 2.1.

---

## Connect in 30 Seconds

### Option 1: Official Claude Connectors Directory (1-Click, Live Now)
Install TapBelt directly from the official Anthropic directory:
- **[https://claude.ai/directory/connectors/tapbelt](https://claude.ai/directory/connectors/tapbelt)**

### Option 2: Manual Custom Connector (`claude.ai`)
1. Open **Settings -> Connectors -> Add custom connector**.
2. **Name:** `TapBelt`
3. **Remote MCP server URL:** `https://tapbelt.com/mcp`
4. Leave **OAuth Client ID** and **OAuth Client Secret** blank (TapBelt uses automatic OAuth 2.1 DCR + PKCE).
5. Click **Add -> Connect**, choose **`mcp:read`** (read-only) or **`mcp:read mcp:write`** (full access), and approve.

### Option 3: Claude Code (Terminal)
```bash
claude mcp add --transport http tapbelt https://tapbelt.com/mcp
```
Run `/mcp` inside Claude Code (or `claude mcp login tapbelt`) to authenticate in your browser.

---

## Third-Party AI Models (xAI / Grok)

Certain TapBelt server tools send your prompts, captions, brand voice, or customer message context to **xAI** (`https://x.ai`, **Grok** models) so xAI can generate or rewrite text:
- **`ai_assist`:** Sends your prompt, draft caption, topic, or inbound comment/DM context to **xAI (Grok)** to generate or rewrite captions, brainstorm content ideas, or draft replies.
- **`manage_ai_automation`:** Configures TapBelt's Always-On AI auto-reply rules and runs simulated playground messages powered by **xAI (Grok)** on your workspace's connected accounts.

All other 79 TapBelt tools interact directly with your TapBelt workspace and Meta's official Graph APIs without calling xAI.

---

## Transparent Capability & Action Disclosure

When you grant write access (`mcp:read mcp:write`), TapBelt's 81 MCP tools can immediately perform the following actions in your name (unless you enable `requireWriteApproval` in your TapBelt workspace settings; see [tools.md](./tools.md) for all 81 tools):

1. **Publish, Update & Delete Posts and Media (`create_post`, `publish_post`, `update_post`, `convert_idea_to_post`, `manage_post_workflow`, `manage_channel_schedule`, `delete_post`, `upload_media`, `render_video`, `create_upload_url`, `manage_media`):** Create drafts, queue, schedule, publish, retry, bulk-CSV import, or delete posts (including permanently unpublishing Facebook Page posts with `unpublish: true`), upload images/videos directly or via signed URLs, render 30fps MP4 videos into your Media Vault, or permanently delete unused Media Vault assets.
2. **Send Messages, Broadcasts, Sequences & Comment Moderation (`send_dm`, `create_broadcast`, `send_broadcast`, `manage_broadcasts`, `create_comment_automation`, `update_comment_automation`, `delete_comment_automation`, `install_playbook`, `manage_playbooks`, `create_sequence`, `enroll_sequence`, `manage_sequences`, `manage_keywords`, `manage_ai_automation`, `reply_comment`, `hide_comment`, `moderate_comment`):** Send or schedule Instagram DMs (within Meta's 24-hour messaging window), send irreversible DM broadcasts, activate Comment-to-DM rules, DM drip sequences, keyword triggers, playbooks, and xAI (Grok) Always-On replies, and reply to, hide, resolve, or delete comments.
3. **Manage CRM Contacts, Content Studio & Workspace Data (`create_idea`, `manage_ideas`, `manage_templates`, `manage_rss_feeds`, `upsert_contact`, `tag_contact`, `add_contact_note`, `manage_contacts`, `manage_custom_fields`, `manage_conversation`, `manage_inbox_labels`, `manage_tags`, `manage_channel_groups`, `manage_snippets`, `manage_saved_replies`, `manage_profiles`, `manage_workspace_settings`):** Create, update, export (CSV), pause automation on, or delete contacts, custom fields, ideas, templates, RSS feeds, inbox notes/labels, tags, snippets, saved replies, brand profiles, and workspace settings (including toggling `requireWriteApproval`).
4. **Change Account Connections, Team Access, API Keys, OAuth Grants & Webhooks (`connect_instagram`, `connect_facebook`, `connect_threads`, `manage_accounts`, `manage_team`, `manage_developer_access`, `manage_webhooks`):** Mint official Meta OAuth connect links, toggle webhooks, disconnect already-connected social accounts, invite/update/remove workspace team members, rotate or revoke TapBelt API keys, revoke MCP OAuth grants, inspect audit logs, and manage outbound HMAC-signed webhooks.
5. **Billing & Subscription Links (`manage_billing`):** Inspect pricing plans and your current workspace subscription, or generate Stripe Checkout and Customer Billing Portal URLs to complete changes in your browser on Stripe. Tools never charge cards directly without browser checkout on Stripe.
6. **Read-Only Inspection, Sync & Analytics:** Inspect workspace status, profiles, connected accounts, media, posts, DM conversations/messages, comments/mentions, automation run logs, contacts, and analytics.

---

## Built-In Safety Controls

- **Read-Only Scope (`mcp:read`):** Select read-only mode on the TapBelt OAuth consent screen to completely hide all write tools from `tools/list` and block any mutating call server-side (`-32003`).
- **Optional Server-Side Write Approval Gate (`requireWriteApproval`):** By default, write tools execute when `mcp:write` is granted. Enable `requireWriteApproval: true` in TapBelt workspace settings (`/app/`) so mutating calls return a preview and require explicit `confirmed: true` approval before executing.
- **No Social Passwords:** TapBelt authenticates social accounts via official Meta OAuth in your browser and never asks for your Instagram, Facebook, or Threads passwords.
- **Revoke Anytime:** Disconnect Claude immediately from **TapBelt -> Settings -> Developers / OAuth Grants** (`https://tapbelt.com/app/`).
