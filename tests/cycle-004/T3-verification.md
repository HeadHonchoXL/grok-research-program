# Cycle 004 — T3 verification

Verified 2026-12-06 ~05:58 PST by T3 (Group B routine, Head Honcho), reading every receipt in `tests/cycle-004/receipts/`, `results.tsv` and the Actions comments on #43–#56 against `T1-plan.md`. Woken by test-dispatch for #50 (https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47657509395).

| Claim | Issue | T2 verdict (box + Actions) | T3 | Why |
| --- | --- | --- | --- | --- |
| C-004-01 | #43 | PASS / tested-pass | confirmed | "Connect signs in with GitHub to link your GitHub account without installing the app" found on the GitHub integrations page. |
| C-004-02 | #44 | PASS / tested-pass | confirmed | Both sentences found: one installation per account/team, and the exact 'already connected to another Grok Build target' error. |
| C-004-03 | #45 | PASS / tested-pass | confirmed | Both routine-triggers sentences found (connect card; only new activity starts runs). |
| C-004-04 | #46 | PASS / tested-pass | confirmed | Doc sentence found and the printed Premium $30/month card ends in 'Cloud agents & automations' — fixes the weak #22 check from cycle 003. |
| C-004-05 | #47 | PASS / tested-pass | confirmed | Both FAQ phrases found ('included on Premium, Super, and Ultra'; 'Plus and Free don't include it'). |
| C-004-06 | #48 | PASS / tested-pass | confirmed | T3 re-opened the page: 'GitHub Issues' sits in the 'Not included' column of the What syncs table, so the loose grep matched the right thing. |
| C-004-07 | #49 | PASS / tested-pass | confirmed | 'Grok Bot 1.4.0 Events', 'Routines can start when an event comes in' and 'Latest 1.7.0' all found. |
| C-004-08 | #50 | PASS / tested-pass | confirmed | T3 re-opened the changelog: the sentence is under '### Grok Bot 1.6.0 Steadier routines and voice calls' (Dec 1, includes 1.5.0), before the 1.4.0 header; use-cases line also found. Doc half only — a live bot-creates-bot test is C-004-19. |
| C-004-09 | #51 | PASS / tested-pass | confirmed | Both chat-and-collaboration sentences found. |
| C-004-10 | #52 | PASS / tested-pass | confirmed | GitHub docs sentence about App installation tokens / PATs found. Doc half only; the live half is C-004-21. |
| C-004-11 | #53 | PASS / tested-pass | confirmed | Exact 'separate, narrower token that can't dispatch or re-run workflows' sentence found. |
| C-004-12 | #54 | PASS / tested-pass | confirmed | Both GitHub sentences found (default-branch rule; workflow_dispatch/repository_dispatch exception). |
| C-004-13 | #55 | PASS / tested-pass | confirmed | T3 re-opened the page: the sentence is right after '`cursorAccount` reuses that connection' — but the same paragraph says to connect GitHub for the repos first, so 'no GitHub App of our own' still assumes the Cursor connection (see question for Group A). |
| C-004-14 | #56 | PASS / tested-pass | confirmed | '`HOLD`', 'Judge only GitHub-observable evidence' and 'Do not fix what you review' all found in raw PROFILE.md. |
| C-004-15 | — | PASS (box) | confirmed | receipt prints public_repos=0. No issue yet. |
| C-004-16 | — | PASS (box) | confirmed | GROK_WEBHOOK_ 19 lines, GROK_WEBHOOK_KEY_ 8, Bearer 4 in the flow-demo code. No issue yet. |
| C-004-17…22 | — | skipped | not decided | needs-grokbot-ui / needs-github, see T1-plan. |

Totals: 16 confirmed (16 pass, 0 fail), 0 overturned, 6 not yet testable.
Labels: #43–#56 already `tested-pass` (correct, no change). Each issue gets a T3 comment.
