# C-002-12 agent-test receipt (2026-12-06 04:58 PST)

Routine "Group B test cycle" trigger, read with UpdateRoutine get this run:
`{"type":"github","repo":"HeadHonchoXL/grok-research-program","events":["issue-assigned"]}` (alongside the 2-hour cron and the webhook).

Steps (gh as HeadHonchoXL):
- 04:55:42 PST: #31 was already assigned to HeadHonchoXL (assigned 12:52:28Z, before this run).
- 04:55:43–04:55:57 PST: unassign → assign → unassign → assign.

Issue #31 events (gh api .../issues/31/events):
```
2026-12-06T12:52:28Z assigned HeadHonchoXL
2026-12-06T12:55:43Z unassigned HeadHonchoXL
2026-12-06T12:55:44Z assigned HeadHonchoXL
2026-12-06T12:55:51Z unassigned HeadHonchoXL
2026-12-06T12:55:57Z assigned HeadHonchoXL
```

Group B last run, read with ListRoutines:
- 2026-12-06T12:57:18Z: {"status":"running","at":"12/6/2026, 4:54:38 AM PST"} (this webhook-started run)
- 2026-12-06T12:58:05Z: same, no newer run.

Result: no new Group B run showed up within ~2 minutes of either assigned event. Caveat: this run was active the whole time, and the routine list only shows the latest run, so an overlapping run may have been suppressed, queued, or hidden. The 12:52:28Z assignment (before this run started) also shows no run of its own between 4:52 and 4:54 PST, but it's unknown whether the trigger was saved before that event.
T2 exit-code verdict: none (agent test). Raw outcome: no run observed.
