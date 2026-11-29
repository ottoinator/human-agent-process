---
id: platform-codex
title: Codex notes
kind: platform
---
## Codex notes

- Roles are custom agents `critic`, `implementer`, `qa-runner`, `researcher` in `~/.codex/agents/`. Ask the lead to delegate a bounded task to the named agent; in the CLI, `/subagents` inspects or switches agent threads.
- Plugin skills may trigger automatically; invoke one as `$skill-name`, e.g. `$start-gate`. Fallback copies in `~/.agents/skills/` use the same names.
- Codex has no hard per-agent turn limit; a role's turn budget is advisory, so stop at its checkpoint.
- Custom agents inherit the parent's sandbox and approval settings. Read-only role text is a behavioral boundary; set enforceable permissions on the parent session.
