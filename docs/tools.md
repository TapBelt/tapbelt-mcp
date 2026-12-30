# TapBelt MCP Tools, Resources & Prompts Reference

TapBelt exposes **81 MCP tools**, **5 live MCP resources**, and **3 built-in MCP prompts** over Streamable HTTP at `https://tapbelt.com/mcp` with full portal-to-MCP parity.

- **Discovery Manifest:** `https://tapbelt.com/.well-known/mcp.json`
- **Live Canonical Reference:** `https://tapbelt.com/docs/mcp.md`
- **REST OpenAPI 3.1 Spec:** `https://tapbelt.com/openapi.json`

> **Third-Party AI Disclosure:** `ai_assist` and `manage_ai_automation` send prompts, captions, brand voice, or customer message context to **xAI** (`https://x.ai`, Grok models) to generate or rewrite text. All other 79 tools operate directly against your TapBelt workspace and official Meta Graph APIs.

---

## MCP Tools (81)

### Workspace, Discovery & Accounts (11)
| Tool | Access | Description |
| :--- | :---: | :--- |
| `whoami` | Read | Workspace ID, name, plan, actor scope (`canWrite`), and connected account counts. |
| `search` | Read | Full-text search across accounts, posts, ideas, contacts, DM threads, comments, and automations. |
| `fetch` | Read | Fetch any TapBelt resource by typed ID (`acc_*`, `post_*`, `conv_*`, `auto_*`, `med_*`, `idea_*`, `cnt_*`, `seq_*`, `bcast_*`). |
| `get_home_summary` | Read | Habit scorecard (week streak, posting goal, comment score), weekly pulse KPIs, drafts, 5-day up-next queue, recent inbox items, and templates. |
| `list_profiles` | Read | List brand/client profiles inside the workspace. |
| `manage_profiles` | Write | Create, update, or delete brand profiles and manage 30-day client onboarding Connect Links. |
| `list_accounts` | Read | List connected Instagram, Facebook Page, and Threads accounts with health, webhook, and messaging access status. |
| `manage_accounts` | Write | Get account detail, reorder channels, subscribe Meta webhooks, list recent live IG media IDs, or disconnect an account. |
| `connect_instagram` | Write | Mint a Direct Meta Unified Login OAuth URL for Instagram Business/Creator (no Facebook Page required). |
| `connect_facebook` | Write | Mint an official Meta OAuth URL to connect a Facebook Page. |
| `connect_threads` | Write | Mint an official Threads OAuth URL to connect a Threads profile. |

### Create Studio & AI Assist (8)
| Tool | Access | Description |
| :--- | :---: | :--- |
| `list_ideas` | Read | List Create Studio Kanban ideas with tags, search, and sort. |
| `create_idea` | Write | Create a content idea on the Create Studio board. |
| `manage_ideas` | Write | Manage Kanban columns (`list_columns`, `create_column`, `update_column`, `delete_column`) and update, delete, or reorder ideas. |
| `convert_idea_to_post` | Write | Convert a Create Studio idea into a draft, scheduled, or immediately published post. |
| `list_templates` | Read | List all 26 curated starter writing frameworks plus custom organization templates. |
| `manage_templates` | Write | Create, update, or delete custom organization writing templates. |
| `manage_rss_feeds` | Write | Browse curated RSS feeds, add/refresh/delete feeds, save items as ideas, or dismiss items. |
| `ai_assist` | Read | AI caption rework/generation (10 modes), content idea brainstorming, and comment/DM reply drafting via xAI (Grok). |

