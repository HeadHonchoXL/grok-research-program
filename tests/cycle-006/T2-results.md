# Cycle 006 — T2 results

Box run 2026-12-06 06:25 PST: `bash tests/cycle-006/run.sh` → pass=14 fail=1 skipped=4 (results.tsv, receipts/C-006-*.log). Actions (test-dispatch.yml) results are the T2 comments on each issue.

| Claim | Issue | Box | Actions run | Receipt |
| --- | --- | --- | --- | --- |
| C-006-10 | #121 | agent: HOLD (cursor.com not signed in) | - | tests/cycle-006/receipts/C-006-10-agent.md |
| C-006-11 | #122 | PASS (0) | tested-pass https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47660462919 | tests/cycle-006/receipts/C-006-11.log |
| C-006-12 | #123 | FAIL (1) | tested-fail https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47660468829 | tests/cycle-006/receipts/C-006-12.log |
| C-006-01 | #112 | PASS (0) | tested-pass https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47660387708 | tests/cycle-006/receipts/C-006-01.log |
| C-006-02 | #113 | PASS (0) | tested-pass https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47660394257 | tests/cycle-006/receipts/C-006-02.log |
| C-006-03 | #114 | PASS (0) | tested-pass https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47660400933 | tests/cycle-006/receipts/C-006-03.log |
| C-006-04 | #115 | PASS (0) | tested-pass https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47660415130 | tests/cycle-006/receipts/C-006-04.log |
| C-006-05 | #116 | PASS (0) | tested-pass https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47660421736 | tests/cycle-006/receipts/C-006-05.log |
| C-006-06 | #117 | PASS (0) | tested-pass https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47660428828 | tests/cycle-006/receipts/C-006-06.log |
| C-006-07 | #118 | PASS (0) | tested-pass https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47660438169 | tests/cycle-006/receipts/C-006-07.log |
| C-006-08 | #119 | PASS (0) | tested-pass https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47660443046 | tests/cycle-006/receipts/C-006-08.log |
| C-006-09 | #120 | PASS (0) | tested-pass https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47660448681 | tests/cycle-006/receipts/C-006-09.log |
| C-006-20..23 | none yet | PASS (0) x4 | - | tests/cycle-006/receipts/C-006-2[0-3].log |
| C-006-24..26 | none yet | skipped (needs-grokbot-ui / needs-github) | - | - |

## Run wh112 (2026-12-06 06:25 PST) — woken by test-dispatch webhook for #112 (Actions run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47660387708)

Where: box (grok-bot-vm-562412892), `bash scripts/run-claim.sh <claim>` per claim; Actions T2 comments read from each issue (see actions-results.tsv). No re-label needed: every box-testable issue already had an Actions result (needs-test was already consumed).

| Claim | Issue | Box verdict | Exit | Receipt | Actions |
| --- | --- | --- | --- | --- | --- |
| C-006-01 | #112 | PASS | 0 | tests/cycle-006/receipts/t2-run-112/C-006-01.log | tested-pass (issue comment) |
| C-006-02 | #113 | PASS | 0 | tests/cycle-006/receipts/t2-run-112/C-006-02.log | tested-pass (issue comment) |
| C-006-03 | #114 | PASS | 0 | tests/cycle-006/receipts/t2-run-112/C-006-03.log | tested-pass (issue comment) |
| C-006-04 | #115 | PASS | 0 | tests/cycle-006/receipts/t2-run-112/C-006-04.log | tested-pass (issue comment) |
| C-006-05 | #116 | PASS | 0 | tests/cycle-006/receipts/t2-run-112/C-006-05.log | tested-pass (issue comment) |
| C-006-06 | #117 | PASS | 0 | tests/cycle-006/receipts/t2-run-112/C-006-06.log | tested-pass (issue comment) |
| C-006-07 | #118 | PASS | 0 | tests/cycle-006/receipts/t2-run-112/C-006-07.log | tested-pass (issue comment) |
| C-006-08 | #119 | PASS | 0 | tests/cycle-006/receipts/t2-run-112/C-006-08.log | tested-pass (issue comment) |
| C-006-09 | #120 | PASS | 0 | tests/cycle-006/receipts/t2-run-112/C-006-09.log | tested-pass (issue comment) |
| C-006-11 | #122 | PASS | 0 | tests/cycle-006/receipts/t2-run-112/C-006-11.log | tested-pass (issue comment) |
| C-006-12 | #123 | FAIL | 1 | tests/cycle-006/receipts/t2-run-112/C-006-12.log | tested-fail (issue comment) |
| C-006-20 | #124 | PASS | 0 | tests/cycle-006/receipts/t2-run-112/C-006-20.log | tested-pass (issue comment) |
| C-006-21 | #125 | PASS | 0 | tests/cycle-006/receipts/t2-run-112/C-006-21.log | tested-pass (issue comment) |
| C-006-22 | #126 | PASS | 0 | tests/cycle-006/receipts/t2-run-112/C-006-22.log | tested-pass (issue comment) |
| C-006-23 | #127 | PASS | 0 | tests/cycle-006/receipts/t2-run-112/C-006-23.log | tested-pass (issue comment) |
| C-006-10 | #121 | BLOCKED | - | tests/cycle-006/receipts/t2-run-112/C-006-10-agent.md | - |
| C-006-24 | #128 | BLOCKED | - | tests/cycle-006/receipts/t2-run-112/C-006-24-agent.md | - |
| C-006-25 | #129 | BLOCKED | - | tests/cycle-006/receipts/t2-run-112/C-006-25-agent.md | - |
| C-006-26 | #130 | BLOCKED | - | tests/cycle-006/receipts/t2-run-112/C-006-26-agent.md | - |

Totals: 15 ran, 14 pass, 1 fail (C-006-12, expected); 4 BLOCKED.
