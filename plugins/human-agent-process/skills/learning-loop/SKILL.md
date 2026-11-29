---
name: learning-loop
description: Use before building anything that changes its own behaviour or parameters from its results (self-learning, self-improvement, self-healing, optimizer, "should improve itself"), and when asked "is the learning working?". Runs a suitability check, writes the profile, and fixes the order measure, propose, test, act.
license: CC-BY-4.0
---

# Learning Loop: suitability first, then build

A learning loop is anything that changes something itself from results, or
proposes such changes. This skill decides whether one may be built and how far
it may act. This standard is new; its own effect verdict is still open.

## Do not build when

- There is no number with source and baseline, no verdict date (six weeks at
  most), or no way back: `do not build`.
- The measurement is unreliable (hand counting, a metric that changed
  definition), there is no test bench on past data, fewer than about 20
  independent cases exist (rule of thumb), the expected effect is below the smallest effect the
  measurement can detect, or there is no stop rule: `measure and propose only`.
- Real money or an outbound action is involved: stage 2 at most; the owner
  decides anything beyond.
- Several self-acting loops already run without proven effect: do not add
  another until one has a verdict. Measuring and proposing stay free.

## Stages

1. **Measure**: record the metric, nothing else changes.
2. **Propose**: the loop writes proposals; a human or the lead applies them.
3. **Test**: the proposal runs against past data (test bench) or, where no
   bench exists, passes a pass/fail guard check (one command that must succeed
   on good input and fail on bad input). Without either, stop at stage 2.
4. **Act**: the loop applies changes itself, with the way back proven to work.

Real use of stage 4 is an owner decision.

## Five steps

1. **Write the profile** (`templates/LEARNING_LOOP.md`): metric with source and
   baseline; test bench or guard (cases, noise); trial (cost, reversible, what
   it may touch); re-measurement (who, verdict date, stop rule); wanted stage
   (1 to 4). A baseline, target, or direction set by hand needs its source.
2. **Check suitability** with the rules above: `suitable`, `measure and propose
   only`, or `do not build`. Put the result in the project start record.
3. **Run the fixed order**: measure, then propose, then test, then act. Each
   step needs the evidence of the one before; a missing proof blocks the next
   step. The order never starts a paid run or edits the core by itself.
4. **Register the loop** in one list the owner can see, so no loop runs unseen.
5. **Re-measure on the verdict date.** If the metric did not move beyond the
   smallest detectable effect: roll back.

## "Is the learning working?"

Answer per loop with one of: `effect shown`, `open`, `no effect shown`.

- `effect shown` is before-and-after without a control group; say so.
- The smallest detectable effect applies to a comparison on the same cases; a
  before-and-after with an estimated baseline needs roughly 1.6 times more
  (rule of thumb).
- `open` does not mean "does not work". With an unreliable measurement even a
  passed verdict does not count.
- A loop that already runs under owner approval keeps running until the owner
  decides; the standard never switches it off.

## Check the standard itself

No known-answer examples ship yet. Before changing this standard, write two
example profiles (one loop that must pass, one that must fail) and re-run them
on every later change; never edit the expected answers afterwards.
