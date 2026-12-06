# Cycle 006 — T1 test plan

Planned 2026-12-06 06:25 PST from open issues #112–#123 (needs-test / agent-test) and findings/cycle-006/claims/. Box tests: `bash tests/cycle-006/run.sh` (runs `scripts/run-claim.sh` on every "Testable here: yes" claim). GitHub tests: test-dispatch.yml on each issue (already fired, runs in issue comments).

| Claim | Issue | Runs on | How | Pass when | Runnable now? |
| --- | --- | --- | --- | --- | --- |
| C-006-01 | #112 | box + github | run-claim.sh | exit 0; both automations-page sentences found | yes |
| C-006-02 | #113 | box + github | run-claim.sh | exit 0; billing sentence + Premium-and-higher sentence found | yes |
| C-006-03 | #114 | box + github | run-claim.sh | exit 0; client_payload + 100-char sentences found | yes |
| C-006-04 | #115 | box + github | run-claim.sh (local 429-then-200 server) | retry: exit 0, 2 requests; no retry: exit 22 | yes |
| C-006-05 | #116 | box + github | run-claim.sh | all 3 workflows show bare curl, status ignored (pass = bug still present) | yes |
| C-006-06 | #117 | box + github | run-claim.sh (gh run list --event schedule) | ≥1 scheduled run, each ≥10 min late | yes |
| C-006-07 | #118 | box + github | run-claim.sh | "add two to six Bots" + "New group chat" found | yes |
| C-006-08 | #119 | box + github | run-claim.sh | usage sentence + async message sentence found | yes |
| C-006-09 | #120 | box + github | run-claim.sh; T3 also greps the page for any plan name | sentence + --cursor-events found, no plan named | yes |
| C-006-10 | #121 | Grok Bot box browser | open cursor.com/automations, create a needs-test "Issue label changed" automation, add label, see a run | automation shows a run within 5 min | needs a cursor.com sign-in on a Premium+ account |
| C-006-11 | #122 | box + github | run-claim.sh | changelog + routine-triggers sentences found | yes |
| C-006-12 | #123 | box + github | run-claim.sh | "keep working as written" on an official page (expected FAIL) | yes |
| C-006-20..23 | (no issue yet) | box | run-claim.sh | per claim file | yes (run, not verified until issues exist) |
| C-006-24, -25 | (no issue yet) | Grok Bot UI | per claim file | per claim file | needs Vault login / second account |
| C-006-26 | (no issue yet) | github-live | per claim file | ≤2 wake-group-b runs per burst | needs wake-group-b.yml built |

## Second claim set (#124–#130, appeared during this cycle)
| Claim | Issue | Runs on | How | Pass when | Runnable now? |
| --- | --- | --- | --- | --- | --- |
| C-006-20 | #124 | box + Actions | run-claim.sh C-006-20 | 1.7.0 routine-saved-login line + Vault fallback line, no "unshared" on Vault page | yes |
| C-006-21 | #125 | box + Actions | run-claim.sh C-006-21 | 30-minute routine card sentence + Secure Form sentence | yes |
| C-006-22 | #126 | box + Actions | run-claim.sh C-006-22 | Duplicate/public-link/template sentences | yes |
| C-006-23 | #127 | box + Actions | run-claim.sh C-006-23 | concurrency replace-pending + workflow_run three-level limit | yes |
| C-006-24 | #128 | Grok Bot routine run + box browser | a routine run opens grok.com/dashboard/integrations with a Vault-saved login | signed-in page, no Secure Form/sign-in card | no — no login saved in Vault yet (Ken step) |
| C-006-25 | #129 | two Grok Bot accounts | publish/add a template of a throwaway Bot with one paused routine | new Bot has no routines | no — needs a second account |
| C-006-26 | #130 | GitHub live | after wake-group-b.yml exists, a needs-test burst gives ≤2 completed wake runs | ≤2 completed runs | no — wake-group-b.yml not built yet |

Planned: 19. Runnable now: 15 (box + Actions). Not runnable: C-006-10, C-006-24, C-006-25, C-006-26.

## Run wh112 addendum (2026-12-06 06:25 PST) — claims added by Group A pass 2 (#124–#130)

| Claim | Issue | Runs on | How | Pass when | Receipt must contain | Runnable now? |
| --- | --- | --- | --- | --- | --- | --- |
| C-006-20 | #124 | box + Actions | run-claim.sh C-006-20 | 1.7.0 saved-login sentence + Vault Secure-Form sentence, no "unshared" on Vault page | 2 found + 1 absent line | yes |
| C-006-21 | #125 | box + Actions | run-claim.sh C-006-21 | 30-minute card sentence + Secure Form sentence | 2 found lines | yes |
| C-006-22 | #126 | box + Actions | run-claim.sh C-006-22 | Duplicate/public-link/template sentences | 3 found lines | yes |
| C-006-23 | #127 | box + Actions | run-claim.sh C-006-23 | replace-pending + three-level workflow_run sentences | 2 found lines | yes |
| C-006-24 | #128 | Grok Bot routine + box browser | agent: routine run with Vault login opens grok.com/dashboard/integrations | signed-in page, no Secure Form | routine run transcript | no — needs Ken's Vault login + routine run |
| C-006-25 | #129 | Grok Bot app | agent: publish template of Bot with 1 paused routine, add on 2nd account | new Bot has no routines | View details / routine list | no — needs app UI + 2nd account |
| C-006-26 | #130 | GitHub Actions | gh run list --workflow wake-group-b.yml after a burst | ≤2 completed runs | run list | no — wake-group-b.yml not built |

Also re-run on the box for #112–#123 (all 11 box-testable claims) into receipts/t2-run-112/.
Planned this run: 19 (#112–#130). Runnable now: 15. Not runnable: C-006-10, -24, -25, -26.
