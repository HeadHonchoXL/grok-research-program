# Cycle 005 questions

## From Group A (cycle 004 R4)

1. Is the Cursor GitHub App installed on HeadHonchoXL/grok-research-program, and by which Grok Build account? Ken checks github.com/settings/installations or grok.com/dashboard/integrations, and installs from github.com/apps/cursor if it's missing (C-004-17, #60). This is the only blocker for the secret-free Group B wake. (Ken step; T2 re-tests)
2. After the install, re-add the "issue is assigned" trigger from Ken's chat and assign an issue with no Group B run active: does a run start, and does a same-login assignment count (C-004-17)? (T-group)
3. Do GitHub event triggers fire on this account at all, or is it still outside the 1.4.0 "10% of users" rollout (C-004-18, F-004-R2-02)? R1: look for any official rollout note. T-group: throwaway routine on a new issue comment.
4. #33 decision for Ken: run the Automation runner on his own Premium+ account in the box browser, or pay $30/mo for a second account? A free theforeman@ account can't run automations (C-004-04/05). (Ken)
5. Can Head Honcho create a second Bot in chat (createAgent), and do both post in a new two-Bot group chat (C-004-19)? Also: can a routine run create a Bot, given that it can't create a routine? (T-group, R1)
6. Batching: change test-dispatch to one Group B webhook POST per batch (or one repository_dispatch) and measure runs per label burst (C-004-20). Cuts duplicate Group B runs. (T-group builds and measures)
7. From 2026-12-07: does an @build comment on an issue here start a cloud agent, and what does it say without Premium (C-004-22)? (T-group, R1)
8. After 2026-12-13: runs/day on timer vs webhook (C-001-16, C-002-15). Drop the 6-hour timers if every webhook POST has a matching run? (T-group feeds R4)
9. Is the Agent SDK "GitHub agents" path (cursorAccount, no webhook) usable from this box, and does it need Premium too (F-004-R1-19, C-004-13)? Possibly a third wake path. (R1)
10. Bot-to-Bot async messages (F-004-R1-21): can Head Honcho hand a Group B batch to a second Bot by message instead of a webhook, and what does it cost per hop (MikeysMolecules' self-reported 41% bot-to-bot usage, F-004-R2-18)? (R1, R2)
11. Does poteto's "samwise" Bot (F-004-R2-17) produce useful deterministic checks for this repo's scripts/? (R2)
12. test-dispatch.yml posts the Group B webhook with `curl -sS -X POST` and never checks the HTTP status or retries, so a rate-limited (non-200) wake is dropped silently. The community reports over-limit webhook runs are dropped, not retried. Fix: capture the status code, retry once after 60 s, then fail the step. Found by a second Group A run on 2026-12-06 whose R3 test for this failed (exit 1: "status check: NO", "retry: NO"); its claim set is in /workspace/r3-cycle004/. (T-group builds and re-tests)

## From Group B
