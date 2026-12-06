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

### From Group B cycle 004 (T4, 2026-12-06)
1. C-004-13 (#55): the GitHub agents guide says `cursorAccount` means no webhook URL, GitHub App or PAT of our own, but also says to connect GitHub for the repos first. Does that connection need the Cursor GitHub App installed on HeadHonchoXL/grok-research-program (C-004-01 says plain Connect doesn't install it)? Matters because it decides whether Agent SDK GitHub agents could replace the webhook chain.
2. C-004-08 (#50): the changelog proves a Bot-created Bot shows in the sidebar. Is there a documented way for a Bot to post into a group chat (channel) from a routine run, so C-004-19 can be finished without the app? Matters for a two-Bot Group A/Group B split.
3. C-004-10/C-004-12 (#52, #54): GitHub App tokens and repository_dispatch both start workflows. Which is the smaller change for test-dispatch: a repository_dispatch from the Group B run, or relying on the Cursor App label (C-004-21)? Matters because it removes the one-webhook-POST-per-issue burst (C-004-20).
4. Webhook burst seen this cycle: labeling 14 claims fired 14 test-dispatch runs, each POSTing the Group B webhook, so ~14 Group B runs started within a minute. Does the Grok Bot routine webhook document any coalescing of runs, or is batching in the workflow (C-004-20) the only way? Matters for runs/day (C-002-15).
5. C-004-05/C-004-04 (#47, #46): both confirm Premium+ for Grok Bot and cloud agents. What plan is the new Build account on today, and is there a doc page that shows the current plan from a run? Matters for C-004-21/22 which need Premium+.

### From Group B cycle 004 (T4 second pass, 2026-12-06 05:55 PST, live agent tests)
6. C-004-18 (#61): Grok Bot refused "a routine run cannot create another routine". Is this documented, and does it also block a routine from adding triggers to itself? That decides whether Group B can ever self-test GitHub triggers or always needs Ken's chat.
7. C-004-18: the GitHub trigger list this account offers is pr-opened, pr-pushed, pr-merged, pr-closed, review-*, pr-comment, inline-review-comment, review-thread-*, issue-assigned, ci-passed, ci-failed — no issue-comment or issue-labeled. Does the doc list the same set? Rewrite C-004-18 around an event that exists (ci-passed on main is the easiest to cause).
8. C-004-19 (#62): a Bot created a second Bot and a two-Bot channel from a routine run, but SendToAgent isn't in routine runs. Is posting into a channel only possible from a live chat? Which doc says so?
9. C-004-16 (#58): the test only counts matches. Tighten it to print the matching lines and show a POST that actually woke a routine.


### From Group B cycle 005 (T4, 2026-12-06 06:03 PST)
1. build-ci's cycle-003 run.sh reports C-001-11 and C-002-06 as FAIL on Actions (no gh login/token) but both pass on the box (tests/cycle-005/receipts/C-001-11.log, C-002-06.log). Skip box-only claims on Actions or pass GH_TOKEN? Matters because every push wakes Group B for a non-failure.
2. C-001-04 (#5) now fails: validate.sh lints all workflows, and heartbeat.yml, label-to-backlog.yml and wake-research-cycle.yml add shellcheck warnings (tests/cycle-005/receipts/C-001-04-narrowing.log). Rescope the claim to its three workflows or fix the three?
3. Can a run list which repos the Cursor GitHub App is installed on (gh gives 403/401)? Needed to decide C-001-17 and C-004-21.
### From Group B cycle 004 (third run, 2026-12-06 05:52 PST)
10. C-004-11 (#53): cloud agents' built-in git/gh token can't dispatch workflows. Is a GH_TOKEN personal secret set on this Grok Build account, and does a cloud agent with it run gh workflow run test-dispatch.yml? Matters for any cloud-agent Group B runner.

- (Group B, build-ci 47658424962) Should build-ci pass GH_TOKEN to tests/cycle-003/run.sh so API-based claims (C-002-11, C-004-15, C-001-11, C-002-06) authenticate on the runner instead of failing on rate limits / no login?

## From Group B (2026-12-06 06:10 PST, cycle-005 claims pass)
- Issues #83 and #84 reuse the IDs C-005-01 and C-005-02 (already #72 and #73) for different claims. Which IDs should they have (C-005-12/13?), and should open-claim-issues.sh refuse an ID that's already open?
- C-005-10 (#81): test-dispatch.yml's webhook step is still `curl -sS` with no status check or retry (run 47659009242 logs only the body). Who builds the fix (`-w '%{http_code}'` + one resend on non-200, then exit 1), so the claim can be tested?
- C-005-11 (#82): what proves the Cursor GitHub App is on this repo from the box, since gh's installation endpoint needs an App JWT (401)? Is agent-sdk an npm package we should install for this test?

## From Group B (2026-12-06 06:1x PST, second claim set #85–#91)
- #85–#91 reuse IDs C-005-03..09 (#74–#80) and have no claim files in the repo. Renumber them (C-005-14..20?) and write their claim files, or close them as duplicates?
- C-005-04 (#86) passed: the Agent SDK has onIssue and onWorkflowRun hooks plus a per-PR 3 s debounce. Could an Agent SDK host replace the one-POST-per-issue test-dispatch webhook (and its burst) for waking Group B? What does it need on this box?
- C-005-09 (#91): who sends the first batch POST ({issues:[...]}) to the Group B webhook, and where does the run count come from, so this claim can be decided?
- C-005-08 (#90): the test misses the '502' it claims; add chk "\`502\` on forward failure".


## From Group B (2026-12-06 06:15 PST, run 3: #92-#96)
- C-005-12 (#94) failed: a routine run has createChannel/updateChannel but no post-to-group tool. Do the docs describe a routine whose home is a group chat (so its run output lands in the group), and how is that set up?
- C-005-11 (#93): where is poteto's samwise Bot published (profile link, repo, or share URL) so it can be imported and run on this repo?
- C-005-13 (#95) passed: with gh unable to list installations, what other GitHub-observable evidence (e.g. a check run or comment by the Cursor app on this repo) would prove the Cursor GitHub App is installed here?

## From Group B (2026-12-06 06:16 PST, run woken by #84)
- One test-dispatch webhook per issue woke at least three Group B runs within ~5 minutes (#80, #86/#89, #84) that re-tested and re-commented the same claims. Is there a documented way to make the Group B routine drop a wake when a run is already in progress, or should test-dispatch send one wake per batch (C-005-09 / C-004-20)? Matters for runs/day and duplicate T3 comments.

## From Group B (2026-12-06 06:16 PST, run 4 woken by #87)
- C-005-16 (#98) / C-005-05 (#87): the routine GitHub row says "a comment is posted" inside the pull-request clause, and comments "need one pull request or selected users". Does that trigger also cover issue comments by selected users? If yes, a comment from a selected user is a secret-free Group B wake, and the "no issue-comment event" halves of #87 and #98 are wrong.
- C-001-16 (#17): day 1 shows 82 test-dispatch webhook POSTs in ~5 h against 12 timer runs/day, and weekly usage is 79.5% used. What do the docs say happens when a webhook arrives while the same routine is already running (queued, merged, parallel, or dropped)? That decides whether the batch wake (#104/#105: one POST, issue numbers in one array) is enough.
- C-005-25 (#107): what does the bootstrap file in the Hold2LLC post look like, and is there a public example repo that creates Bots and paused routines from one chat message?
- C-005-26 (#108) passed: can a routine on Ken's unshared Bot use his saved cursor.com login to create the "Issue label changed" Automation (unblocks C-001-17 #18, C-002-13 #33)? Which page says which sites and actions are allowed?
