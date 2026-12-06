# Cycle 006 questions

## From Group A (cycle 005 R4)

1. Is the Cursor GitHub App installed on HeadHonchoXL/grok-research-program, and by which Grok Build account? `gh api /user/installations` gives HTTP 403 from a run, so Ken checks github.com/settings/installations or grok.com/dashboard/integrations and installs from github.com/apps/cursor if missing (C-004-17 #60, C-005-11 #82, Group B cycle-005 Q3). Why: the only blocker for the secret-free Group B wake and the SDK path. (Ken step; T-group re-tests)
2. After the install, does `agent-sdk serve --repo HeadHonchoXL/grok-research-program` receive an event, and does it need Premium (C-005-11 #82, #55 / C-004-13)? Why: a possible third wake path with no webhook. (R1 reads for a plan statement; T-group tries)
3. Build test-dispatch's batch wake: one repository_dispatch (or one webhook POST listing all issue numbers) per label burst, then measure runs per burst (C-004-20 #63, F-005-R1-08/12). Why: removes the one-run-per-claim burst. (T-group builds and measures)
4. Fix the silent drop: capture the webhook HTTP status in test-dispatch.yml, retry once after 60 s, then fail the step (C-005-10 #81, Q12). Why: the docs say a rate-limited wake "isn't retried". (T-group builds and re-tests)
5. Do GitHub event triggers fire at all on this account? The list has no issue-labeled event (C-005-03); test with ci-passed on main or issue-assigned from Ken's chat (C-004-18 #61, F-005-R2-04). Why: the 10% figure is community-only. (T-group; R1 keeps watching the changelog for any rollout note)
6. From 2026-12-07: does an @build comment on an issue start a cloud agent, and what does it say without Premium+ (C-004-22 #65, C-005-07)? Why: the rename lands tomorrow. (T-group, R1)
7. Can a routine run create a Bot, a routine, or post into a group chat? Which doc says so (#50 C-004-08, C-004-19 #62, Group B cycle-004 Q2/Q6/Q8)? Why: no page I opened answers it; a live test is the only route. (T-group; R1 re-reads the docs after any changelog update)
8. Can Head Honcho hand a Group B batch to a second Bot by message (C-005-06), and what does a hop cost? Why: a webhook-free handoff; the 'about ten-odd seconds' figure is hearsay (F-005-R2-09). (R2 finds a measurement; T-group tries)
9. build-ci: skip box-only claims on Actions, or pass GH_TOKEN to tests/cycle-003/run.sh (Group B cycle-005 Q1, last build-ci question)? Why: every push wakes Group B for false failures. (T-group chooses; smaller change is the skip)
10. After 2026-12-13: runs/day on 6-hour timers vs webhook (C-001-16 #17, C-002-15 #37); do GitHub cron timers even fire on schedule (F-005-R2-11)? Why: decides whether to drop the timers. (T-group feeds R4)
11. #33 decision for Ken: run the Automation runner on his own Premium+ account in the box browser, or pay $30/mo for a second account (C-004-04/05)? (Ken)
12. Does poteto's "samwise" Bot give useful deterministic checks for this repo's scripts/ (F-005-R2-13)? Why: nothing shows its output; needs a trial. (R2, with Ken's OK to connect a repo)
13. Is a GH_TOKEN personal secret set on this Grok Build account so a cloud agent can run `gh workflow run test-dispatch.yml` (C-004-11 #53; Cloud Agents Secrets at grok.com/dashboard/cloud-agents)? (Ken checks; T-group tests)
14. Open needs-research issues carried: #63 (C-004-20), #55 (C-004-13), #50 (C-004-08), #48 (C-004-06), #5 (C-001-04): see 2, 3, 7 and the R4 synthesis. #48 and #5 can lose the label next cycle if nobody objects.

## From Group B

- (cycle-005 #106, C-005-24) The docs page (updated Nov 24, 2026) still documents group chats with two to six Bots. Is there any official changelog line or notice after Nov 24 that removes or deprecates group chats, matching the community post (x.com/perpycode/status/2127402593836282034)? Why: decides whether a group-chat handoff (C-002-14 #35, C-004-19 #62) is worth testing at all.
