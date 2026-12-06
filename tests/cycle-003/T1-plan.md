# Cycle 003 — T1 test plan

Planned 2026-12-06 04:58 PST by T1 (Group B routine, run woken by the test-dispatch webhook for issue #30, run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47651878642).
Scope: open issues labeled `needs-test`, `agent-test`, `tested-pass` or `tested-fail` with no T3 comment yet = #20–#31, #33, #35, #37 (claims C-002-01 … C-002-15). #2–#18 already carry T3 comments from cycle 002; `run.sh` re-runs their box tests anyway as a regression check. `findings/cycle-003/claims/` is empty (Group A cycle 003 still in progress).

| Claim | Runs on | How | Pass when | Runnable now? |
| --- | --- | --- | --- | --- |
| C-002-01 … C-002-11 | box | `bash tests/cycle-003/run.sh` (calls `bash scripts/run-claim.sh findings/cycle-002/claims/C-002-XX.md`) | exit 0 and the receipt prints the claim's own "Pass means" evidence line | yes |
| C-002-01 … C-002-11 | GitHub Actions | already ran via `needs-test` label / dispatch on 2026-12-06 (issues #20–#30, runs 47651502645 … 47651878642); none carry `needs-test` now, so no re-label | label `tested-pass` and the Actions comment shows RESULT: PASS | yes (receipts exist) |
| C-001-01 … C-001-15 (box ones) | box | same `run.sh` | exit 0 (regression only) | yes |
| C-002-12 | Grok Bot routine (agent-test) | the Group B routine already has the GitHub "issue is assigned" trigger on this repo; unassign/re-assign #31 to HeadHonchoXL and read the routine's last run | a new Group B run starts within about a minute of the `assigned` event | yes, but this run is itself an active Group B run, which may hide or suppress a second run |
| C-002-13 | Grok Build Automations (agent-test) | create an "Issue label changed" = needs-test Automation, label a smoke issue, look for a cloud agent with listAgents | a new cloud agent appears | no: needs a cursor.com sign-in on a Premium-or-higher plan (Ken decision) |
| C-002-14 | Grok Bot app (agent-test) | create a group chat with 2 Bots and send a message | the group is created and accepts a message | no: needs a second Bot; Ken wants few agents, so none is created just for this |
| C-002-15 | Grok Bot app (agent-test) | compare routine run counts after timers are dropped | after 7 days, fewer runs/day than the C-001-16 baseline, every POST matched | no: both routines still keep timers; verdict on/after 2026-12-13 |

Receipts: `tests/cycle-003/receipts/C-XXX-XX.log` for box tests, `receipts/C-002-01-11-actions.md`, `receipts/C-002-12-agent.md` … `receipts/C-002-15-agent.md`.
