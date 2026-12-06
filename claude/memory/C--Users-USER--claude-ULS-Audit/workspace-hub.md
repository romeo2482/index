---
name: workspace-hub
description: Master index + cross-laptop sync hub at C:\Users\USER\Workspace (private GitHub romeo2482/Workspace); keep INDEX.md current
metadata:
  node_type: memory
  type: project
  originSessionId: 1216e860-4edb-43e5-98a7-822408b7489f
  modified: 2026-12-06T14:21:58.111Z
---

Set up 2026-12-06. `C:\Users\USER\Workspace` is the user's hub repo (remote romeo2482/Workspace, private; commit identity romeo2482 noreply). It holds INDEX.md (all projects, local-only files, and every claude.ai artifact grouped by client), `clients/` loose docs (LITS audits, portfolio), `claude/memory/<encoded-folder>` + `claude/plans` copies, `projects.json` (repos + paths, used by scripts), and scripts: sync.ps1 (hourly scheduled task "Workspace GitHub Sync" via sync-hidden.vbs; two-way memory copy, hub pull/push, ff-only pull of clean project repos, never pushes project repos), setup-new-laptop.ps1, Sync-Now.cmd.

**Why:** user wanted everything organized, indexed and synced across laptops and GitHub. They chose: keep projects in place (index only), romeo2482 owns the hub, ULS confidential loose files stay local (index only), hourly auto-sync.
**How to apply:** when new projects or artifacts appear, add them to INDEX.md and projects.json; never commit ULS loose files, .env or credentials into the hub. Hub commits carry no AI attribution (it contains ULS material, see [[no-ai-mentions]]). Related: [[uls-audit-repo]].
