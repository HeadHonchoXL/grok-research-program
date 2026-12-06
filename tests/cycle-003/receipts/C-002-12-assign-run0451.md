# C-002-12 corroborating receipt (Group B run woken 04:50:59 PST by test-dispatch webhook for issue #28)

- 04:53:24 PST: `gh issue edit 31 --add-assignee HeadHonchoXL`. Next Group B run appeared at 04:54:38 PST, which matches test-dispatch run 47651878642 (workflow_dispatch for #30, webhook POST ~12:54:38Z), so not attributable to the assignment.
- 04:56:13 PST: unassigned, waited 20 s, re-assigned #31. Polled listRoutines every 10 s until 04:58:38 PST: lastRun stayed "running, 4:54:38 AM PST" on all 14 polls. Actions runs in that window: only 2 `issues` events (12:56:21Z, 12:56:22Z, the assignment events themselves, skipped by test-dispatch).
- UpdateRoutine get group-b-test-cycle at 04:55 PST: trigger group has only cron + webhook listeners; listRoutines summary still says "or when an issue is assigned in HeadHonchoXL/grok-research-program".
- Assignment removed after the test.

Verdict: FAIL (agrees with T3 addendum). Assigning an issue did not wake the routine within ~2.5 min.
