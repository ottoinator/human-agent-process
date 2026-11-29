# Six paths to the same data

**What happened.** Over about eleven days, six requests came in for one
data-collection system. Each time the new job or service was built beside the
existing ones, because "the old logic stays, only an extra path". The result:
seven jobs fetching from the same source, three locks colliding on every
measured day, several stores for the same progress state, and a growing
invisible queue. A later cleanup reused the old parts unchanged and inherited
their slowness.

**Why it slipped through.** Every addition was small and passed its own
checks. Nobody asked which component already did this job, and several builds
touched the same area at once.

**The rule.** Before adding a component, name the one that already does the
job; extend it, or record why not. One build stream per component; further
requests queue behind it. See [impact-map module](../modules/impact-map.md)
and [goals and stages](../concepts/goals-and-stages.md).
