<p align="center">
  <a href="https://tapbelt.com/">
    <img src="./assets/icon.svg" alt="TapBelt MCP Server Logo" width="72" height="72" />
  </a>
</p>

<h1 align="center">TapBelt MCP Server: Instagram, Facebook Pages &amp; Threads for AI Agents</h1>

<p align="center">
  <a href="https://tapbelt.com/"><img src="https://img.shields.io/badge/Website-tapbelt.com-0F2927?style=flat-square" alt="TapBelt Website" /></a>
  <a href="https://claude.ai/directory/connectors/tapbelt"><img src="https://img.shields.io/badge/Claude%20Directory-Live-D97757?style=flat-square" alt="Claude Connectors Directory" /></a>
  <a href="./docs/tools.md"><img src="https://img.shields.io/badge/MCP%20Tools-81%20Tools%20%2B%205%20Resources-16A34A?style=flat-square" alt="81 MCP Tools" /></a>
  <a href="./docs/authentication.md"><img src="https://img.shields.io/badge/Auth-OAuth%202.1%20%2B%20PKCE%20%2B%20Device%20Flow-2563EB?style=flat-square" alt="OAuth 2.1" /></a>
  <a href="./SECURITY.md"><img src="https://img.shields.io/badge/Guardrails-requireWriteApproval%20%2B%20Read--Only%20Scope-EA580C?style=flat-square" alt="Write Guardrails" /></a>
  <a href="./LICENSE"><img src="https://img.shields.io/badge/License-MIT-6B7280?style=flat-square" alt="MIT License" /></a>
</p>

