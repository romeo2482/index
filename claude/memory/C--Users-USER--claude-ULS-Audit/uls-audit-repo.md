---
name: uls-audit-repo
description: "Where the ULS IT audit repo lives locally, how to access it, and what it contains"
metadata:
  node_type: memory
  type: project
  originSessionId: a18f0aa3-c64c-421c-91c9-1185e783e30f
  modified: 2026-11-10T17:16:38.010Z
---

The private GitHub repo MegaMediaX/ULS-AUDIT is cloned at `C:\Users\USER\.claude\ULS Audit\ULS-AUDIT` (cloned 2026-11-10). The user is Georges Khoueiry, the assessor for the IT and information-security audit of Université La Sagesse (Beirut). The repo's CLAUDE.md holds the working rules: findings change only through docs/findings-register.md with a reason in docs/decisions.md; HISTORY.md and STATUS.md are updated every session; the VPN pre-shared key must never be copied anywhere.

A separate local file, `ULS Audit\ULS_Forensic_Audit_Report.html` (dated 10 Nov 2026), is a newer forensic review of the finance pack. It is not in the repo yet and re-raises items the repo's 21 Oct final reports had removed (MK Auditing, cash paid to an individual).

**Why:** the repo is private, git asks for credentials, and the `gh` CLI isn't installed. The user chose to sign in through the terminal: `git clone` in the Terminal panel opens Git Credential Manager's browser sign-in.
**How to apply:** run git commands that need GitHub auth in the user's Terminal panel, not through background Bash, which hangs on the credential prompt.
