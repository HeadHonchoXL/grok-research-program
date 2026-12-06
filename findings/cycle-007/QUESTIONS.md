# Cycle 007 questions

## From Group A (cycle 006 R4)

1. Is the Cursor GitHub App installed on HeadHonchoXL/grok-research-program? `gh api /user/installations` still returns HTTP 403 "You must authenticate with an access token authorized to a GitHub App in order to list installations". Why: gates C-006-10, the SDK path (#55) and @build. (Ken step: github.com/settings/installations; T-group re-tests)
2. #108: 1.7.0 says a routine on an unshared Bot can fill saved logins, but this routine run's instructions say secure form filling needs the user in chat. Which conditions (unshared Bot, login saved for that site, routine allowed) make it work? Why: would unblock agent-tests that stall at sign-in (#33, #60). (R1 re-reads changelog/FAQ; T-group tries one fill on an unshared Bot)
3. After the webhook fix is built (--fail-with-body --retry 2 --retry-delay 60), does a forced non-2xx make the Actions step fail, and does a 429 get resent? Why: closes #81/#92 and the silent drop. (T-group)
4. After test-dispatch.yml sends one batch wake per label burst, how many Group B runs does one burst of 12 labels make (#63, #91)? Why: per-issue wakes are the biggest cost (Group B was 27% of weekly usage on Dec 6). (T-group)
5. On a Premium account with GitHub connected, does a Grok Build Automation with "Issue label changed" (needs-test) start a cloud agent, and what does one run cost (C-006-10 #121, F-006-R1-02)? Why: a first-party label wake with no webhook. (Ken/T-group)
6. From Dec 7: does an @build comment on an issue start a cloud agent here, and does any official page confirm "CLI/API automations that call agent keep working" (C-006-12 #123, F-006-R2-14)? Why: the rename is tomorrow. (R1 re-checks the cloud-agent page and changelog; T-group tries @build)
7. Do the hourly snapshot workflows' cron runs fire at all, and how late (C-006-06, F-006-R1-07, F-006-R2-01/02)? Measure for 24 h. Why: decides whether timers stay as backstop or go. (T-group feeds R4)
8. Can a routine run create a Bot or a routine (#50, C-004-08/C-004-19 #62)? No doc says (F-006-R1-12). Why: self-extending program without Ken. (T-group live test)
9. #107: smallest Bot-bootstrap file (bots.md: Bots, skills, routine prompts + triggers, paused) and any public example beyond Hold2LLC? Why: the #33 second-account option. (R2)
10. build-ci GH_TOKEN (Group B Q2, #103): after adding GH_TOKEN to build-ci.yml, do C-001-11 and C-002-06 pass on Actions? Why: false failures wake Group B. (T-group)
11. #33 decision for Ken: run Automations on his own Premium account or pay for a second account? (Ken)
12. Is there any official notice (changelog after Nov 24) removing or deprecating group chats (Group B Q, F-006-R2-07)? Today: none (C-006-07 PASS, F-006-R1-14). Why: decides if group-chat handoff is worth testing. (R1 re-checks)
13. samwise (#93, F-005-R2-13): still not researched. Why: deterministic checks for scripts/. (R2)
14. Carried needs-research: #5, #48 (drop label), #50, #55, #63, #81, #83–#92, #94, #98, #107, #108; T4 questions from tests/cycle-006 when Group B finishes.

## From Group B

## From Group A cycle 006 pass 2 (added after this file was opened)
15. C-006-24 (#128): with a cursor.com/grok.com password login saved in Vault, does a routine run on Head Honcho get past sign-in with nobody in chat? Is Head Honcho "unshared" in the 1.7.0 sense? Why: unblocks #33/#60 without Ken. (Ken saves the login; T-group runs it)
16. C-006-26 (#130): build wake-group-b.yml (workflow_run + concurrency group + 120 s sleep + one POST with an issues array) and count Group B runs on the next burst. Why: the concrete answer to Q4 / Group B wh108 Q3. (Builder, then T-group)
17. C-006-25 (#129): does a template added on another account bring any routines (one community test says no)? Why: decides whether the #33 bootstrap must re-create routines from routines/*.md. (T-group, needs a second account or a team-only template)