### Media Vault, Video Rendering & Publishing (13)
| Tool | Access | Description |
| :--- | :---: | :--- |
| `list_media` | Read | List photos and videos stored in the workspace Media Vault. |
| `upload_media` | Write | Directly upload an image or video into Media Vault (`file` via MCP `io.modelcontextprotocol/files` up to 100 MB or ChatGPT `openai/fileParams`, public HTTPS `url`, or `dataBase64` + `mimeType` up to ~150 KB) and return `mediaId` + `publicUrl`. |
| `render_video` | Write | Render a social-ready 30fps H.264/AAC MP4 video directly on TapBelt's server into Media Vault (supports animated `<svg>` `layers` with `x`/`y`/`rotate`/`opacity` expressions, custom SVG backgrounds, text slides, or Media Vault images) with zero external uploads. |
| `create_upload_url` | Write | Mint a 30-minute single-use browser upload link for local photos/videos (up to 100 MB). |
| `manage_media` | Write | Import a public HTTPS media URL into the Media Vault (`import_url`) or delete a media asset (`delete`). |
| `list_posts` | Read | List posts by calendar date range (`from`/`to`), status, queue, draft, approval, tag, account, search, or `unscheduledOnly`. |
| `get_post` | Read | Inspect per-account publish target statuses, error details, and live `platformPostUrl` permalinks. |
| `create_post` | Write | Create, draft, queue, schedule, or publish Photos, Carousels (2 to 10 items), Reels, Trial Reels, Stories, or text/link posts across IG/FB/Threads with `firstComment`, `collaborators`, per-channel overrides, tags, approvals, and atomic `inlineCommentAutomation`. |
| `update_post` | Write | Update a draft or scheduled post's caption, media, schedule time/mode, options, tags, attached automation, or approval status. |
| `publish_post` | Write | Publish a draft immediately or safely retry failed targets without duplicating succeeded targets. |
| `delete_post` | Write (Destructive) | Delete a draft, scheduled, or failed post (optionally unpublish already-live Facebook Page posts with `unpublish: true`). |
| `manage_post_workflow` | Write | Manage internal post notes, team approvals (`set_approval`), duplicate posts, or bulk-import posts via CSV/rows (`bulk_csv`). |
| `manage_channel_schedule` | Write | Configure weekly posting slots, posting goal, UTM/link defaults, smart queue generation, pause/resume queue, or shuffle queue. |

