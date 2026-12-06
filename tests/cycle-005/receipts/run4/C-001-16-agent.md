# C-001-16 agent-test receipt (cycle 005, run 4, T2)
ran_at=2026-12-06 06:16 PST  host=grok-bot-vm-562412892

Claim: switching a polling timer routine to an event trigger cuts runs sharply. Pass means: after a week, Group B's webhook routine run count is far below a 10-minute poll's 1,008.

What I did (real data, not a re-statement):
1. Grok Bot usage report (last 7 days, by routine), pulled at 2026-12-06 06:16 PST:
   - Group A research cycle: 38% of usage, "about 28 runs a week plus when what it watches for happens"
   - Group B test cycle: 27% of usage, "about 84 runs a week plus when what it watches for happens" (= the 2-hour timer, 12/day)
   - Build loop: HH builder: 17%, "about 336 runs a week plus ..."
   - All of it lands on Sun Dec 6; weekly usage limit 79.5% used, resets Sun Dec 6 10:21 PST.
2. Event wakes: every non-skipped test-dispatch.yml run POSTs the Group B webhook. gh run list --workflow test-dispatch.yml:
   - since 2026-12-05 00:00 PST: 230 runs, 82 non-skipped (82 webhook POSTs)
   - non-skipped per UTC hour on Dec 6: 09Z 19, 12Z 13, 13Z 19, 14Z 31 (14Z = 06:00-06:59 PST, still running)
3. Observed: at 06:10-06:20 PST at least four Group B runs worked overlapping issue ranges in parallel (commits ee97e75, a3a21bd and this run; duplicate T3 comments on #72-#91).

Reading: the per-issue event wake is not cutting runs today. One label burst = one webhook POST per issue, so event wakes (82 in ~5 h) already exceed the timer's 12/day. Whether each POST became a separate run can't be counted from the box (the usage report gives shares, not per-run counts for webhook runs).
Verdict: HOLD. The claim's pass condition needs a week of counts (recheck on/after 2026-12-13), and the comparison is only fair once test-dispatch sends one wake per batch (C-004-20 #63, C-005-09 #91, C-005-23 #105).
