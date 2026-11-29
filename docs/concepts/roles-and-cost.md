# Roles and the cost contract

The lead owns meaning, owner questions, integration, and delivery. Four
bounded roles do the rest, each in a fresh context.

| Role | Access | Job |
| --- | --- | --- |
| critic | read-only | plan critique before build, artefact review after |
| implementer | write scope set by the lead | one scoped build slice |
| qa-runner | read-only except test output | real verification: pass, fail, blocked |
| researcher | read-only, web | problem, alternatives, patterns, references |

Role definitions live in `core/roles/`; the build generates the platform
files from them.

## Cost contract

- One role agent per gate point. Never two agents on the same gate, never a
  general-purpose agent instead of the role.
- At most two subagents at a time. One writer per checkout; parallel writers
  need disjoint write scopes.
- Every role has a turn budget. A partial result with a checkpoint report is a
  normal ending; the lead decides whether to resume. Claude Code enforces the
  budget, Codex treats it as advice ([platforms](../platforms/codex.md)).
- Briefs stay under 500 words: scope, write scope, verification, output
  contract.
- When the work package changes, write a [handoff](../../templates/HANDOFF.md)
  and continue in a fresh session. A goal that outlives a session keeps its
  state in a goal file ([goals and stages](goals-and-stages.md)).
- **Model by stage.** With several models available, the handoff names the
  next stage's kind and the model follows it: planning, verdicts, hard bugs,
  money, and statistics take the strongest model; building takes a cheaper
  one; watching is a script.
- **Cheaper critic.** A critic without money or statistics risk may run on a
  cheaper model and lower effort. Risk classes keep the full setting.
- **A steering lead delegates builds.** A lead running a multi-step goal hands
  non-trivial builds to the implementer and keeps its own context small.
- **Parallel builds only on disjoint components.** A request for a component
  already in build queues behind it.

Why: roles that overlap burn budget twice and blur who is accountable.

Details: [roles and responsibilities](../../plugins/human-agent-process/skills/software-dev-process/references/roles-and-responsibilities.md).
