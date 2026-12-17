# Changelog

## 2.5.0 - 2026-12-17

- A change with wide reach is at least Tier 2, whatever its size in lines. For
  each shared resource it touches (a rate limit, a quota, a pool, a disk
  budget) the record holds a budget with every consumer's use before and
  after; a co-consumer counts as untouched only when that budget holds. The
  critic reports a missing budget as major. Based on two weeks of operation:
  one case of this kind, and no needless upgrade of a small fix.

## 2.4.0 - 2026-12-07

- A goal that runs in stages gets the critic once per goal, before the first
  build step and before done. A stage with money or statistics risk gets its
  own.

## 2.3.0 - 2026-12-03

- Acceptance names one metric that must not fall, with its value before and a
  command. For a change with wide reach (more than one component or any shared
  resource) the critic sets the metrics before build, and done is reported only
  after a re-measurement 12 to 24 hours after go-live.

## 2.2.0 - 2026-11-29

- **Goal files and stages.** A goal that outlives a session keeps its state in
  a goal file; each stage ends with a handoff that names the next stage's
  kind, and continues in a fresh session. Docs:
  `docs/concepts/goals-and-stages.md`. New template `templates/GOAL.md`;
  `HANDOFF.md` gains the goal-file path and the kind of the next stage.
- **Model by stage.** The model is sized to the stage; a critic without money
  or statistics risk may run cheaper; a steering lead builds through the
  implementer; parallel builds only on disjoint components.
- **Progress watchers.** Monitoring measures progress toward the goal, not
  only liveness; after a live change the real path is checked at once.
- **Place of change.** The impact-map module asks to name the component that
  already does the job before adding one. New field `place_decision` in
  `PROJECT_START.md`.
- **New module and skill: learning-loop**, on by default (`-learning-loop` to
  opt out). Suitability check, profile template `templates/LEARNING_LOOP.md`,
  stages measure, propose, test, act. This standard is new; its own effect
  verdict is still open.
- Two new why-stories: six paths to the same data, and running but not getting
  anywhere. Decision record:
  `docs/decisions/2026-11-29-goals-placement-learning-loops.md`.
- The generated block stays within 12288 bytes by tightening existing
  sentences.

## 2.1.0 - 2026-11-20

- **Owner Override.** A premise the owner sets with `Owner Override: <premise>`
  is recorded by a hook (one script for Claude Code and Codex), delivered at
  session start, to subagents and with the next prompt, and agents build on it
  instead of reopening it. Claude Code gets the hooks with the plugin; the
  Codex installer merges them into `hooks.json` and tells you to approve them
  under `/hooks` (Codex runs no hook before that). `--no-owner-override` skips
  it. Docs: `docs/concepts/owner-override.md`. Needs `python3`.
- The owner-boundary core block carries a short Owner Override rule.


- **All modules are on by default.** impact-map, second-opinion,
  design-reference, and remote-review were off in 2.0.0. Their rules now gate
  themselves (system map only once a repository has several components, second
  opinion only through a call the owner set up, otherwise `unavailable`, remote review asks
  once which device the owner reviews on). Switch modules off with a minus
  prefix: `--modules -remote-review`. Rerunning the installer without
  `--modules` now installs all modules. Decision record:
  `docs/decisions/2026-11-13-all-modules-on-by-default.md`.

- README rewritten for people: what you can hand over, a comparison with
  plain Claude Code and Codex, highlights, both platforms side by side.
  Decision record: `docs/decisions/2026-11-13-readme-for-people.md`.
- New `docs/start/see-it-work.md`: two recorded runs with and without the
  process.
- Module pages name concrete tools: Google Stitch for the design reference,
  the other platform for the second opinion; the memory adapter page lists
  kinds of stores that fit.

## 2.0.0 - 2026-11-04

One shared core, two generated distributions: a Claude Code plugin and a Codex
plugin with agents and a managed `AGENTS.md` block. Decision record:
`docs/decisions/2026-11-04-two-platforms-one-core.md`.

**Breaking: `claude/` moved to `plugins/`. Run
`scripts/install.sh --migrate-from-1x`.** The symlink-based 1.x install and
`--memory` flag are gone.

- New `core/` holds the always-on rules, optional modules (growth,
  concurrency, routines, impact-map, second-opinion, design-reference,
  remote-review), platform notes, and the four roles (critic, implementer,
  qa-runner, researcher).
- New `start-gate` skill and the `hap_gate:` marker line; templates
  `PROJECT_START.md` and `HANDOFF.md`.
- Skills are platform-neutral and live in `plugins/human-agent-process/skills/`.
- `lightrag-local` is now an example adapter under
  `examples/memory-adapter-lightrag/`, not a shipped skill.
- Removed the 1.x global `CLAUDE.md`, Stop hook, and settings example, and the
  duplicated `docs/process/` and `docs/knowledge-work/` copies; docs link to
  the skill references.
- New docs: start, concepts, modules, platforms, why.
- Docs and skills are CC BY 4.0, code is MIT (`REUSE.toml`).

## 1.1.0 — 2026-09-10

The process is memory-agnostic. Decision record:
`docs/decisions/2026-09-10-memory-adapter.md`.

- Process skills, the done contract, and the templates refer to "the memory
  adapter" instead of `lightrag-local`. QA fails when a process skill names
  the reference store or a shipped adapter.
- The global `CLAUDE.md` splits into adapter-independent memory rules and a
  marked *Installed adapter* block. `claude/memory/lightrag.md` is the block
  for the reference adapter.
- `scripts/install.sh --memory lightrag | none | <file>` chooses the adapter;
  `lightrag` stays the default and keeps the 1.0.0 behaviour.
- Adapter contract in `docs/reference/memory-layer.md`.
- The Stop hook wording no longer assumes a particular client.

## 1.0.0 — 2026-09-10

Initial public release. Supersedes `human-agent-dev-process`.

- Two flows on one spine: software development and knowledge work.
- Blast-radius rule for the critic gate (mandatory vs advisory).
- Provenance rules: authoritative sources, resolve-don't-flag, primary sources
  for named parties, length matched to the reference.
- Memory layer (prior art before, capture after) as part of the done contract.
- Five installable skills: `software-dev-process`, `knowledge-work-process`,
  `critic-reviewer`, `qa-engineer`, `lightrag-local`.
- Claude Code setup: global and project `CLAUDE.md` templates, install script.
- Node-only QA harness with CI; no Docker requirement.
