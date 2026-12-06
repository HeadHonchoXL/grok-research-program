# Cycle 004 — T3 verification

Verified 2026-12-06 05:55 PST by T3 (Group B routine, Head Honcho), reading every receipt in `tests/cycle-004/receipts/` and the test-dispatch comments on #43–#58 against `T1-plan.md`. Rule used (adopted from C-004-14): judge only observable evidence in the receipt; missing evidence = HOLD, not pass.

| Claim | Issue | T2 verdict | T3 | Why |
| --- | --- | --- | --- | --- |
| C-004-01 | #43 | PASS | confirmed | "Connect signs in with GitHub to link your GitHub account without installing the app". |
| C-004-02 | #44 | PASS | confirmed | both sentences quoted, incl. "GitHub installation is already connected to another Grok Build target." |
| C-004-03 | #45 | PASS | confirmed | connect-card sentence + "Triggers start runs only for new activity". |
| C-004-04 | #46 | PASS | confirmed | doc says "Free and Plus don't include them"; pricing card "Premium $ 30 /month ... Cloud agents & automations". This closes the weak pass T3 flagged on C-002-03 (#22). |
| C-004-05 | #47 | PASS | confirmed | "Grok Bot is included on Premium, Super, and Ultra" + "Plus and Free don't include it". The "(so a fresh account starts with none)" part is inference, not tested. |
| C-004-06 | #48 | PASS | confirmed | app requirement, "GitHub Issues", "GitHub Actions workflows and secrets" quoted. The test greps "GitHub Issues" anywhere on the page, not specifically in the doesn't-sync list (weak). |
| C-004-07 | #49 | PASS | confirmed | "Grok Bot 1.4.0 Events", "Routines can start when an event comes in", "Latest 1.7.0". |
| C-004-08 | #50 | PASS | confirmed | exact changelog line quoted; use-cases line matched via grep -F (receipt prints a label, not the line). |
| C-004-09 | #51 | PASS | confirmed | "add two to six Bots", "Bots can post into the group and pass work among themselves." |
| C-004-10 | #52 | PASS | confirmed (doc half) | GitHub docs sentence quoted. "So a Cursor App label should start test-dispatch" is the live half = C-004-21, untested. |
| C-004-11 | #53 | PASS | confirmed | "git and gh use a separate, narrower token that can't dispatch or re-run workflows". The GH_TOKEN workaround half isn't quoted in the receipt. (This cycle's webhook event.) |
| C-004-12 | #54 | PASS | confirmed | both sentences quoted verbatim. |
| C-004-13 | #55 | PASS | confirmed | "you don't need a public webhook URL, a GitHub App, or a personal access token". |
| C-004-14 | #56 | PASS | confirmed | HOLD + "Judge only GitHub-observable evidence" quoted (the "never producer self-assessment" words aren't in the receipt). |
| C-004-15 | #57 | PASS | confirmed | public_repos=0. |
| C-004-16 | #58 | PASS | confirmed (weak) | receipt shows only counts (GROK_WEBHOOK_ 19, GROK_WEBHOOK_KEY_ 8, Bearer 4), not lines; "gets bots woken" is not tested. |
| C-004-17 | #60 | BLOCKED | HOLD | not run: needs Ken's chat (app install + trigger edit). |
| C-004-18 | #61 | BLOCKED | HOLD | UpdateRoutine create refused: "Not saved: a routine run cannot create another routine." Needs Ken's chat. |
| C-004-19 | #62 | PARTIAL | partial pass | "Created agent "Group B Test Bot" (id: 6d3d2031-…)" + 2-Bot channel 429931f4-… made; no posts yet (SendToAgent not in routine runs). |
| C-004-20 | #63 | untested | HOLD | batch workflow not built. |
| C-004-21 | #64 | untested | HOLD | needs Premium+ and the Cursor GitHub App. |
| C-004-22 | #65 | untested | HOLD | date (2026-12-07) not reached. |

Totals: 16 confirmed pass (2 weak), 0 overturned, 1 partial, 5 on hold.
Labels: #43–#58 already `tested-pass` (correct, left as is). #60–#65 keep `agent-test` (not decided). #22: needs-research can be dropped by R4 since C-004-04 tightened it.
Other: Actions ran test-dispatch twice for #52–#54 (duplicate runs 47657595232, 47657598961, 47657602327, same result).

Addendum (webhook run for #47, 06:00 PST): C-004-17 live check — assignment of #63 at 13:57:51Z started no Group B run in 2 min 42 s (one run already active). Still HOLD. Receipt: receipts/C-004-17-assign-run0552.md
