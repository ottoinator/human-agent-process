# Running, but not getting anywhere

**What happened.** A long-running background process had a watcher that
checked its heartbeat and the age of its last cycle. All green. Overnight the
backlog grew by about a fifth, and the owner noticed before the watcher did.
After a fix, the backlog shrank, but the work went to the easiest items, not
to the ones that mattered for the goal.

**Why it slipped through.** The watcher measured liveness: the process was
alive and cycling. Nothing measured progress toward the goal or what was
actually in the backlog, and nobody checked the real path after the change.

**The rule.** A watcher measures progress toward the goal and the content of
the backlog, not only that something runs. After a live change, check the real
path at once. See [critic and evidence](../concepts/critic-and-evidence.md).
