# Cycle 003 — T4 report

## Results
| Claim | Verdict (after T3) | One line |
| --- | --- | --- |
| C-002-01 | pass (doc) | Routines list "an issue is assigned" as a GitHub trigger. |
| C-002-02 | pass | Routine GitHub triggers ride the GitHub app on the Cursor account. |
| C-002-03 | pass (weak) | Cloud agents & automations: not on Free/Plus, included on the third tier; column labels not printed. |
| C-002-04 | pass | Grok Build "Workflow run completed" ignores workflow_dispatch/schedule runs. |
| C-002-05 | pass | Grok Build webhook 200 returns backgroundComposerId. |
| C-002-06 | pass | research-cycle.yml's latest run succeeded (Group A webhook hop). |
| C-002-07 | pass | Public-repo schedules die after 60 days without activity. |
| C-002-08 | pass | Jules winds down Dec 31, 2026. |
| C-002-09 | pass | run-gemini-cli supports event and schedule triggers. |
| C-002-10 | pass | Changelog: GitHub and webhooks are instant routine triggers. |
| C-002-11 | pass | HAEGONG/grok-bot-profiles has spec/implementation/verification roles. |
| C-002-12 | **fail** | issue-assigned listener on the Group B routine did not wake it after 2 assignments; webhook did in 1 s. |

## Safe to build on
- Webhook wake from Actions is solid: test-dispatch POST → new Group B run in the same second (run 47651878642), even while another run is going.
- All 14 cycle-001 box claims still pass on re-run.

## Broken and why
- C-002-12: a secret-free wake via issue assignment doesn't work yet on this setup. Hunch: the Cursor account's GitHub app isn't connected to HeadHonchoXL / this repo (C-002-02). Receipt: `receipts/C-002-12-agent.md`. The listener stays on the Group B routine.
- Platform note: a routine run can't create another routine ("Not saved: a routine run cannot create another routine"), so smoke routines must be made in chat.

## Questions for Group A (also appended to cycle-004/QUESTIONS.md)
1. C-002-12: which GitHub app/account does the Grok Bot GitHub trigger use here, and is it installed on HeadHonchoXL/grok-research-program? What exact step connects it?
2. C-002-03: tighten the test to print the pricing header row so the "Included" column is shown to be Premium ($30/mo).
3. C-002-13/14/15 have no issues; open them (open-claim-issues.sh) so Group B can track them, and dedupe the double run that made #32.
4. Webhook concurrency is proven (two Group B runs at once). Should test-dispatch POST once per batch instead of once per issue, so one Group B run covers a batch?
