# Cycle 002 — T1 test plan

Planned 2026-12-06 01:24 PST by T1 (Group B routine, run woken by the test-dispatch webhook for issue #15, run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47632844820).
Scope: every open issue labeled `needs-test`, `agent-test`, `tested-pass` or `tested-fail` with no T3 comment yet = issues #2–#18 (claims C-001-01 … C-001-17). Group A cycle 002 has no claims yet (`findings/cycle-002/claims/` is empty), so this cycle re-verifies the cycle-001 claims and does the two agent-test claims.

| Claim | Runs on | How | Pass when | Runnable now? |
| --- | --- | --- | --- | --- |
| C-001-01 … C-001-13, C-001-15 | box | `bash tests/cycle-002/run.sh` (calls `bash scripts/run-claim.sh findings/cycle-001/claims/C-001-XX.md`) | exit 0 and the receipt prints the claim's own evidence lines (doc sentence, lint OK, version, repo view) | yes |
| same 14 | GitHub Actions | already ran via `needs-test` label on 2026-12-06 (see `tests/cycle-001/receipts/github-actions-runs.tsv`); none carry `needs-test` now, so no re-label this cycle | issue label is `tested-pass` and the Actions comment shows RESULT: PASS | yes (receipts exist) |
| C-001-02 (live half) | Grok Bot routine webhook | the test-dispatch run POSTs to the Group B routine webhook; this run is the proof | a Group B run starts seconds after the Actions run, with the run URL in the payload | yes (this run) |
| C-001-14 | GitHub Actions | the triggering run 47632844820 (workflow_dispatch, issue=15) plus the earlier label run 47632232940 | run success, comment on #15 with RESULT: PASS, label `tested-pass` | yes |
| C-001-16 | Grok Bot app (agent-test) | read the routine list; record Group B's trigger and run history as the baseline | after one week, Group B run count far below a 10-minute poll's 1,008/week | partly: baseline now, verdict needs 7 days of runs |
| C-001-17 | Grok Build Automations (agent-test) | open cursor.com/automations in the box browser, create an automation with GitHub "Issue label changed" on `needs-test` for this repo, add `needs-test` to a smoke issue, see a cloud agent start | a cloud agent starts from the label event | needs a signed-in Grok Build (cursor.com) session in the box browser |

Receipts: `tests/cycle-002/receipts/C-001-XX.log` for box tests, `receipts/C-001-02-live.md`, `receipts/C-001-14-actions.md`, `receipts/C-001-16-agent.md`, `receipts/C-001-17-agent.md`.
