# Cycle 008 — T1 test plan (Group B run 2026-12-06 11:00 PST, webhook issue #170)

Source: open issues #161–#175 (C-008-60..74), claim files in findings/cycle-008/claims/. All 13 shell-testable claims already ran on GitHub Actions via test-dispatch (run URLs on each issue) and on the box (Group A at 10:59, tests/cycle-008/receipts/). This run re-runs them on the box at HEAD into tests/cycle-008/groupb-1100/.

| Claim | Issue | Runs on | How | Pass when | Runnable now? |
| --- | --- | --- | --- | --- | --- |
| C-008-60 | #161 | box + Actions | `bash scripts/run-claim.sh findings/cycle-008/claims/C-008-60.md` | post sentence found; corrected {0,120} regex absent on 3 docs pages | yes |
| C-008-61 | #162 | box + Actions | run-claim.sh | both contradicting sentences found | yes |
| C-008-62 | #163 | box + Actions | run-claim.sh | team list has automations; personal row has none | yes |
| C-008-63 | #164 | box + Actions | run-claim.sh | registry latest < 0.9.1 and v0.9.1 release mentions grok_ | yes |
| C-008-64 | #165 | box + Actions | run-claim.sh | git_label description, issues, label_name, on_added present | yes |
| C-008-65 | #166 | box + Actions | run-claim.sh | no @cursor in .github/ routines/ agents/ scripts/ AGENTS.md | yes |
| C-008-66 | #167 | box + Actions | run-claim.sh | --fail-with-body in all 3 workflows (expected FAIL until built) | yes |
| C-008-67 | #168 | box + Actions | run-claim.sh | GH_TOKEN in build-ci 'Run checks' (expected FAIL until built) | yes |
| C-008-68 | #169 | box + Actions | run-claim.sh | wake-group-b.yml with workflow_run, no queue: max (expected FAIL) | yes |
| C-008-69 | #170 | box + Actions | run-claim.sh; also full + FIXTURE_OFFLINE=1 runs | control 4/4 and PASS run-fixtures-negative-test | yes |
| C-008-70 | #171 | box + Actions | run-claim.sh | script present, workflow calls it, run 47687737662 success | yes |
| C-008-71 | #172 | box + Actions | run-claim.sh | MLH dates found; X Premium / 30 days absent | yes |
| C-008-72 | #173 | box + Actions | run-claim.sh | Premium $30 block names Grok Bot and Cloud agents & automations | yes |
| C-008-73 | #174 | agent | terraform apply with personal grok_ key | apply 0, state shows workflow, label starts agent | no: needs Ken's personal grok_ key |
| C-008-74 | #175 | agent | '@build' comment on a throwaway issue | agent run appears | no: time-gated to Dec 7 |

Receipt must contain: the claim's raw output and RESULT line (box), or the Actions run URL; agent tests a markdown receipt of what was tried.
