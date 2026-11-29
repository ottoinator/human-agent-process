# Decision: goal files, place of change, learning loops

Date: 2026-11-29
Status: accepted

## Context

Release 2.2.0 answers three recurring failures. Goals that outlive a session
lost their state in compaction and handoffs. New components were built beside
existing ones instead of extending them. Self-changing loops were built with
no way to tell whether they helped. A fourth, smaller one: watchers showed
green while the work made no progress.

## Decision

- **Core rules, short.** Goal file and stages, the next stage's kind with
  the model sized to it, a lead that builds through the implementer, parallel
  builds only on disjoint components, the cheaper critic without money or
  statistics risk, progress watchers, and checking the real path after a live
  change go into the core roles and critic text.
- **Place of change** goes into the impact-map module: name the component that
  already does the job, extend it or record why not, in the template field
  `place_decision`.
- **Learning loops** become a module plus a skill, on by default.
  The module carries two sentences; the skill carries the suitability check,
  profile, stages, and verdict vocabulary.
- **Size.** The generated block stays at or under 12288 bytes. The new text
  was paid for by tightening existing sentences, not by raising the limit or
  dropping content.

## Why module and skill, not a core rule

A learning loop is built rarely, and the check needs room: suitability rules,
four stages, a profile, and how to answer "is it working". Put in the always-on
block, that text would be paid for on every task. As a module it acts only
when a self-changing loop comes up, and the skill loads on demand. A short
module line is enough to trigger it.

## Rejected alternatives

- **All of it in core.** Does not fit the size budget and taxes every task for
  a rare situation.
- **Raise the block limit.** Codex stops reading instruction files at a
  combined size; the limit protects the owner's other instructions.
- **Skill only, no module.** Nothing would trigger it before the build, and
  it could not be switched off with `-learning-loop`.
- **A separate place-of-change module.** It is the same question the impact
  map already asks; a second module would split it.

## Consequences

The effect of the learning-loop standard itself is open. No known-answer examples
ship yet; they are to be written before the standard is first changed.
