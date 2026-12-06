# Cycle 004 — T1 test plan

Planned 2026-12-06 ~05:55 PST by T1 (Group B routine, Head Honcho), from the 22 claim files in `findings/cycle-004/claims/` and open issues #43–#56. Run started by the test-dispatch webhook for #50 (Actions run 47657509395).

| Claim | Issue | Runs on | How | Pass when | Runnable now? |
| --- | --- | --- | --- | --- | --- |
| C-004-01 | #43 | box + GitHub Actions | `bash scripts/run-claim.sh findings/cycle-004/claims/C-004-01.md` and test-dispatch on `needs-test` | exit 0 and every quoted sentence printed as `found:` in its claim's section of the page | yes |
| C-004-02 | #44 | box + GitHub Actions | `bash scripts/run-claim.sh findings/cycle-004/claims/C-004-02.md` and test-dispatch on `needs-test` | exit 0 and every quoted sentence printed as `found:` in its claim's section of the page | yes |
| C-004-03 | #45 | box + GitHub Actions | `bash scripts/run-claim.sh findings/cycle-004/claims/C-004-03.md` and test-dispatch on `needs-test` | exit 0 and every quoted sentence printed as `found:` in its claim's section of the page | yes |
| C-004-04 | #46 | box + GitHub Actions | `bash scripts/run-claim.sh findings/cycle-004/claims/C-004-04.md` and test-dispatch on `needs-test` | exit 0 and every quoted sentence printed as `found:` in its claim's section of the page | yes |
| C-004-05 | #47 | box + GitHub Actions | `bash scripts/run-claim.sh findings/cycle-004/claims/C-004-05.md` and test-dispatch on `needs-test` | exit 0 and every quoted sentence printed as `found:` in its claim's section of the page | yes |
| C-004-06 | #48 | box + GitHub Actions | `bash scripts/run-claim.sh findings/cycle-004/claims/C-004-06.md` and test-dispatch on `needs-test` | exit 0 and every quoted sentence printed as `found:` in its claim's section of the page | yes |
| C-004-07 | #49 | box + GitHub Actions | `bash scripts/run-claim.sh findings/cycle-004/claims/C-004-07.md` and test-dispatch on `needs-test` | exit 0 and every quoted sentence printed as `found:` in its claim's section of the page | yes |
| C-004-08 | #50 | box + GitHub Actions | `bash scripts/run-claim.sh findings/cycle-004/claims/C-004-08.md` and test-dispatch on `needs-test` | exit 0 and every quoted sentence printed as `found:` in its claim's section of the page | yes |
| C-004-09 | #51 | box + GitHub Actions | `bash scripts/run-claim.sh findings/cycle-004/claims/C-004-09.md` and test-dispatch on `needs-test` | exit 0 and every quoted sentence printed as `found:` in its claim's section of the page | yes |
| C-004-10 | #52 | box + GitHub Actions | `bash scripts/run-claim.sh findings/cycle-004/claims/C-004-10.md` and test-dispatch on `needs-test` | exit 0 and every quoted sentence printed as `found:` in its claim's section of the page | yes |
| C-004-11 | #53 | box + GitHub Actions | `bash scripts/run-claim.sh findings/cycle-004/claims/C-004-11.md` and test-dispatch on `needs-test` | exit 0 and every quoted sentence printed as `found:` in its claim's section of the page | yes |
| C-004-12 | #54 | box + GitHub Actions | `bash scripts/run-claim.sh findings/cycle-004/claims/C-004-12.md` and test-dispatch on `needs-test` | exit 0 and every quoted sentence printed as `found:` in its claim's section of the page | yes |
| C-004-13 | #55 | box + GitHub Actions | `bash scripts/run-claim.sh findings/cycle-004/claims/C-004-13.md` and test-dispatch on `needs-test` | exit 0 and every quoted sentence printed as `found:` in its claim's section of the page | yes |
| C-004-14 | #56 | box + GitHub Actions | `bash scripts/run-claim.sh findings/cycle-004/claims/C-004-14.md` and test-dispatch on `needs-test` | exit 0 and every quoted sentence printed as `found:` in its claim's section of the page | yes |
| C-004-15 | (not opened yet) | box | `bash scripts/run-claim.sh findings/cycle-004/claims/C-004-15.md` | `public_repos=0` | yes |
| C-004-16 | (not opened yet) | box | `bash scripts/run-claim.sh findings/cycle-004/claims/C-004-16.md` | GROK_WEBHOOK_, GROK_WEBHOOK_KEY_, Bearer each > 0 lines | yes |
| C-004-17 | (not opened yet) | Grok Bot app | install Cursor GitHub App on the repo, re-add 'issue is assigned' trigger from Ken's chat, assign a claim issue | new Group B run within 1 min of the assignment | no — needs the Cursor GitHub App install + Ken's chat |
| C-004-18 | (not opened yet) | Grok Bot app | throwaway routine with a GitHub trigger on this repo, then new activity | a run started by the GitHub event | no — needs a routine created from Ken's chat (connect card) |
| C-004-19 | (not opened yet) | Grok Bot (bot/admin) | createAgent a second Bot, createChannel with both, each posts | group shows a post from each Bot | partly — create works from a run; posting into the group needs the app. Do it from the timer run, not a webhook burst (a burst fires ~14 runs at once) |
| C-004-20 | (not opened yet) | GitHub Actions | change test-dispatch to one wake per batch, label N claims | exactly one Group B run per batch | no — needs the workflow change first |
| C-004-21 | (not opened yet) | GitHub Actions + Grok Build | Automation labels an issue needs-test | test-dispatch run with the cursor app as actor | no — needs Premium+ on the Build account and the app installed |
| C-004-22 | (not opened yet) | GitHub | comment @build on an issue on/after 2026-12-07 | Build app replies with an agent link | no — date is 2026-12-07; needs Premium+ and the app |

Totals: 22 planned, 16 runnable now (14 doc-check + 2 box), 6 waiting on what's listed.
