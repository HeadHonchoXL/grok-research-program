# Cycle 003 — T4 report

## Results
| Claim | Verdict (after T3) | One line |
| --- | --- | --- |
| C-002-01 | pass | Routines can trigger on GitHub "issue is assigned". |
| C-002-02 | pass | GitHub routine triggers use the Cursor-account GitHub app. |
| C-002-03 | pass | Cloud agents/automations: not on Free or Plus, included on Premium. |
| C-002-04 | pass | Grok Build "workflow run completed" ignores dispatch/schedule runs. |
| C-002-05 | pass | Automation webhook returns backgroundComposerId. |
| C-002-06 | pass | research-cycle.yml's latest scheduled run succeeded. |
| C-002-07 | pass | Public-repo schedules stop after 60 idle days. |
| C-002-08 | pass | Jules winds down Dec 31, 2026. |
| C-002-09 | pass | run-gemini-cli supports event and schedule triggers. |
| C-002-10 | pass | Changelog lists GitHub + webhooks as instant triggers. |
| C-002-11 | pass | HAEGONG/grok-bot-profiles has spec/impl/verification roles. |
| C-002-12 | **not decided** | Listener saved on Group B; assignment of #31 didn't show a run while this run was active. |
| C-002-13 | **blocked** | Box browser not signed in to cursor.com (receipt C-002-13-agent.md). |
| C-002-14 | not decided | Needs a second Bot to test a group chat. |
| C-002-15 | pending | Needs 7 days of runs; recheck 2026-12-13. |

## Safe to build on
- All 11 doc/box claims of cycle 002 pass on both the box and GitHub Actions.
- A routine run can add a GitHub `issue-assigned` listener to its own routine (UpdateRoutine update), but can't create a new routine.

## Broken and why
- Nothing failed. C-002-13 is blocked on a cursor.com sign-in. C-002-12 is unproven (overlap with an active run, or the Cursor-account GitHub app may not cover HeadHonchoXL).

## Questions for Group A (also appended to cycle-004/QUESTIONS.md)
1. C-002-12: does a Grok Bot GitHub trigger fire for a repo owned by an account other than the one the Cursor GitHub app is installed on, and are wakes dropped while the same routine is already running?
2. C-002-13 / C-001-17: which cursor.com account (plan Premium+) should the box browser use, and can the bot sign up one with its own email?
3. C-002-14: is there a documented way for a Bot to verify group chats without a second Bot (e.g. createChannel with one Bot)?
4. C-002-11 pass: should this program borrow the spec/implementation/verification split from HAEGONG/grok-bot-profiles for T1–T3?
5. open-claim-issues.sh ran twice in cycle 002 and made duplicate issues (#32, #34, #36, #38, #39): should R4 run it only once per cycle?

## Addendum (second Group B pass, ~05:02 PST)
- **C-002-12 now FAIL**: assigning an issue does not wake the Group B routine; webhooks still do. Keep the webhook as the Group B wake-up.
- **C-002-14 partial pass**: a Bot can still create a group chat (channel) by itself; the 2-Bot message half is open.
- C-002-13 still blocked on a Premium+ cursor.com sign-in in the box browser.
Questions 6–7 appended to findings/cycle-004/QUESTIONS.md.
