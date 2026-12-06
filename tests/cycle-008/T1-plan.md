# Cycle 008 — T1 test plan (webhook run: build-ci https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47688583162, sha 41f149b)

Wake: build-ci posted result=fail only because the run was dispatched with force_fail=true; all five checks (validate, cycle003, dupkeys, run_all, hn_fixture) were pass. Scope: every open labeled claim issue with no T3 comment (#161-#175).

| Claim | Issue | Runs on | How | Pass when | Runnable now? |
| --- | --- | --- | --- | --- | --- |
| C-008-60 | #161 | box + github | `bash scripts/run-claim.sh tests/cycle-008/claims-from-issues/issue-161.md` (box, tests/cycle-008/run-wh-build-ci-47688583162.sh) and test-dispatch Actions run | exit 0 with the found/absent lines the claim's Pass means names | yes |
| C-008-61 | #162 | box + github | `bash scripts/run-claim.sh tests/cycle-008/claims-from-issues/issue-162.md` (box, tests/cycle-008/run-wh-build-ci-47688583162.sh) and test-dispatch Actions run | exit 0 with the found/absent lines the claim's Pass means names | yes |
| C-008-62 | #163 | box + github | `bash scripts/run-claim.sh tests/cycle-008/claims-from-issues/issue-163.md` (box, tests/cycle-008/run-wh-build-ci-47688583162.sh) and test-dispatch Actions run | exit 0 with the found/absent lines the claim's Pass means names | yes |
| C-008-63 | #164 | box + github | `bash scripts/run-claim.sh tests/cycle-008/claims-from-issues/issue-164.md` (box, tests/cycle-008/run-wh-build-ci-47688583162.sh) and test-dispatch Actions run | exit 0 with the found/absent lines the claim's Pass means names | yes |
| C-008-64 | #165 | box + github | `bash scripts/run-claim.sh tests/cycle-008/claims-from-issues/issue-165.md` (box, tests/cycle-008/run-wh-build-ci-47688583162.sh) and test-dispatch Actions run | exit 0 with the found/absent lines the claim's Pass means names | yes |
| C-008-65 | #166 | box + github | `bash scripts/run-claim.sh tests/cycle-008/claims-from-issues/issue-166.md` (box, tests/cycle-008/run-wh-build-ci-47688583162.sh) and test-dispatch Actions run | exit 0 with the found/absent lines the claim's Pass means names | yes |
| C-008-66 | #167 | box + github | `bash scripts/run-claim.sh tests/cycle-008/claims-from-issues/issue-167.md` (box, tests/cycle-008/run-wh-build-ci-47688583162.sh) and test-dispatch Actions run | exit 0 with the found/absent lines the claim's Pass means names | yes |
| C-008-67 | #168 | box + github | `bash scripts/run-claim.sh tests/cycle-008/claims-from-issues/issue-168.md` (box, tests/cycle-008/run-wh-build-ci-47688583162.sh) and test-dispatch Actions run | exit 0 with the found/absent lines the claim's Pass means names | yes |
| C-008-68 | #169 | box + github | `bash scripts/run-claim.sh tests/cycle-008/claims-from-issues/issue-169.md` (box, tests/cycle-008/run-wh-build-ci-47688583162.sh) and test-dispatch Actions run | exit 0 with the found/absent lines the claim's Pass means names | yes |
| C-008-69 | #170 | box + github | `bash scripts/run-claim.sh tests/cycle-008/claims-from-issues/issue-170.md` (box, tests/cycle-008/run-wh-build-ci-47688583162.sh) and test-dispatch Actions run | exit 0 with the found/absent lines the claim's Pass means names | yes |
| C-008-70 | #171 | box + github | `bash scripts/run-claim.sh tests/cycle-008/claims-from-issues/issue-171.md` (box, tests/cycle-008/run-wh-build-ci-47688583162.sh) and test-dispatch Actions run | exit 0 with the found/absent lines the claim's Pass means names | yes |
| C-008-71 | #172 | box + github | `bash scripts/run-claim.sh tests/cycle-008/claims-from-issues/issue-172.md` (box, tests/cycle-008/run-wh-build-ci-47688583162.sh) and test-dispatch Actions run | exit 0 with the found/absent lines the claim's Pass means names | yes |
| C-008-72 | #173 | box + github | `bash scripts/run-claim.sh tests/cycle-008/claims-from-issues/issue-173.md` (box, tests/cycle-008/run-wh-build-ci-47688583162.sh) and test-dispatch Actions run | exit 0 with the found/absent lines the claim's Pass means names | yes |
| C-008-73 | #174 | grokbot / person | terraform apply with Ken's personal grok_ key, provider >= v0.9.1 | apply exit 0, state lists cursor_platform_workflow, labeled issue starts an agent | no: needs Ken's personal grok_ key (none on box) and terraform (not installed) |
| C-008-74 | #175 | github / person | '@build' comment on a throwaway issue | an agent run starts | no: claim is for after Dec 7 (today Dec 6) and needs Ken to confirm the Cursor GitHub App install |

T1 done: 15 planned, 13 runnable now.


## Addendum: webhook test-dispatch https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47688693566 (separate run, same verdicts)


Source: open issues labeled needs-test / agent-test / tested-pass / tested-fail with no T3 comment (15 issues, #161–#175). The cycle-008 claim files aren't in `findings/cycle-008/claims/`, so each issue body is saved and run as the claim file (`tests/cycle-008/wh-run.sh`).

| Claim | Issue | Runs on | How | Pass when | Runnable now? |
| --- | --- | --- | --- | --- | --- |
| C-008-60 | #161 | box + Actions | `bash scripts/run-claim.sh tests/cycle-008/receipts/wh-test-dispatch-47688693566/issue-161.md` | post sentence found; corrected {0,120} regex finds nothing on 3 docs pages | yes |
| C-008-61 | #162 | box + Actions | same, issue-162.md | both contradicting sentences found | yes |
| C-008-62 | #163 | box + Actions | same, issue-163.md | team list has automations; personal row has none | yes |
| C-008-63 | #164 | box + Actions | same, issue-164.md | registry latest < 0.9.1 and v0.9.1 release mentions grok_ | yes |
| C-008-64 | #165 | box + Actions | same, issue-165.md | git_label, issues, label_name, on_added all found | yes |
| C-008-65 | #166 | box + Actions | same, issue-166.md | no @cursor string | yes |
| C-008-66 | #167 | box + Actions | same, issue-167.md | --fail-with-body in all 3 workflows (expected FAIL until built) | yes |
| C-008-67 | #168 | box + Actions | same, issue-168.md | Run checks env has GH_TOKEN (expected FAIL until built) | yes |
| C-008-68 | #169 | box + Actions | same, issue-169.md | wake-group-b.yml exists, workflow_run, no queue: max (expected FAIL until built) | yes |
| C-008-69 | #170 | box + Actions | same, issue-170.md; plus full script output live and with FIXTURE_OFFLINE=1 | exit 0 and 'PASS run-fixtures-negative-test'; control run 4/4 visible | yes |
| C-008-70 | #171 | box + Actions | same, issue-171.md | script present, called, run 47687737662 success | yes |
| C-008-71 | #172 | box + Actions | same, issue-172.md | MLH dates found; no X Premium / 30 days | yes |
| C-008-72 | #173 | box + Actions | same, issue-173.md; plus check 'Cloud agents & automations' sits inside the Premium $30 block | Premium $30 block names Grok Bot and Cloud agents & automations | yes |
| C-008-73 | #174 | agent | terraform apply with personal grok_ key | apply exits 0, state lists cursor_platform_workflow, labeled issue starts agent | no: needs Ken's personal grok_ key + terraform |
| C-008-74 | #175 | agent | '@build' comment on throwaway issue | agent run starts | no: needs Dec 7+ and Ken to confirm Cursor GitHub App install |

Receipts must hold the raw run-claim output with RESULT line, ran_at and host.

T1 done: 15 planned, 13 runnable now.


## Addendum: webhook build-receipts f39f404 (https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47689129327)

Scope: same #161–#175 set (no T3 comment posted yet: GitHub API quota is at 0 until 11:26 PST), plus the webhook's build receipt.

| Item | Runs on | How | Pass when |
| --- | --- | --- | --- |
| C-008-65..69 re-run at current main (7edcf63) | box | `bash tests/cycle-008/run-wh-build-receipts-f39f404.sh` | each claim's own test block exit code |
| orphan-receipt-auto-salvage (build/receipts/2026-12-06-orphan-receipt-auto-salvage.md) | box | same script | 4559b77 on main, planted receipt on main, salvage-receipt.sh present + bash -n clean + called by unshipped-builds.sh, SALVAGE-FAILED keep-folder path present |
| C-008-73 / C-008-74 | agent | — | not runnable: personal grok_ key missing / before Dec 7 |

T1 done: 7 planned, 6 runnable now.

