# Cycle 003 — T1 test plan

Planned 2026-12-06 04:55 PST by T1 (Group B routine, woken by the test-dispatch webhook for issue #27, run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47651543884).
Scope: open issues labeled needs-test / agent-test / tested-pass / tested-fail with no T3 comment = #20–#35, #37 (claims C-002-01 … C-002-15). Duplicates from a double run of open-claim-issues.sh: #30/#32 (C-002-11), #31/#34 (C-002-12), #35/#38 (C-002-14), #37/#39 (C-002-15); the first open one is canonical.

| Claim | Runs on | How | Pass when | Runnable now? |
| --- | --- | --- | --- | --- |
| C-002-01 … C-002-11 | box | `bash tests/cycle-003/run.sh` (calls `bash scripts/run-claim.sh findings/cycle-002/claims/C-002-XX.md`) | exit 0 and the receipt prints the claim's own sentence / API value | yes |
| C-002-01 … C-002-11 | GitHub Actions | test-dispatch already ran on each `needs-test` label at ~12:50 UTC (runs 47651502645 … 47651567999) | Actions comment shows RESULT: PASS and label is tested-pass | yes (runs exist) |
| C-002-12 | Grok Bot routine + GitHub | add a GitHub `issue-assigned` listener on this repo to the Group B routine, assign claim issue #31 to HeadHonchoXL, watch the routine's run list | a new Group B run starts within a minute of the assignment | yes |
| C-002-13 | Grok Build Automations | open cursor.com/automations in the box browser; if signed in on Premium+, create the label automation and label a smoke issue | a cloud agent starts from the label | needs cursor.com sign-in (checked this run) |
| C-002-14 | Grok Bot app | create a group chat with two Bots and send a message | group accepts a message | needs a second Bot / app UI |
| C-002-15 | Grok Bot app | compare 7 days of routine runs/day with the C-001-16 baseline | fewer runs/day, no missed POST | needs 7 days (on/after 2026-12-13) |
