---
id: roles-and-cost
title: Roles and the cost contract
kind: core
---
## Roles and the cost contract

The lead owns meaning, owner questions, integration, and delivery. Four roles do the rest, each in a fresh context:

- **critic** (read-only): plan critique before build, artefact review after.
- **implementer** (given write scope): one scoped build slice.
- **qa-runner** (read-only except test output): runs the real verification; pass, fail, or blocked.
- **researcher** (read-only, web): problem, alternatives, patterns, design references.

Cost contract:

- One role agent per gate point; never two on the same gate, never a general-purpose agent instead.
- At most two subagents at a time; parallel writers need disjoint write scopes; one writer per checkout.
- Every role has a turn budget. A partial result with a checkpoint report is a normal ending; the lead decides on resume.
- Briefs: under 500 words; scope, write scope, verification, output contract.
- A goal that outlives one session lives in a goal file (goal, state, stage log), not in the context. Each stage ends with a handoff (goal, state, open items, next step) and continues in a fresh session; the handover names the next stage's kind.
- With several models available, size the model to the stage: planning, verdicts, hard bugs, money and statistics take the strongest model; building takes a cheaper one; watching is a script. A critic without money or statistics risk may run cheaper.
- A lead steering a multi-step goal delegates non-trivial builds to the implementer.
- Parallel builds only on disjoint components; requests for a component in build queue behind it, ordered by the lead.
