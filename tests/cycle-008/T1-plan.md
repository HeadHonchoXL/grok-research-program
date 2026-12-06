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
