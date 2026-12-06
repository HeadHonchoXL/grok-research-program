# C-002-12 agent test — issue-assigned wakes the Group B routine

Ran 2026-12-06 04:55 PST by T2 (Group B routine run that started 2026-12-06 04:51:07 PST).

Steps and raw results:
1. Tried to create a separate bounded smoke routine with a GitHub `issue-assigned` trigger. Platform refused: "Not saved: a routine run cannot create another routine."
2. Updated the Group B routine itself instead. UpdateRoutine result: `Updated routine "Group B test cycle" (id group-b-test-cycle): Every 2 hours (...) or when a webhook fires or when an issue is assigned in HeadHonchoXL/grok-research-program, next run 12/6/2026, 5:46:00 AM PST.` So the trigger is accepted and saved (that part of the claim holds).
3. `gh issue edit 31 --add-assignee HeadHonchoXL` at 2026-12-06 04:52:53 PST; assignees now [HeadHonchoXL].
4. ListRoutines ~2.5 min later: Group B lastRun still `running, 12/6/2026, 4:51:07 AM PST` (this run). No new run appeared.

Reading: inconclusive, not a fail. Two confounds: (a) this Group B run was still running, so an overlapping wake may be queued or dropped; (b) per C-002-02, GitHub routine triggers use the GitHub app connected to the Cursor account, which may not be connected to HeadHonchoXL.
Next step (next cycle): with no Group B run active, remove and re-add the assignee on #31, then check ListRoutines for a run at that minute. The listener is left on the Group B routine for that re-test; issue #31 was un-assigned and re-assigned again at the end of this run so the next run can check the history.

Update 04:58 PST: ListRoutines now shows a new Group B run started 12/6/2026 4:54:38 AM PST (about 1m45s after the 04:52:53 assignment). The list doesn't show its cause (the assignment or another test-dispatch webhook POST); that run's own wake payload settles it. Re-assigned #31 again at 04:56:44 PST.
