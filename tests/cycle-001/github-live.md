# Cycle 001 — live GitHub run (HeadHonchoXL/grok-research-program)

Repo: https://github.com/HeadHonchoXL/grok-research-program (public). Launched 2026-12-06 ~01:16 AM PST (09:16 UTC) by `bash scripts/bootstrap.sh`; no script fixes were needed.

## Workflows, each run once by hand with `gh workflow run` (workflow_dispatch)
| Workflow | Conclusion | Run |
| --- | --- | --- |
| test-dispatch (issue=15, the C-001-14 claim) | success | https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47632346018 |
| research-cycle | success | https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47632349511 |
| daily-summary | success | https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47632353152 |
Also from bootstrap: research-cycle https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47632254699 (success), daily-summary https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47632251249 (success; committed `summaries/2026-12-06.md`).

## C-001-14: PASS (label → Actions → tested-pass), live
Issue #15 got `needs-test` from the box's `gh` login at 09:16 UTC. test-dispatch fired on the `issues: labeled` event, ran the claim's block on the runner, commented the result, and swapped the label to `tested-pass`:
- Run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47632232940 (success) — comment on https://github.com/HeadHonchoXL/grok-research-program/issues/15: "running on GitHub Actions: Linux runner, repo HeadHonchoXL/grok-research-program … event issues / RESULT: PASS".
- Same path on a fresh smoke issue (#19, closed): label added → run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47632431079 (success) → `tested-pass`.
- Every other label event (`claim`, `agent-test`, `tested-*`) produced a *skipped* run, as designed (the job's `if` only accepts `needs-test`). 21 skipped, 16 success at the time of writing.

## Other results
- All 14 box-testable claims with `needs-test` ran on GitHub and ended `tested-pass`, except C-001-11 (see below). Per-issue labels: `receipts/github-issue-labels.txt`; every run: `receipts/github-actions-runs.tsv`.
- C-001-11 first ran as written (`gh auth status`) and FAILED on the runner (run 47632217374: "Logged in to github.com account github-actions[bot] … gh: Resource not accessible by integration (HTTP 403)"), exactly the false fail T3 predicted. Claim rewritten to `gh repo view HeadHonchoXL/grok-research-program` (works with a login or a workflow token), issue #12 re-labeled `needs-test`: run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47632426278 → `tested-pass`. Also passes on the box.
- C-001-16 and C-001-17 (`agent-test`) have no Actions run by design; they stay open for Group B.

## Not run (untested)
- research-cycle's "open the next cycle" branch on GitHub: cycle 002 is `Status: in-progress`, so both runs took the "ping" branch (comment on issue #1). The open branch was only simulated locally (`receipts/workflow-sim.log`).
- The `GROKBOT_WEBHOOK_*` webhook step: skipped, no secrets set (needs a routine webhook URL from Head Honcho's side).
- C-001-02 live webhook POST, C-001-16, C-001-17.
