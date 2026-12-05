# Cycle 001 — T1 test plan

Planned 2026-12-04 by T1 (run by Head Honcho). Box = this Grok Bot computer. GitHub = Actions on the new account (after bootstrap).

| Claim | Runs on | How | Pass when | Runnable now? |
| --- | --- | --- | --- | --- |
| C-001-01 | box, then GitHub | `scripts/run-claim.sh` doc-check of routine-triggers + Grok Build automations | GitHub row has no "label"; Grok Build page has "Issue label changed" | yes |
| C-001-02 | box (doc), GitHub (live) | doc-check; live: workflow POSTs to the routine webhook | doc words present; live: 200 and a run in Head Honcho's chat | doc yes, live needs webhook |
| C-001-03 | box (doc), GitHub (live) | doc-check; live: C-001-14 is the live half | both sentences present | doc yes |
| C-001-04 | box, then GitHub | `scripts/validate.sh` | exit 0, "actionlint: 0 problems" | yes |
| C-001-05 | box | doc-check | both phrases present | yes |
| C-001-06 | box | doc-check | "@cursor becomes @build on Dec 7" | yes |
| C-001-07 | box | doc-check | "allowed_bots" + "rejects a bot actor" | yes |
| C-001-08 | box | doc-check | "CI needs one pull request or one branch" | yes |
| C-001-09 | box | repo check + doc-check | 8 role files × 1 "One job" line; Stitch pod sentence | yes |
| C-001-10 | box | `gh --version` | prints a version | yes |
| C-001-11 | box | `gh auth status` + `gh api user` | prints the new login | no: expected FAIL until Ken signs in |
| C-001-12 | box | `DRY_RUN=1 scripts/bootstrap.sh` | every step printed, 7 labels | yes |
| C-001-13 | box (scratch copy) | `scripts/new-cycle.sh 2` | cycle-002/QUESTIONS.md holds cycle-001 question 1 | yes |
| C-001-14 | GitHub | label needs-test with a real login | Actions run passes, issue ends `tested-pass` | needs GitHub account |
| C-001-15 | box (doc), Grok Bot (live) | doc-check; live: inbox-watcher routine on *@github.com | phrase present; live: code relayed to Ken | doc yes |
| C-001-16 | Grok Bot | count routine runs over 1 week, webhook vs schedule | runs far below 1,008/week | needs routines live |
| C-001-17 | Grok Build | automation on "Issue label changed" = needs-test | cloud agent starts on label | needs GitHub + Grok Build plan |
