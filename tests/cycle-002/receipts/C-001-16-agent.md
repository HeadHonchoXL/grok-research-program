# C-001-16 agent-test receipt (baseline, 2026-12-06 01:25 PST)

Read with the Grok Bot routine list this run:
- "Group B test cycle": trigger "Every 2 hours (may run up to 15 min early or 15 min late) or when a webhook fires". Last run: running, 12/6/2026 1:23:27 AM PST (this run, webhook-started).
- "Group A research cycle": trigger "Every 6 hours around :30 America/Los_Angeles … or when a webhook fires". Last run: none yet.

What this means for the claim:
- Neither routine is a pure 10-minute poller, and both still keep a timer as well as the webhook, so this is a hybrid setup. The timer alone gives Group B at most 12 runs/day (84/week) and Group A 4/day (28/week), before webhook runs.
- Compare: a 10-minute poll = 144/day = 1,008/week.
- Verdict: PENDING. Needs 7 days of real run counts (timer + webhook) to compare. Started 2026-12-06; next check on or after 2026-12-13.
