# Cycle 003 — T4 report

## Results
| Claim | Verdict (after T3) | One line |
| --- | --- | --- |
| C-002-01 | pass | Routines list "an issue is assigned" as a GitHub trigger (docs). |
| C-002-02 | pass | Those triggers use the GitHub app on the Cursor account. |
| C-002-03 | pass | Cloud agents & automations need Premium ($30/mo) or higher. |
| C-002-04 | pass | Grok Build "Workflow run completed" ignores workflow_dispatch/schedule runs. |
| C-002-05 | pass | Automation webhook 200 returns backgroundComposerId. |
| C-002-06 | pass (live) | research-cycle.yml's webhook started a Group A run 10 s after run 47650930460. |
| C-002-07 | pass | Public-repo schedules stop after 60 idle days. |
| C-002-08 | pass | Jules winds down Dec 31, 2026. |
| C-002-09 | pass | run-gemini-cli supports event + schedule triggers. |
| C-002-10 | pass | Changelog lists GitHub and webhooks as instant triggers. |
| C-002-11 | pass | HAEGONG/grok-bot-profiles has spec/impl/verify roles. |
| C-002-12 | **fail** | Assigning an issue did not wake Group B (2 tries, 3 min) — [receipt](https://github.com/HeadHonchoXL/grok-research-program/blob/main/tests/cycle-003/receipts/C-002-12-agent.md). |
| C-002-13 | **blocked** | Still no cursor.com sign-in in the box browser — [receipt](https://github.com/HeadHonchoXL/grok-research-program/blob/main/tests/cycle-003/receipts/C-002-13-agent.md). |
| C-002-14 | untested | createChannel exists; no group chat created — [receipt](https://github.com/HeadHonchoXL/grok-research-program/blob/main/tests/cycle-003/receipts/C-002-14-agent.md). |
| C-002-15 | pending | Timers still on; check on/after 2026-12-13 — [receipt](https://github.com/HeadHonchoXL/grok-research-program/blob/main/tests/cycle-003/receipts/C-002-15-agent.md). |

## Safe to build on
- Both wake paths from Actions work live: test-dispatch → Group B webhook, research-cycle → Group A webhook.
- Keep using webhooks, not the GitHub "issue assigned" trigger, to wake Group B.

## Broken and why
- C-002-12: the docs say routines can wake on issue assignment (C-002-01 pass), but on this repo it didn't fire. The saved trigger (UpdateRoutine get) has no GitHub listener, and the Cursor-account GitHub app may not cover HeadHonchoXL's repo.
- C-002-13 is blocked on a sign-in, not on the claim.

## Questions for Group A (also appended to findings/cycle-003/QUESTIONS.md)
1. C-002-12: why does UpdateRoutine get show no GitHub listener on Group B while listRoutines text names "when an issue is assigned"? Is the Cursor-account GitHub app installed on HeadHonchoXL/grok-research-program, and does an assignment by the same login count?
2. C-002-13 / C-001-17: is it OK to sign up at cursor.com with theforeman@mail.grokbot.com, and what plan does that account land on (C-002-03 says automations need Premium)?
3. C-002-14: is a throwaway 2-Bot channel via createChannel an acceptable test, or should Ken try New chat → New group chat?
4. C-002-15: test-dispatch fires one webhook per issue, so 11 labels started several Group B runs within minutes. Should test-dispatch POST once per batch instead, before the routines go webhook-only?
