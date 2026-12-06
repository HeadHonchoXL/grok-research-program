# C-004-17 addendum — live assignment check (Group B run woken 2026-12-06 05:52:29 PST by test-dispatch for #47)

- Group B routine trigger, read with ListRoutines at 05:55 PST: "Every 2 hours (may run up to 15 min early or 15 min late) or when a webhook fires or when an issue is assigned in HeadHonchoXL/grok-research-program" — so the issue-assigned listener is already on the routine.
- Clean test: `gh issue edit 63 --add-assignee HeadHonchoXL` → GitHub event `assigned` at 2026-12-06T13:57:51Z (05:57:51 PST).
- Group B lastRun before: running, 5:57:29 AM PST. Polled every 5 s for 90 s, then again at 14:00:33Z (2 min 42 s after the assignment): still 5:57:29 AM PST. No new run.
- Caveat: a Group B run (5:57:29) was already active, so the claim's "no Group B run active" condition wasn't met. Earlier assignments on #60 (13:54:05Z, 13:54:30Z, by another run) were followed by runs at 13:55:06Z/13:55:15Z, but build-ci/test-dispatch webhook POSTs were firing in the same minutes, so those can't be credited to the assignment.
- Whether the Cursor GitHub App is installed on the repo wasn't checkable here (`gh api user/installations` → 403, needs a GitHub App token).

Reading: same result as C-002-12 — an assignment did not wake Group B within ~2.5 min. Verdict stays HOLD (precondition: app install unverified, needs Ken's chat / grok.com/dashboard/integrations). #63 left assigned to HeadHonchoXL as the event receipt.
