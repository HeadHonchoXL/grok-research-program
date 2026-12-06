# Cycle 003 — T1 test plan

Planned 2026-12-06 by T1 (Group B routine, Head Honcho), woken by test-dispatch webhook for #26 (C-002-07, tested-pass, run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47651538731).
Scope: open claim issues with no T3 comment yet: #20–#32 (cycle-002 claims C-002-01…C-002-12, #32 is a duplicate of #30). Box regression re-run of every cycle-001/002 claim with a test block is included.

| Claim | Issue | Runs on | How | Pass when | Runnable now? |
| --- | --- | --- | --- | --- | --- |
| C-002-01 | #20 | box + github | `bash scripts/run-claim.sh findings/cycle-002/claims/C-002-01.md`; Actions comment on issue | exit 0 and match line names "an issue is assigned" as a routine trigger | yes |
| C-002-02 | #21 | box + github | same, C-002-02 | match line says GitHub triggers use apps connected to the Cursor account | yes |
| C-002-03 | #22 | box + github | same, C-002-03 | pricing row "Cloud agents & automations" reads Not included / Not included / Included | yes |
| C-002-04 | #23 | box + github | same, C-002-04 | doc says workflow_dispatch / schedule runs don't match | yes |
| C-002-05 | #24 | box + github | same, C-002-05 | doc says 200 response includes backgroundComposerId | yes |
| C-002-06 | #25 | box + github | same, C-002-06 | latest research-cycle run concluded success | yes |
| C-002-07 | #26 | box + github | same, C-002-07 | GitHub doc sentence on 60 days without activity in public repos | yes |
| C-002-08 | #27 | box + github | same, C-002-08 | "Jules will wind down on December 31, 2026" | yes |
| C-002-09 | #28 | box + github | same, C-002-09 | README names event and schedule triggers | yes |
| C-002-10 | #29 | box + github | same, C-002-10 | changelog lists GitHub and webhooks as instant triggers | yes |
| C-002-11 | #30, #32 | box + github | same, C-002-11 | repo description contains "verification roles" | yes |
| C-002-12 | #31 | grokbot (agent) | add GitHub `issue-assigned` listener to a routine, assign #31, watch routine lastRun for a new run; control with a webhook POST | a new routine run starts within ~1 min of the assignment | yes (with UpdateRoutine on the Group B routine) |
| C-002-13 | none | grokbot / cursor.com | needs cursor.com sign-in in box browser (same block as C-001-17) | — | no: no issue opened, needs sign-in |
| C-002-14 | none | grokbot UI | needs a person in the Grok Bot app (New group chat) | — | no: no issue opened, needs app UI |
| C-002-15 | none | grokbot | 7 days of run records after webhook-only switch | — | no: no issue opened, needs 7 days |

Receipts: `tests/cycle-003/receipts/C-*.log` (box), Actions run URLs in `results.tsv`, `receipts/C-002-12-agent.md` (agent).
