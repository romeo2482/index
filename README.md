# Workspace

One place for all projects and research. Start with **[INDEX.md](INDEX.md)**.

| | |
|---|---|
| `INDEX.md` | Master list: every project, document and claude.ai page, by client |
| `clients/` | Loose documents that are not part of a code repo |
| `claude/memory/` | Claude's per-project notes, synced between laptops |
| `claude/plans/` | Saved Claude plans |
| `projects.json` | The code repos and where each one lives on disk |
| `Sync-Now.cmd` | Sync immediately (double-click) |
| `Setup-New-Laptop.cmd` | One-time setup on another laptop |

## How syncing works
Every hour a hidden Windows task ("Workspace GitHub Sync") runs `scripts/sync.ps1`:
1. copies Claude's latest notes from this laptop into the Workspace,
2. commits, pulls the other laptop's changes from GitHub, pushes,
3. copies notes made on the other laptop back into Claude,
4. fast-forwards each code repo that has no unsaved local work (code repos are never pushed automatically).

Results go to `scripts/sync.log`.

## New laptop
1. Install Git: `winget install Git.Git`
2. Clone this repo: `git clone https://github.com/romeo2482/Workspace.git "$env:USERPROFILE\Workspace"`
3. Double-click `Setup-New-Laptop.cmd` in that folder. Sign in to GitHub once when asked.
4. Install the Claude desktop app and sign in: your claude.ai chats and pages are already there.

## Never put in this repo
Passwords, `.env` files, API keys, the VPN key, or confidential ULS client files (they stay local; see INDEX §3).
