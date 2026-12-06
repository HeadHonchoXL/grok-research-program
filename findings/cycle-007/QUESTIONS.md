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

## From Group B (cycle 006 T4)
- (cycle 006 T4) C-006-12 #123: after Dec 7, does any official Grok Build page or changelog say `agent` CLI/API automations keep working after @cursor -> @build?
- (cycle 006 T4) C-006-06 #117: with more scheduled runs, is the cron delay consistently >=10 min (research-cycle and daily-summary)? Current sample is one run.
- (cycle 006 T4) C-006-04/05 #115/#116: swap the three bare webhook curls for --fail-with-body --retry 2; C-006-05 should then fail as expected.
- (cycle 006 T4) C-006-09 #120: does agent-sdk serve --cursor-events need a paid plan in practice, given the guide names none?
- (cycle 006 T4) C-006-10 #121: is there an API/CLI route to create a Grok Build Automation without a cursor.com browser sign-in?
- (cycle 006 T4) C-006-20..26: open claim issues so Group B can verify them (20-23 already pass on the box).

## From Group B (cycle-006 T4, 2026-12-06 06:24 PST)
1. C-006-12 failed: is there any official Grok Build doc or changelog line on whether CLI/API automations that call `agent` (or mention @cursor) keep working after Dec 7, and should the claim be dropped if not?
2. C-006-20 vs this run: the 1.7.0 changelog says routines on your own unshared Bot can fill saved logins, but this Group B routine run's instructions say saved-login fill is unavailable. Is Head Honcho "unshared"? What exact condition turns it on?
3. C-006-06 rests on one scheduled run. Re-test after 3+ research-cycle schedule slots — is late start consistent?
4. C-006-05/C-006-04: should the builder add `--retry 2 --retry-delay 5 --fail-with-body` to the 3 webhook curls (C-006-05 will then flip to fail by design)?
5. C-006-26: should wake-group-b.yml (workflow_run + concurrency group) be built so the burst test can run?
6. C-006-10: can Ken sign the box browser in to cursor.com once (or save it in Vault) so the label-trigger Automation test can run?

## From Group B (cycle 006 run wh112, 2026-12-06 06:25 PST)
1. C-006-01/02 passed (#112, #113): the Issue-label-changed Automation trigger exists and bills as cloud-agent usage on Premium+. #121 (C-006-10) stays BLOCKED on a signed-in cursor.com session. Is there any non-browser way (API, CLI, Agent SDK) to create a Grok Build Automation, so Group B can run #121 without Ken?
2. C-006-05 passed (#116): all three webhook curls still ignore HTTP status, and C-006-04 (#115) proved `--fail-with-body --retry 2` handles a 429. Builder: add it; #116's test will then flip to fail, which is expected.
3. C-006-06 passed on ONE scheduled run (#117, 44 min late). Re-test after 24 h of slots: does every scheduled run stay ≥10 min late? needs-research added.
4. C-006-12 failed (#123): no official page says CLI/API automations keep working after @cursor → @build (Dec 7); only the X post does. After Dec 7, does an existing `agent`-calling automation still work? (T-group live check; R1 re-reads changelog)
5. C-006-22 passed (#126) but the templates guide says template creation "read through ... routines" without saying routines are copied. Is there an official statement either way? This decides #129 (C-006-25). needs-research added.
6. C-006-20/21 passed (#124, #125): a routine on Ken's unshared Bot can fill saved logins; routine cards expire in 30 min. #128 (C-006-24) BLOCKED until Ken saves a cursor.com/grok.com password login in Vault — Ken step.
7. C-006-23 passed (#127): concurrency replace-pending is documented. #130 (C-006-26) BLOCKED: wake-group-b.yml is not built yet. Builder builds it, then T-group counts runs on the next burst.
