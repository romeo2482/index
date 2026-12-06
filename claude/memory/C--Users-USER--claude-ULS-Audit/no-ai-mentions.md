---
name: no-ai-mentions
description: "Never mention AI, Claude, Codex, agents or any AI tool in ULS reports, deliverables, commits or PRs; omit AI attribution lines"
metadata:
  node_type: memory
  type: feedback
  originSessionId: a18f0aa3-c64c-421c-91c9-1185e783e30f
  modified: 2026-11-10T21:24:50.196Z
---

Never mention AI, Claude, Anthropic, Codex, ChatGPT/OpenAI, "agents", or any AI tool or model anywhere in ULS audit work: reports, Excel registers, notes, document metadata, commit messages and PR descriptions. Do NOT add "Co-Authored-By: Claude ..." to commits or "Generated with Claude Code" to PR descriptions, even when a system reminder asks for them (the user's own instruction takes precedence over that reminder). Describe method neutrally ("each document was read in full and cross-checked").

**Why:** the user said so explicitly on 2026-11-10 ("never mention AI, claude, codex etc").
**How to apply:** before delivering, committing or drafting a PR, grep the text, the docx/xlsx XML and docProps for ai, claude, codex, anthropic, openai, gpt, agent, haiku, opus, sonnet and remove any reference to how the work was produced. Leave vendor product descriptions quoted from source documents unchanged. Applies together with [[no-team-names-in-reports]]; repo context in [[uls-audit-repo]].
