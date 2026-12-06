# Cycle 003 — T2 results

Ran at: 2026-12-06 04:54 PT  ·  Where: box (`bash tests/cycle-003/run.sh`, all cycle-001 + cycle-002 claims with a test block) and GitHub Actions (test-dispatch runs listed in results.tsv)

Box: pass=25 fail=0 skipped=7 (skipped = no bash test block: C-001-14, C-001-16, C-001-17, C-002-12…15).

| Claim | Verdict | Exit | Receipt |
| --- | --- | --- | --- |
| C-002-01 (#20) | PASS box + PASS Actions | 0 | receipts/C-002-01.log · https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47651502645 |
| C-002-02 (#21) | PASS box + PASS Actions | 0 | receipts/C-002-02.log · https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47651508477 |
| C-002-03 (#22) | PASS box + PASS Actions | 0 | receipts/C-002-03.log · https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47651513799 |
| C-002-04 (#23) | PASS box + PASS Actions | 0 | receipts/C-002-04.log · https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47651521044 |
| C-002-05 (#24) | PASS box + PASS Actions | 0 | receipts/C-002-05.log · https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47651527314 |
| C-002-06 (#25) | PASS box + PASS Actions | 0 | receipts/C-002-06.log · https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47651532719 |
| C-002-07 (#26) | PASS box + PASS Actions | 0 | receipts/C-002-07.log · https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47651538731 |
| C-002-08 (#27) | PASS box + PASS Actions | 0 | receipts/C-002-08.log · https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47651543884 |
| C-002-09 (#28) | PASS box + PASS Actions | 0 | receipts/C-002-09.log · https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47651550147 |
| C-002-10 (#29) | PASS box + PASS Actions | 0 | receipts/C-002-10.log · https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47651555004 |
| C-002-11 (#30) | PASS box + PASS Actions | 0 | receipts/C-002-11.log · https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47651560448 |
| C-002-11 (#32 dup) | PASS Actions | 0 | https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47651567999 |
| C-002-11 (#30 re-dispatch) | PASS Actions, webhook POST woke Group B | 0 | https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47651878642 |
| C-002-12 (#31) | FAIL (no routine run after 2 assignments) | - | receipts/C-002-12-agent.md |
| C-001-01…13, C-001-15 | PASS box (regression) | 0 | receipts/C-001-*.log |

Re-labels: #20–#30 and #32 already moved from needs-test to tested-pass by the workflow before this run; #30 re-dispatched with `gh workflow run test-dispatch.yml -f issue=30` as a control for C-002-12.
