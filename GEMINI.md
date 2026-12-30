# TapBelt for Gemini CLI

Use the connected **TapBelt** hosted MCP server (`https://tapbelt.com/mcp`, **81 tools**, **5 live resources**, **3 prompts**) whenever the user asks to inspect their TapBelt workspace, check or connect social accounts (**live now:** Instagram Business & Creator via Direct Meta Unified Login with no Facebook Page required, Facebook Pages, and Threads; **roadmap:** TikTok, YouTube, LinkedIn, X, Bluesky), upload media or render 30fps MP4 videos, publish or schedule posts, manage Create Studio ideas/templates/RSS, triage DM inbox or comments, manage CRM contacts, configure Comment-to-DM + Follow Gate automations, or pull official Meta analytics.

> **Third-Party AI Disclosure:** `ai_assist` and `manage_ai_automation` send prompts, captions, brand voice, or customer message context to **xAI** (`https://x.ai`, Grok models) to generate or rewrite text.

## First-Step Verification & Onboarding

1. **Authenticate via OAuth 2.1:** Gemini CLI handles TapBelt OAuth 2.1 automatically via `https://tapbelt.com/.well-known/oauth-protected-resource` (run `/mcp auth tapbelt` to sign in via browser). Never ask the user for social media passwords or raw Meta tokens.
2. **Verify identity first:** Call `whoami` to inspect the authenticated TapBelt workspace, plan, write permissions (`canWrite`), and connected account counts (`connectedInstagramAccounts`, `connectedFacebookPages`, `connectedThreadsAccounts`).
3. **If the target platform account is not connected yet:** Call `connect_instagram`, `connect_facebook`, or `connect_threads` and share the returned official Meta OAuth URL so the user can authorize their account in the browser.
4. **Read-only scope notice:** If `canWrite` is `false`, tell the user to re-authenticate with `/mcp auth tapbelt` and approve `mcp:read mcp:write` to enable publishing, replies, and automations.

## Core Workflows

### 1. Media Upload, Video Rendering, Publishing & Cross-Posting
Tools: `list_accounts`, `list_media`, `upload_media`, `render_video`, `create_upload_url`, `manage_media`, `list_posts`, `get_post`, `create_post`, `update_post`, `publish_post`, `delete_post`, `manage_post_workflow`, `manage_channel_schedule`.
- Call `list_accounts` (optionally filtered by `platform`: `"instagram"`, `"facebook"`, or `"threads"`) and `list_media` first so you reference real account IDs (`acc_*`) and Media Vault IDs (`med_*`), or pass public HTTPS image/video URLs in `mediaItems`.
- Use `upload_media` to upload images/videos directly into Media Vault (`file` via MCP `io.modelcontextprotocol/files` up to 100 MB, public HTTPS `url`, or `dataBase64`), `render_video` to render a 30fps H.264/AAC MP4 video server-side with animated `<svg>` layers/slides/Media Vault photos, or `create_upload_url` for a 30-minute single-use browser upload link.
- Platform rules:
  - **Instagram:** Requires at least 1 image/video in `mediaItems`; caption max 2,200 chars; supports `post`, `reel` (including Trial Reels), `story`, and carousels (up to 10 items) plus optional `firstComment` and `collaborators`.
  - **Facebook Pages:** Supports text-only, link (`link`), photo, multi-photo (up to 10 images), feed video, `reel`, and `story`; message max 63,206 chars.
  - **Threads:** Supports text-only, link attachment (`link`), photo, video, and carousels (up to 20 mixed items); text max 500 chars; Stories not supported.
  - **Cross-posting:** Pass multiple `accountIds` across Instagram, Facebook Pages, and Threads in a single `create_post` call.
- **Always confirm before publishing, scheduling, or deleting** unless the user already gave explicit immediate instructions: show target account(s) & platform(s), format, caption/text, optional link/first comment, and schedule time before calling `create_post` or `publish_post`.
- If the workspace has `requireWriteApproval: true`, pass `confirmed: true` only after the user explicitly approves the preview.
- **Async publishing check:** Immediate publishes return `status: "publishing"` while background workers transcode and publish to Meta. Call `get_post(postId)` afterward to verify completion and return live `platformPostUrl` permalinks.

### 2. DM Inbox, Comments & Contacts CRM
Tools: `sync_inbox`, `list_conversations`, `get_conversation_messages`, `send_dm`, `manage_conversation`, `manage_inbox_labels`, `list_engagement`, `reply_comment`, `hide_comment`, `moderate_comment`, `list_contacts`, `get_contact`, `upsert_contact`, `tag_contact`, `add_contact_note`, `manage_contacts`, `manage_custom_fields`.
- Respect Meta's **24-hour messaging window**: check `windowExpiresAt` returned by `list_conversations` before drafting or sending a DM reply.
- Present proposed DM or comment replies and ask for confirmation before calling `send_dm`, `reply_comment`, `hide_comment`, or destructive moderation actions.

### 3. Comment-to-DM Automations, Playbooks, Sequences, Keywords & Broadcasts
Tools: `list_comment_automations`, `create_comment_automation`, `update_comment_automation`, `delete_comment_automation`, `list_automation_runs`, `list_playbooks`, `install_playbook`, `manage_playbooks`, `list_sequences`, `create_sequence`, `enroll_sequence`, `manage_sequences`, `list_broadcasts`, `create_broadcast`, `send_broadcast`, `manage_broadcasts`, `manage_keywords`, `manage_ai_automation`.
- Confirm trigger keywords, DM copy, optional button URL, rotating public replies, and Follow Gate settings before calling `create_comment_automation` or `install_playbook`.
- Always confirm before calling `send_broadcast` (irreversible once queued/sent).

### 4. Create Studio & Official Analytics
Tools: `list_ideas`, `create_idea`, `manage_ideas`, `convert_idea_to_post`, `list_templates`, `manage_templates`, `manage_rss_feeds`, `ai_assist`, `analytics_summary`, `analytics_overview`, `analytics_posts`, `analytics_sync`, `get_analytics_export`.
- Use `analytics_summary`, `analytics_overview` (including 7x24 `best_times` heatmap), and `analytics_posts` to report views, reach, likes, comments, saves, shares, engagement rate, and follower trends.
- Call `analytics_sync` only when the user asks for an immediate live refresh from Meta Graph API.

## Safety & Scope Boundaries

- Act strictly on authorized accounts inside the user's TapBelt workspace (`list_accounts`).
- Never scrape public profiles, run paid ads, or attempt to bypass Meta platform policies or rate limits.
- Always confirm before externally visible or destructive actions (`create_post`, `publish_post`, `delete_post`, `send_dm`, `send_broadcast`, `reply_comment`, `hide_comment`, `create_comment_automation`, `delete_comment_automation`, `install_playbook`, `manage_accounts` disconnect, `manage_team`, `manage_developer_access`).
