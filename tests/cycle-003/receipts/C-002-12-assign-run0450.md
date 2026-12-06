# C-002-12 addendum — assignment events vs Group B runs (Group B run started 2026-12-06 04:50:34 PST)

Raw issue #31 event log (`gh api repos/HeadHonchoXL/grok-research-program/issues/31/events`, times UTC):
- 12:52:28Z assigned HeadHonchoXL
- 12:55:43Z unassigned / 12:55:44Z assigned
- 12:55:51Z unassigned / 12:55:57Z assigned
- 12:56:28Z unassigned / 12:56:33Z assigned
- 12:56:38Z unassigned / 12:56:43Z assigned
(My own `gh issue edit 31 --add-assignee HeadHonchoXL` at 12:53:04Z was a no-op: already assigned, so no event.)

Group B lastRun from ListRoutines, polled every 15–20 s:
- 12:53:27Z → 12:54:27Z: running, 4:51:07 AM PST (12:51:07Z)
- 12:54:47Z → 12:57:29Z: running, 4:54:38 AM PST (12:54:38Z) — unchanged through the last poll

Other wake sources in the window (`gh run list`): test-dispatch workflow_dispatch run 47651878642 created 12:54:29Z (ISSUE 30, has GROKBOT_WEBHOOK_URL) → explains the 12:54:38Z run (9 s later). test-dispatch `issues` runs 47652048189 / 47652050341 at 12:56:21Z were skipped (no POST).

Reading: five assignment events on #31 (plus #35 at 12:55:56Z per the other run's receipt). The only new run is explained by a webhook POST. The four assignments at 12:55:44–12:56:43Z got no run within 45–105 s. Overlap isn't the reason: the routine did start new runs while others were running (12:50:34, 12:51:07, 12:54:38).
Verdict: FAIL — the GitHub issue-assigned listener does not wake the Group B routine on this repo as configured.
