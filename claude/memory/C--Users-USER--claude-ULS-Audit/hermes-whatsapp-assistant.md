---
name: hermes-whatsapp-assistant
description: "User's personal Hermes Agent (Nous Research) WhatsApp assistant on this Windows PC: install paths, lockdown settings, known quirks"
metadata:
  node_type: memory
  type: project
  originSessionId: 4af431c7-a74a-492c-a620-9083b84f73f6
  modified: 2026-11-15T16:40:07.469Z
---

Set up 2026-11-15. Hermes Agent v0.23.1 installed natively on Windows at `%LOCALAPPDATA%\hermes` (config.yaml, .env, whatsapp\session). WhatsApp via Baileys bridge in bot mode on a spare SIM; `WHATSAPP_ALLOWED_USERS=9613037173` (user's personal number, format: country code, no 00/+). `whatsapp.unauthorized_dm_behavior: ignore`; `terminal.cwd` = `C:\Users\USER\HermesWorkspace`. Model is still the free Nous `upstage/solar-mini4:free`; user was advised to move to Claude Haiku / Gemini Flash later. Auto-start via Startup folder `Hermes_Gateway.vbs` (Scheduled Task needed UAC, skipped).

**Why:** user wanted the lowest-cost Jarvis-style assistant reachable on WhatsApp; they handle confidential audit data ([[uls-audit-repo]]), so it was kept away from the audit folder.
**How to apply:** start the gateway from the user's Terminal panel (`run_in_terminal`), not the sandboxed PowerShell/Bash tool — from there the node bridge spawn fails with WinError 5 Access denied. Windows Smart App Control is ON and blocked some unsigned exes during install; advise keeping it on. Never print .env values.
