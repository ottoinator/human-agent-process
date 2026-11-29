# Learning loops

## What counts

A learning loop is anything that changes something by itself from its own
results, or proposes such changes: self-improvement, self-healing, an
optimizer, a "should get better over time" feature. The risk is not the code.
It is that the loop runs for weeks, nobody can tell whether it helps, and
nobody can tell it apart from noise.

## Suitability first

Before building one, the lead runs the
[`learning-loop` skill](../../plugins/human-agent-process/skills/learning-loop/SKILL.md)
and writes a [profile](../../templates/LEARNING_LOOP.md): metric with source
and baseline, a test bench on past data or a pass/fail guard check, the trial
(cost, reversible, what it may touch), re-measurement (who, verdict date, stop
rule), the way back, and the wanted stage. The result is one of three:

- `suitable`
- `measure and propose only`
- `do not build`

No metric, no verdict date within weeks, or no way back means do not build.
Without a test bench or a guard check, the loop may measure and propose only.

## The four stages

1. **Measure**: record the metric, change nothing.
2. **Propose**: the loop writes proposals; a person or the lead applies them.
3. **Test**: a proposal runs against past data, or passes a guard check that
   succeeds on good input and fails on bad input.
4. **Act**: the loop applies changes itself, with a proven way back. Real use
   of this stage is an owner decision.

Each stage needs the evidence of the one before. Real money or an outbound
action caps the loop at stage 2 unless the owner decides otherwise.

## "Is the learning working?"

The answer is per loop: `effect shown`, `open`, or `no effect shown`. A
before-and-after without a control group says so. `open` does not mean "does
not work". If the metric did not move beyond the smallest detectable effect on
the verdict date, the change is rolled back.

This standard is new; its own effect verdict is still open.

Module: [learning-loop](../modules/learning-loop.md).