### Unified DM Inbox & Comment Moderation (10)
| Tool | Access | Description |
| :--- | :---: | :--- |
| `sync_inbox` | Write | Trigger on-demand Instagram DM inbox sync from Meta Graph API (hydrates contact profiles & 24h windows). |
| `list_conversations` | Read | List DM threads with 24-hour `windowExpiresAt`, unread counts, reminders, labels, favorites, assignee, and contact filters. |
| `get_conversation_messages` | Read | Read messages, attachments, scheduled DM replies, and audit events in a DM thread. |
| `send_dm` | Write | Send or schedule (`scheduledFor`) a DM reply (text, Media Vault attachment, or automation flow; enforces Meta's 24h window). |
| `manage_conversation` | Write | Start threads, update status/snooze/`remindIn`/favorite/labels/assignee, mark read/unread, bulk actions, and internal notes. |
| `manage_inbox_labels` | Write | List, create, or delete persistent workspace inbox labels. |
| `list_engagement` | Read | List comments and mentions in the Engagement Feed with status, post, search, and sort filters. |
| `reply_comment` | Write | Publish a public reply to a comment and mark it handled. |
| `hide_comment` | Write (Destructive) | Hide or unhide a public Instagram comment via Meta Graph API. |
| `moderate_comment` | Write | Sync comments from Meta, mark handled/reopen, delete comment, bulk-resolve, list `@mentions`, or get Comment Score summary. |

### Contacts CRM & Custom Fields (7)
| Tool | Access | Description |
| :--- | :---: | :--- |
| `list_contacts` | Read | Search and filter CRM contacts (tag, account, `followsBusiness`, `optInStatus`, `paused`) with KPI counts. |
| `get_contact` | Read | Fetch full CRM contact card (tags, custom fields, internal notes, conversation link, sequence enrollments). |
| `upsert_contact` | Write | Create or update a CRM contact with profile attributes and custom field values. |
| `tag_contact` | Write | Apply or remove unified workspace tags on contacts, posts, ideas, conversations, or automations. |
| `add_contact_note` | Write | Append an internal team note to a CRM contact. |
| `manage_contacts` | Write | Update/delete contacts, pause/resume automations (`15m` to `24h`/`forever`/`resume`), bulk CRM actions, notes, and CSV export. |
| `manage_custom_fields` | Write | CRUD for typed User Fields & global Bot Fields (`text`, `number`, `boolean`, `date`, `datetime`, `array`) and contact values. |

### Automations, Playbooks, Sequences, Broadcasts, Keywords & TapBelt AI (18)
| Tool | Access | Description |
| :--- | :---: | :--- |
| `list_comment_automations` | Read | List Comment-to-DM rules, post scopes, Opening DM, Follow Gate settings, folders, and trigger stats. |
| `create_comment_automation` | Write | Create keyword-triggered Comment-to-DM (`any`/`specific`/`next` post), Button Template CTA link, rotating public replies, and Follow Gate. |
| `update_comment_automation` | Write | Enable, pause, or edit any setting on an existing Comment-to-DM automation. |
| `delete_comment_automation` | Write (Destructive) | Permanently delete a Comment-to-DM automation rule. |
| `list_automation_runs` | Read | Inspect Comment-to-DM execution logs (commenter, matched keyword, Follow Gate status, public reply & DM outcome). |
| `list_playbooks` | Read | List the 5 built-in Instagram growth playbooks. |
| `install_playbook` | Write | Install a growth playbook onto a connected Instagram account. |
| `manage_playbooks` | Write | Inspect a playbook by slug, list installed playbooks, or uninstall a playbook. |
| `list_sequences` | Read | List multi-step Instagram DM drip sequences and active enrollment counts. |
| `create_sequence` | Write | Create a multi-step DM drip sequence with automatic triggers (`conversation_started`, `comment_automation`, `story_reply`, `dm_keyword`, `manual`). |
| `enroll_sequence` | Write | Enroll a DM conversation or CRM contact into an active drip sequence. |
| `manage_sequences` | Write | Update or delete a DM sequence, or inspect enrollments. |
| `list_broadcasts` | Read | List DM broadcasts and delivery progress. |
| `create_broadcast` | Write | Create a draft, scheduled, or immediate 24h-window DM broadcast (scoped by `tagId` or `conversationIds`). |
| `send_broadcast` | Write (Destructive) | Freeze eligible 24h-window recipients and immediately queue a draft broadcast for sending (irreversible). |
| `manage_broadcasts` | Write | Preview eligible audience, cancel a scheduled broadcast, delete a broadcast, or list recipients. |
| `manage_keywords` | Write | CRUD for Keyword Trigger Rules across `instagram_dm`, `story_reply`, and `comment` (`reply_dm`, `enroll_sequence`, `add_tag`). |
| `manage_ai_automation` | Write | Get/update TapBelt AI Always-On settings (24/7 DM & positive comment replies, goals, tone, guardrails, handoff keywords) or test in Playground via xAI (Grok). |

### Insights & Analytics (5)
| Tool | Access | Description |
| :--- | :---: | :--- |
| `analytics_summary` | Read | Workspace/account reach, views, engagement, and follower deltas. |
| `analytics_overview` | Read | Full Insights overview (`overview`, 7x24 `best_times` heatmap, `followers`, daily `timeseries`, `accumulation`, cross-channel `accounts`). |
| `analytics_posts` | Read | Per-post metrics (views, reach, likes, comments, saves, shares, engagement rate). |
| `analytics_sync` | Write | Trigger an on-demand insights refresh from Meta Graph API. |
| `get_analytics_export` | Read | Export a full performance report as LLM-ready Markdown or CSV. |

### Workspace Features, Team, Settings, Billing & Developers (9)
| Tool | Access | Description |
| :--- | :---: | :--- |
| `manage_tags` | Write | List, create, update, or delete unified workspace tags and tag assignments. |
| `manage_channel_groups` | Write | List, create, update, or delete multi-account Channel Groups. |
| `manage_snippets` | Write | List, create, update, or delete reusable Composer Snippets (hashtags, CTAs, sign-offs). |
| `manage_saved_replies` | Write | List, create, update, or delete Saved Replies for DMs and comments. |
| `manage_team` | Write | List team members & pending invites, invite teammates, update roles, revoke invites, or remove members. |
| `manage_workspace_settings` | Write | Get/update profile, user preferences (theme, timezone, posting goal, notifications), workspace defaults (brand voice), and `requireWriteApproval`. |
| `manage_billing` | Write | Inspect pricing plans & current subscription/quota, or generate Stripe Checkout / Customer Portal URLs (never charges cards without user confirmation on Stripe). |
| `manage_webhooks` | Write | List, create, update, or delete HMAC-signed outbound webhooks and inspect delivery logs. |
| `manage_developer_access` | Write | List, roll, or revoke workspace API keys, list/revoke connected MCP OAuth grants, and query audit logs. |

---

## Live MCP Resources (5)

- `tapbelt://workspace/summary` (`application/json`): Live workspace scorecard, counts, connected accounts, and recent activity.
- `tapbelt://publish/queue` (`application/json`): Upcoming scheduled posts, drafts, and pending approvals.
- `tapbelt://community/pending` (`application/json`): Unanswered Instagram comments and open 24-hour DM threads.
- `tapbelt://automations/active` (`application/json`): Enabled Comment-to-DM rules, sequences, keyword rules, and TapBelt AI config.
- `tapbelt://analytics/30d.md` (`text/markdown`): Executive 30-day performance report in Markdown.

## Built-In MCP Prompts (3)

- `publish` (`topic`, `format`): Media check, draft preview, confirmation, and publishing.
- `inbox` (`accountId`): Triage unread DMs (with remaining 24h reply windows) and pending comments.
- `report` (`days`): Executive performance report and 3 next-step recommendations.