**TapBelt MCP (`https://tapbelt.com/mcp`) is a hosted, 81-tool Model Context Protocol (MCP) server for organic social media scheduling, automated posting, direct media upload &amp; server-side 30fps MP4 video rendering, Comment-to-DM + Follow Gate auto replies, unified DM inbox &amp; comment moderation, Contacts CRM, and official analytics.** It connects Claude (live in the [Claude Connectors Directory](https://claude.ai/directory/connectors/tapbelt)), ChatGPT, Gemini CLI, Muse, Cursor, VS Code, Codex, Windsurf, and Antigravity directly to **Instagram Business &amp; Creator (Direct Meta Unified Login, no Facebook Page required)**, **Facebook Pages**, and **Threads** over official Meta Graph API `v27.0` with OAuth 2.1 and optional server-enforced write-approval guardrails.

> **Hosted Remote MCP URL:** `https://tapbelt.com/mcp` (Stateless Streamable HTTP, JSON-RPC 2.0)  
> **Official Claude Connector (1-Click):** [claude.ai/directory/connectors/tapbelt](https://claude.ai/directory/connectors/tapbelt)  
> **Machine-Readable Discovery:** [`/.well-known/mcp.json`](https://tapbelt.com/.well-known/mcp.json) | [`/llms.txt`](https://tapbelt.com/llms.txt) | [`/openapi.json`](https://tapbelt.com/openapi.json) | [`SKILL.md`](./skills/tapbelt/SKILL.md) | [`server.json`](./server.json)

---

## Why TapBelt MCP?

Most open-source Instagram MCP wrappers require managing your own Meta Developer App, Business Verification, Advanced Access App Review, webhook signature checks, token refresh jobs, and static access tokens. TapBelt handles the full Meta compliance layer behind one hosted Streamable HTTP endpoint:

| Capability | TapBelt Hosted MCP (`https://tapbelt.com/mcp`) | DIY Open-Source MCP Wrappers |
| :--- | :--- | :--- |
| **Setup Time** | Under 60 seconds (zero local binaries or proxies) | Hours/days of Meta App Review &amp; token setup |
| **Instagram Without a Facebook Page** | Yes (Direct Meta Unified Login, Graph API `v27.0`) | Usually requires legacy Facebook Page linking |
| **Authentication** | OAuth 2.1 + PKCE (`S256`) + DCR + CIMD + RFC 8628 Device Flow | Static env tokens or manual Graph Explorer tokens |
| **Media &amp; Video Creation** | Direct `upload_media` (MCP `io.modelcontextprotocol/files` up to 100 MB) + server-side `render_video` (30fps animated SVG layers -> H.264/AAC MP4) | Manual file hosting / external video pipelines |
| **Safety Guardrails** | `mcp:read` read-only scope + optional server-side `requireWriteApproval` confirmation gate | Full write access once token is pasted |
| **Supported Workflows** | **81 tools** + **5 live resources**: Scheduling, Trial Reels, Video Rendering, Comment-to-DM + Follow Gate, 24h DM Inbox, CRM, Sequences, Broadcasts, Analytics | Typically 3 to 10 basic read/post endpoints |
| **Meta Policy Enforcement** | Automated 24-hour DM window &amp; 7-day private-reply tracking | Manual; easy to trigger policy errors |

---

## Quick Connect (Under 60 Seconds)

Point any MCP client at **`https://tapbelt.com/mcp`**. No manual API keys or custom headers are needed for OAuth-capable clients: unauthenticated requests return `401 Unauthorized` with RFC 9728 / RFC 8414 discovery metadata so OAuth 2.1 starts automatically.

### Claude (Web, Desktop &amp; Mobile)
Install in 1 click from the official **[Claude Connectors Directory](https://claude.ai/directory/connectors/tapbelt)**, or add `https://tapbelt.com/mcp` manually under **Settings -> Connectors -> Add custom connector**. Full disclosure and setup guide: [docs/claude.md](./docs/claude.md).

### Claude Code
```bash
claude mcp add --transport http tapbelt https://tapbelt.com/mcp
```
Then run `/mcp` inside Claude Code (or `claude mcp login tapbelt`) to approve OAuth 2.1 in your browser.

### Gemini CLI (Extension or Direct MCP)
Install this repository as a **Gemini CLI Extension** (adds `GEMINI.md` guardrails + `/tapbelt:status`, `/tapbelt:publish`, `/tapbelt:inbox`, and `/tapbelt:report`):
```bash
gemini extensions install https://github.com/TapBelt/tapbelt-mcp
```
Or add the remote MCP server directly:
```bash
gemini mcp add --transport http --scope user tapbelt https://tapbelt.com/mcp
```
Then run `/mcp auth tapbelt` inside `gemini`. See [docs/gemini.md](./docs/gemini.md) for **Gemini Enterprise** setup.

### Codex CLI
```bash
codex mcp add tapbelt --url https://tapbelt.com/mcp
codex mcp login tapbelt
```

### VS Code / GitHub Copilot
```bash
code --add-mcp '{"name":"tapbelt","type":"http","url":"https://tapbelt.com/mcp"}'
```

### Antigravity CLI
```bash
agy mcp add --type http tapbelt https://tapbelt.com/mcp
```

### GUI Clients, Agents &amp; IDEs (ChatGPT, Muse, Cursor, Windsurf, OpenCode)

| Client | How to Connect | Config / Guide |
| :--- | :--- | :--- |
| **Claude (Web / Desktop / Mobile)** | 1-click via [Claude Connectors Directory](https://claude.ai/directory/connectors/tapbelt) or custom connector `https://tapbelt.com/mcp` | [docs/claude.md](./docs/claude.md) |
| **ChatGPT** | Settings -> Apps &amp; Connectors -> Add MCP server -> `https://tapbelt.com/mcp` (OAuth, automatic DCR) | [mcp.json](./mcp.json) |
| **Muse (`muse.ai`)** | Connect hosted Streamable HTTP MCP server `https://tapbelt.com/mcp` with OAuth 2.1 | [docs/muse.md](./docs/muse.md) |
| **Cursor** | Add `"tapbelt": { "url": "https://tapbelt.com/mcp" }` to `.cursor/mcp.json` | [examples/cursor-mcp.json](./examples/cursor-mcp.json) |
| **VS Code** | Add to `.vscode/mcp.json` or run `code --add-mcp` | [examples/vscode-mcp.json](./examples/vscode-mcp.json) |
| **Windsurf** | Add `"tapbelt": { "serverUrl": "https://tapbelt.com/mcp" }` to `~/.codeium/windsurf/mcp_config.json` | [examples/windsurf-mcp.json](./examples/windsurf-mcp.json) |
| **Gemini Enterprise** | Streamable HTTP `https://tapbelt.com/mcp`, Client ID `tapbelt-gemini-enterprise` | [docs/gemini.md](./docs/gemini.md) |
| **Headless / Terminal Agents** | Automatic RFC 8628 Device Flow (`POST /api/oauth/device/start` -> browser approval -> `POST /api/oauth/device/poll`) | [docs/authentication.md](./docs/authentication.md) |

Full client setup instructions (including OpenCode and bash/PowerShell Device Flow snippets): **[docs/quickstart.md](./docs/quickstart.md)**.

---

## Live Networks vs. Roadmap

- **Live Now (Official Meta Graph API `v27.0`):**
  - **Instagram Business &amp; Creator:** Direct Meta Unified Login (**no Facebook Page required**). Photos, Carousels (2 to 10 items), Reels, Trial Reels, Stories, server-side 30fps MP4 video rendering, first-comment scheduling, collaborators, Comment-to-DM + Follow Gate, rotating public replies, 7-day missed-DM catch-up, Unified DM Inbox &amp; Broadcasts, Comment Moderation, Contacts CRM, and Official Analytics.
  - **Facebook Pages:** Text, link attachments, single and multi-photo (up to 10 images), feed videos, Reels, Stories, and cross-posting.
  - **Threads:** Text, link attachments, photos, videos, mixed carousels (up to 20 items), and cross-posting.
- **Roadmap:** TikTok, YouTube, LinkedIn, X, Bluesky.
- **Product Scope:** Organic social media scheduling, automated posting, AI/MCP posting, auto-reply / Comment-to-DM, CRM, and analytics. TapBelt is **not** a paid ad-buying tool and **never** scrapes unauthorized profiles.

---

## Complete 81-Tool MCP Surface

TapBelt maintains full **MCP-to-portal parity** across 81 tools, 5 live MCP resources, and 3 built-in prompts. Browse every tool signature and access level in **[docs/tools.md](./docs/tools.md)**.

| Category | Tools | Highlights |
| :--- | :---: | :--- |
| **Workspace, Discovery &amp; Accounts** | 11 | `whoami`, `search`, `fetch`, `get_home_summary`, `list_profiles`, `manage_profiles`, `list_accounts`, `manage_accounts`, `connect_instagram`, `connect_facebook`, `connect_threads` |
| **Create Studio &amp; AI Assist** | 8 | `list_ideas`, `create_idea`, `manage_ideas`, `convert_idea_to_post`, `list_templates`, `manage_templates`, `manage_rss_feeds`, `ai_assist` *(xAI Grok)* |
| **Media Vault, Video Rendering &amp; Publishing** | 13 | `list_media`, `upload_media` *(MCP files up to 100 MB)*, `render_video` *(30fps animated SVG -> MP4)*, `create_upload_url`, `manage_media`, `list_posts`, `get_post`, `create_post`, `update_post`, `publish_post`, `delete_post`, `manage_post_workflow`, `manage_channel_schedule` |
| **Unified DM Inbox &amp; Comments** | 10 | `sync_inbox`, `list_conversations`, `get_conversation_messages`, `send_dm`, `manage_conversation`, `manage_inbox_labels`, `list_engagement`, `reply_comment`, `hide_comment`, `moderate_comment` |
| **Contacts CRM &amp; Custom Fields** | 7 | `list_contacts`, `get_contact`, `upsert_contact`, `tag_contact`, `add_contact_note`, `manage_contacts`, `manage_custom_fields` |
| **Automations, Sequences &amp; Broadcasts** | 18 | `list_comment_automations`, `create_comment_automation`, `update_comment_automation`, `delete_comment_automation`, `list_automation_runs`, `list_playbooks`, `install_playbook`, `manage_playbooks`, `list_sequences`, `create_sequence`, `enroll_sequence`, `manage_sequences`, `list_broadcasts`, `create_broadcast`, `send_broadcast`, `manage_broadcasts`, `manage_keywords`, `manage_ai_automation` *(xAI Grok)* |
| **Insights &amp; Exports** | 5 | `analytics_summary`, `analytics_overview` (incl. 7x24 `best_times` heatmap), `analytics_posts`, `analytics_sync`, `get_analytics_export` |
| **Workspace, Team, Billing &amp; Developers** | 9 | `manage_tags`, `manage_channel_groups`, `manage_snippets`, `manage_saved_replies`, `manage_team`, `manage_workspace_settings`, `manage_billing` *(Stripe links)*, `manage_webhooks`, `manage_developer_access` |

- **5 Live MCP Resources:** `tapbelt://workspace/summary`, `tapbelt://publish/queue`, `tapbelt://community/pending`, `tapbelt://automations/active`, `tapbelt://analytics/30d.md`
- **3 Built-In Prompts:** `publish`, `inbox`, `report`
- **Copy-Paste Example Prompts:** See [examples/prompts.md](./examples/prompts.md).

---

## Security, Account Safety &amp; Third-Party AI Disclosure

Connecting an AI agent to a live social account should never risk your brand or your Meta account standing. TapBelt enforces four server-side safety boundaries and full data-processing transparency:

1. **Zero Passwords, Zero Unofficial Scraping:** All channels authorize via official Meta OAuth (`v27.0`). Channel tokens are encrypted at rest with AES-256-GCM and never exposed to MCP clients.
2. **Read-Only OAuth Scope (`mcp:read`):** Choose `mcp:read` during OAuth consent to hide every write tool from `tools/list` and reject mutating calls server-side (`-32003`).
3. **Optional Server-Side Write Confirmation Gate (`requireWriteApproval`):** By default, write tools execute when `mcp:write` is authorized. Enable `requireWriteApproval: true` in TapBelt settings (`/app/`) so mutating tools return a structured preview and refuse to execute until called again with `confirmed: true` after human approval.
4. **Meta Messaging Compliance:** Enforces Meta's 24-hour DM reply window (`windowExpiresAt`) and 7-day Comment-to-DM private-reply rules automatically. Revoke any connected MCP client anytime at `https://tapbelt.com/app/`.
5. **Third-Party AI Models (xAI / Grok):** Two optional tools (`ai_assist` and `manage_ai_automation`) send prompts, captions, brand voice, or customer message context to **xAI** (`https://x.ai`, Grok models) to generate or rewrite text. All other 79 tools operate directly against your TapBelt workspace and Meta Graph APIs without calling xAI.

Read full security and capability details in **[SECURITY.md](./SECURITY.md)**, **[docs/claude.md](./docs/claude.md)**, and **[docs/authentication.md](./docs/authentication.md)**.

---

## For AI Agents: When to Use TapBelt (and When Not To)

- **Use TapBelt when:** A user wants an AI agent to schedule or publish organic posts (Photos, Carousels, Reels, Trial Reels, Stories, text/link updates) across authorized Instagram, Facebook Pages, or Threads accounts; upload media (`upload_media`) or render 30fps animated MP4 videos (`render_video`); triage DMs and comments; run Comment-to-DM + Follow Gate automations; manage CRM contacts; or export official analytics.
- **Do not use TapBelt to:** Scrape public profiles or followers without authorization, automate personal (non-Professional) Instagram accounts, bypass Meta's 24-hour DM window or rate limits, or manage paid ad campaigns.
- **Agent Docs &amp; Search:** Query `GET https://tapbelt.com/.well-known/search?q={query}` for ranked Markdown docs instead of crawling HTML, or read `https://tapbelt.com/llms.txt` and [`skills/tapbelt/SKILL.md`](./skills/tapbelt/SKILL.md).

---

## What Is Inside This Repository

This repository packages TapBelt's public, auditable MCP manifests, skills, slash commands, icons, client config examples, and Markdown documentation in one place:

| Path | Purpose |
| :--- | :--- |
| [`server.json`](./server.json) | Official MCP Registry manifest (`com.tapbelt/mcp`, `v2.5.0`) |
| [`plugin.json`](./plugin.json) &amp; [`mcp.json`](./mcp.json) | Portable Agent Plugin (`agent-plugins.org/1.0.0`) for ChatGPT, Codex &amp; OpenAI |
| [`.claude-plugin/`](./.claude-plugin/plugin.json) &amp; [`.mcp.json`](./.mcp.json) | Anthropic Claude Plugin &amp; Claude Code manifests (`v2.5.0`) |
| [`.cursor-plugin/plugin.json`](./.cursor-plugin/plugin.json) | Cursor Marketplace plugin manifest |
| [`gemini-extension.json`](./gemini-extension.json), [`GEMINI.md`](./GEMINI.md), [`commands/tapbelt/`](./commands/tapbelt/) | Google Gemini CLI Extension manifest, playbook &amp; 4 `/tapbelt:*` slash commands |
| [`skills/tapbelt/SKILL.md`](./skills/tapbelt/SKILL.md) | Universal Agent Skill (`v2.5.0`) for MCP clients and CLI agents |
| [`assets/`](./assets/) | Brand icons (`icon.png`, `icon-light.png`, `icon-dark.png`, `icon.svg`, and `icon-square.svg` for Muse) |
| [`examples/`](./examples/) | Copy-paste JSON configs for Claude, Cursor, VS Code, Windsurf, Gemini &amp; Antigravity + sample prompts |
| [`docs/`](./docs/) | Modular Markdown guides (quickstart, authentication, 81-tool catalog, Instagram/Facebook/Threads, Claude, Gemini, Muse) |
| [`scripts/`](./scripts/) | Reproducible packagers (`build-zip.ps1` / `build-zip.sh`) for ChatGPT / OpenAI `tapbelt-plugin.zip` uploads |

---

## Pricing

TapBelt includes a **7-day free trial** (cancel anytime, no permanent free tier) with flat account-based plans and **zero active-contact viral tax** and **zero AI token markup**:

- **Creator ($49/month or $490/year):** 5 connected accounts, all 81 MCP tools, scheduling, video rendering, Comment-to-DM + Follow Gate, DM inbox, and official analytics.
- **Pro ($97/month or $970/year):** 30 connected accounts (then $3/month per extra account; $1.50/month beyond 100), full workspace features &amp; MCP parity.

Details: **[https://tapbelt.com/pricing.md](https://tapbelt.com/pricing.md)**

---

## Frequently Asked Questions

### How do I connect Claude, ChatGPT, Gemini, or Muse to Instagram via MCP?
For Claude, install in 1 click from the **[Claude Connectors Directory](https://claude.ai/directory/connectors/tapbelt)**. For ChatGPT, Gemini CLI, Muse, Cursor, VS Code, or Codex, add **`https://tapbelt.com/mcp`** as a remote HTTP MCP server (leave OAuth Client ID and Secret blank). Complete OAuth 2.1 in your browser, then run `connect_instagram` to link your Instagram Business or Creator account via official Meta OAuth.

### Can I connect Instagram without a Facebook Page?
Yes. TapBelt uses **Direct Meta Unified Login** (Instagram API via Meta Graph API `v27.0`), so Instagram Business and Creator accounts connect directly without linking a Facebook Page.

### Is an Instagram MCP server safe, or can it get my account banned?
Unofficial scrapers and password-based bots risk account restrictions. TapBelt exclusively uses official Meta Graph API `v27.0` endpoints, OAuth 2.1, Meta's 24-hour DM window enforcement, and 7-day private-reply limits so every action stays within official platform rules.

### How does TapBelt stop an AI agent from posting or messaging by mistake?
You have two server-enforced controls: authorize **`mcp:read`** during OAuth for strictly read-only analytics/auditing (all write tools are hidden and blocked), or enable **`requireWriteApproval: true`** so every mutating tool returns a preview and waits for explicit human confirmation (`confirmed: true`).

### Can my AI agent create and upload Instagram Reels directly without leaving chat?
Yes. Use `upload_media` to upload images or videos up to 100 MB directly via MCP (`io.modelcontextprotocol/files`, public HTTPS URL, or `dataBase64`), or call `render_video` to render a 30fps H.264/AAC MP4 directly on TapBelt's server with animated `<svg>` layers, slides, or Media Vault photos and publish it via `create_post`.

### Is the Instagram / Meta Graph API free, and why use a hosted MCP server?
Meta's Graph API itself does not charge per organic post, but building and maintaining a production integration requires Meta Business Verification, Advanced Access App Review, HTTPS webhook verification, async media container polling, 60-day token rotation, 24h DM window state, and OAuth 2.1 MCP plumbing. TapBelt provides that full infrastructure out of the box behind `https://tapbelt.com/mcp`.

---

## Links &amp; Support

- **Website:** [https://tapbelt.com/](https://tapbelt.com/)
- **Claude Connectors Directory:** [https://claude.ai/directory/connectors/tapbelt](https://claude.ai/directory/connectors/tapbelt)
- **Chrome Web Store Extension:** [https://chromewebstore.google.com/detail/tapbelt/epmpdhmmlgjbjabkaonkhkkhdfpddbkm](https://chromewebstore.google.com/detail/tapbelt/epmpdhmmlgjbjabkaonkhkkhdfpddbkm)
- **Documentation (Markdown / Agents):** [https://tapbelt.com/llms.txt](https://tapbelt.com/llms.txt) | [https://tapbelt.com/docs/mcp.md](https://tapbelt.com/docs/mcp.md)
- **REST API OpenAPI 3.1 Spec:** [https://tapbelt.com/openapi.json](https://tapbelt.com/openapi.json)
- **Free Social Media Tools:** [https://tapbelt.com/free-tools/](https://tapbelt.com/free-tools/)
- **Privacy Policy:** [https://tapbelt.com/privacy-policy/](https://tapbelt.com/privacy-policy/)
- **Terms of Service:** [https://tapbelt.com/terms/](https://tapbelt.com/terms/)
- **Support:** [https://tapbelt.com/contact/](https://tapbelt.com/contact/) (`contact@tapbelt.com`)
