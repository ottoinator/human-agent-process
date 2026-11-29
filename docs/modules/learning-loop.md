# Module: learning loop

**Default: on.** Switch it off with `--modules -learning-loop`.

It acts when something is built that changes its own behaviour or parameters
from its results: self-improvement, self-healing, an optimizer. Before the
build, the `learning-loop` skill checks suitability and writes a profile
(metric with source and baseline, test bench or guard check, trial, verdict
date, stop rule, way back). Without a metric, a verdict date within weeks, or
a way back, nothing is built. Without a test bench on past data or a pass/fail
guard check, the loop may only measure and propose. The order is fixed:
measure, propose, test, act.

**Cost:** one profile per loop and one re-measurement on the verdict date.
Leave it off if you build nothing that changes itself.

This standard is new; its own effect verdict is still open.

Concept: [learning loops](../concepts/learning-loops.md).
Rule text: `core/policy/modules/learning-loop.md`.
