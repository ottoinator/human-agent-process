# Goals and stages

Some goals take days, not one session. A context window is a poor place to
keep them: it gets compacted, the session ends, and the next one starts blind.
So the state lives in a file, and the work is cut into stages.

## The goal file

A goal that outlives one session gets a [goal file](../../templates/GOAL.md):
the goal in one sentence, the success measure (metric, source, threshold,
deadline, and a runnable acceptance check with one case that must pass and one
that must fail), the current state, and a stage log. The file, not the
conversation, carries the truth. Read it first after every compaction and at
the start of every stage.

## Stages and handoff

A stage is one bounded piece of work: plan, build, review, measure. Each stage
ends with a [handoff](../../templates/HANDOFF.md): goal, state, open items,
next step, the path of the goal file, and the kind of the next stage. The next
stage continues in a **fresh session**. The trigger is the change of work
package itself, not how full the context is.

## Model sized to the stage

The handoff names the next stage's kind, because the kind decides the model.
Planning, verdicts, hard bugs, money, and statistics take the strongest model.
Building takes a cheaper one. Watching is a script, not a model. A critic
without money or statistics risk may run cheaper too. See
[roles and cost](roles-and-cost.md).

## One critic pass per goal

Stages do not each get their own critic. The critic reviews the plan before the
first build step and the result before the goal is reported done. A stage with
money or statistics risk gets its own, with the full setting
([critic and evidence](critic-and-evidence.md)).

## The lead builds through the implementer

A lead that steers a multi-step goal keeps its own context small. It does not
write non-trivial code itself; it hands the build to the `implementer` with a
write scope, a verification command, and a turn budget, and reads the report.

## One build stream per component

Parallel builds are safe only on disjoint components. A second request for a
component that is already in build queues behind it, in an order the lead
sets. This is the process-level form of one writer per checkout, and it is
what the [impact map](../modules/impact-map.md) names the component for. Story:
[six paths to the same data](../why/built-beside.md).

## Done

A goal is done when every `done_when` has evidence, not when the last stage
ran. The acceptance check is run by the lead, and what is reported is the
number of valid results, not the number of runs
([critic and evidence](critic-and-evidence.md)).
