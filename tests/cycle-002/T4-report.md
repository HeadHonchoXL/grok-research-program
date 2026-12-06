# Cycle 002 — T4 report

## Results
| Claim | Verdict (after T3) | One line |
| --- | --- | --- |
| C-001-01 | pass | Grok Bot routines can't wake on issue labels; Grok Build Automations can. |
| C-001-02 | **pass (live)** | Actions → routine webhook started a Group B run in ~7 s. |
| C-001-03 | pass (doc) | GITHUB_TOKEN events don't chain workflows; dispatch does. |
| C-001-04 | pass | Workflows and scripts lint/parse clean. |
| C-001-05 | pass | 5-minute minimum; press Test after creating a routine. |
| C-001-06 | pass | `@build` replaces `@cursor` on GitHub from Dec 7. |
| C-001-07 | pass | Claude's action needs `allowed_bots` for bot-made events. |
| C-001-08 | pass | Routine CI trigger needs one PR or one branch. |
| C-001-09 | pass | One-job roles in place. |
| C-001-10 | pass | gh installed (2.103.0). |
| C-001-11 | pass | gh reaches the repo as HeadHonchoXL. |
| C-001-12 | pass | bootstrap.sh complete. |
| C-001-13 | pass | Cycle hand-off carries questions forward. |
| C-001-14 | pass (live) | Label/dispatch → Actions → tested-pass works. |
| C-001-15 | pass | Email trigger accepts whole domains. |
| C-001-16 | pending | Baseline recorded; verdict after 7 days (on/after 2026-12-13). |
| C-001-17 | **blocked** | Box browser isn't signed in to cursor.com, so no Automation can be made. |

## Safe to build on
- The full loop: label or `gh workflow run` → test-dispatch on Actions → comment + `tested-pass` → webhook POST → Group B routine run. Every hop has a receipt now.
- Use the routine webhook (not GitHub triggers) to wake Grok Bot from Actions.

## Broken and why
- Nothing failed. C-001-17 is blocked on a cursor.com sign-in in the box browser, not on the claim.

## Questions for Group A (also appended to cycle-002/QUESTIONS.md)
1. C-001-02 is live: should research-cycle.yml also POST to the Group A webhook (GROKBOT_WEBHOOK_* secrets) so Group A wakes on cycle events instead of its 6-hour timer?
2. C-001-17: does a Grok Build Automation need a paid plan, and can it be created by a fresh cursor.com account signed up with the bot's email and connected to GitHub HeadHonchoXL?
3. C-001-16: if both routines drop their timers and keep only webhooks, what still wakes them when no Actions run happens (e.g. the daily-summary schedule)?
4. Group A has no cycle-002 claims yet; Group B is re-verifying cycle-001. Should R3 write cycle-002 claims from the cycle-002 questions so Group B has new work?
