---
id: growth
title: Growth contract
kind: module
default: on
---
## Module: growth contract

Before building any persistent writer (file, directory, table, log, bundle, inbox), state: what triggers a write, size per write/day/month, an upper bound or retention, and the alarm path. Write only on a real content change: no clocks, heartbeats, or drifting values in the content identity. Deduplicate content-addressed output; no full copy per revision. Measure real growth 24 hours and 7 days after go-live; a deviation is a finding.
