# Instagram, Facebook Pages & Threads Platform Guide

TapBelt connects directly to Meta's official Graph API (`v27.0`) using **Direct Meta Unified Login** for Instagram Business & Creator (**no Facebook Page required**), plus official **Facebook Pages** and **Threads** APIs.

- **Live Canonical Reference:** `https://tapbelt.com/docs/instagram.md`

---

## Account Requirements

- **Instagram:** Professional (**Business** or **Creator**) account. **No Facebook Page is required** when connecting via Direct Meta Unified Login (`connect_instagram`).
  - For DM inbox sync and Comment-to-DM replies, enable: **Instagram app -> Settings -> Messages and story replies -> Message requests -> Connected tools -> Allow access to messages = ON**.
- **Facebook Pages:** Connect via `connect_facebook`.
- **Threads:** Connect via `connect_threads`.

---

## Supported Content Formats

### Instagram
| Format | `postType` | Media & Limits | Features |
| :--- | :--- | :--- | :--- |
| **Photo** | `post` | 1 JPEG/PNG image; caption up to 2,200 chars | Scheduled queue, `firstComment`, `collaborators`, inline Comment-to-DM |
| **Carousel** | `post` | 2–10 images/videos | Automated Meta carousel container orchestration |
| **Reel / Trial Reel** | `reel` | 1 MP4/MOV video | Async container polling with automatic retry, Trial Reels support |
| **Story** | `story` | 1 image or video | Auto-published official API Stories |

### Facebook Pages
- Text-only, link attachments (`link`), single photo, multi-photo (up to 10 images), feed video, Reels, and Stories (message up to 63,206 chars).

### Threads
- Text-only, link attachment (`link`), photo, video, and mixed carousels (up to 20 items; text up to 500 chars; Stories not supported on Threads).

---

## Official Compliance Rules (Built Into TapBelt)

- **24-Hour DM Messaging Window:** Meta only allows standard DM replies within 24 hours of a user's last inbound message. TapBelt tracks `windowExpiresAt` on every conversation and blocks non-compliant sends.
- **7-Day Comment Private Reply Rule:** Comment-to-DM sends 1 private reply per comment ID within Meta's official 7-day window, with an automated catch-up queue for missed comments during viral spikes.
- **Anti-Spam Rotating Public Replies:** Configure a pool of varied public comment replies instead of repeating identical "Sent DM!" comments.
- **Follow Gate Verification:** Optionally prompt commenters to follow your account before unlocking the final DM link via Meta postback verification.
- **Zero Unofficial Scraping:** TapBelt never scrapes unauthorized profiles, never stores social passwords, and never uses browser automation against Instagram.
