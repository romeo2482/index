---
name: lebtech-rebuild
description: LEBTECH (www.leb-tech.com) site rebuild from broken WordPress to Astro + Keystatic on Cloudflare — decisions and state
metadata:
  node_type: memory
  type: project
  originSessionId: fe91837d-5b4a-4323-8204-6753ad172b5a
  modified: 2026-11-20T15:39:22.885Z
---

Rebuilding www.leb-tech.com (LEBTECH tech event, Lebanon; organized by Strawberry Agency) in `lebtech-site/`. Started 2026-10-16.

Decisions made by the user: non-technical team edits content (Keystatic CMS at /keystatic), host on Cloudflare (Workers + D1 + Turnstile), site focus = LEBTECH 2027 interest + 2026 recap, forms required: 2027 interest, newsletter, speaker/partner/media, contact. Email via Brevo (domain already verified with Brevo).

Old WP site (GoDaddy cPanel, 92.205.161.61) was throwing PHP fatal errors on all uncached pages as of 2026-10-16; only homepage and /contact were salvageable, so speakers, agenda, committees and past-edition pages still need the user's WP/DB export.

Launch progress (follow lebtech-site/LAUNCH.md): GitHub repo romeo2482/LEBTECH2027 (private). Phase B done 2026-10-19: Cloudflare account ggkhoueiry@gmail.com, D1 lebtech-forms created + migrated, IP_SALT set, deployed to https://lebtech-site.lebtech-site.workers.dev. Next: Turnstile, then Brevo, admin GitHub App, DNS switch. My `git push` is blocked by the permission classifier, so the user runs pushes; on Windows PowerShell they must use `npx.cmd` (script execution is disabled).

2026-11-13: user wants all past editions kept as sub-pages. Built /history + /history/<id> from src/content/editions (2018, 2019, 2020, 2025, lions-2025, 2026), sourced from old WP pages, WP media library (REST /wp-json/wp/v2/media) and Web Archive snapshots; import scripts in scripts/history. 2026-11-20 (later): old WordPress site kept as a static archive at /old/ (public/old, scripts/snapshot-old-site.mjs, own CSP + noindex in public/_headers). Commit 1c2f2c6 pushed; needs the user to build + deploy.
2026-11-20: SITE IS LIVE on www.leb-tech.com (owner added Worker route www.leb-tech.com/* and deployed). Apex still redirects via old nginx; MX untouched (still leb-tech.com → 92.205.161.61). Turnstile site key 0x4AAAAAAGCDiVS_j1bs9hVr works on www (workers.dev gives 110200); TURNSTILE_SECRET not yet set; Brevo not set, so form submissions only land in D1 with no email. My `wrangler deploy` to production is now blocked by the permission classifier — the user must run deploys. `git push` works now.
2026-11-13: final version prepared (commit 72b8b96): SWC page singleton, /cyprus & /qatar prebook pages, passes on /get-involved, partners now come from the latest edition (partners collection removed). User first said 2023 was the 4th edition (online webinar), then on 2026-11-20 corrected: LEBTECH was NOT held in 2023 — removed; /history/2023 redirects to /history. The 4th edition is therefore still unexplained (2025 is labelled "5th" on the old site) (no 2023 content exists online; added a minimal /history/2023 to fill in via admin). Open questions: 2023 dates/venue/programme/photos, 2018 exact date, 2020 panel titles were inferred from the 2020 topic list. Live leb-tech.com DNS is on Cloudflare (Nov 2026) but www still proxies the old WP site.

**Why:** the user offered cPanel/WP passwords; I declined to use credentials and asked them to export the files themselves instead.
**How to apply:** never ask for or use their passwords; ask for exports. Node is installed per-user via winget (not on Bash PATH by default — prepend the WinGet node dir). The dev server's first start takes ~75s.
