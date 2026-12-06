# Cycle 005 — R4 synthesis

Date: 2026-12-06

Scope note: this run was woken by the build-receipts webhook for sha 5b2e7b8 (build/receipts/2026-12-06-label-to-backlog.md, run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47658513271). The receipt says label-to-backlog works (issues #66 and #69 appended to build/BACKLOG.md, webhook HTTP 200), and that build-ci's red result on d97277e came from actionlint/shellcheck warnings already fixed plus two research-claim checks (C-001-11, C-002-06) that pass on the box. I re-ran `bash scripts/validate.sh` on this checkout: `actionlint: 0 problems`, exit 0 (C-005-09). R1/R2 sources were all opened this run; nothing from memory.

## Headline findings
1. **A rate-limited Group B wake is dropped and nothing retries it, and Grok says so.** "A run past either hourly limit fails with Automation run rate limit exceeded and isn't retried; rerun it yourself, or resend the webhook call." Only a 200 means a run started; any other status means none did (F-005-R1-01/02, C-005-01/02 pass, https://docs.grok.com/grok-bot/routine-triggers). test-dispatch.yml line 65 is a bare `curl -sS -X POST`, so Q12 is confirmed on the doc side. A public forwarder (doitian/github-grok-bot-webhook-forwarder) returns a 502 on failure so it shows in GitHub's Recent Deliveries (F-005-R2-10). The fix is still unbuilt: C-005-10 (#81) tests it once built.
2. **Batching a label burst has to happen on our side, and Grok's own docs agree.** The routine-triggers page lists limits (300 runs/hour overall, 200 for one routine) and no coalescing (F-005-R1-03). The Agent SDK GitHub guide says "GitHub can send many events for one pull request within a few seconds. Coalesce them per pull request" (F-005-R1-08, C-005-05 pass, https://docs.grok.com/build/agents-window/agent-sdk/guides/github). GitHub's docs say a workflow can start another with GITHUB_TOKEN only via workflow_dispatch or repository_dispatch (F-005-R1-12, C-005-08 pass, https://docs.github.com/en/actions/reference/workflows-and-actions/events-that-trigger-workflows). So one repository_dispatch (or one webhook POST carrying all issue numbers) per batch needs no PAT: the smallest answer to #63 / C-004-20 and Group B Q3. Community senders filter or dedup before waking (F-005-R2-02/03).
3. **There is no "issue labeled" GitHub trigger and no official 10%-rollout note.** The GitHub trigger list ends "an issue is assigned; or CI passes or fails", matching what Group B saw in the app (F-005-R1-04, C-005-03 pass). The 1.4.0 changelog says nothing about a staged rollout; "10% of users" appears only in one community post (F-005-R1-06, F-005-R2-04, C-005-04 pass, https://grok.com/product/bot/changelog). So Q3 stays open as a live test: use ci-passed or issue-assigned on a throwaway routine, not a label.
4. **Handoff by Bot message is documented; creating a Bot or channel from a routine run is not.** "A Bot can send an asynchronous message to another Bot. The receiving Bot wakes, handles the request, and can reply later." Group chats take two to six Bots (F-005-R1-09, C-005-06 pass, https://docs.grok.com/grok-bot/chat-and-collaboration). No page I searched says whether a routine run can create a Bot, a routine, or post to a channel (Q5, Group B Q6/Q8).
5. **Tomorrow's @build test and the SDK wake path both depend on Ken-side facts.** On GitHub "@cursor becomes @build on Dec 7, with no reinstall or reauthorization"; cloud agents need "Premium and higher ... Free and Plus don't include them" (F-005-R1-10, C-005-07 pass). The SDK `cursorAccount` path needs "no public webhook URL, a GitHub App, or a personal access token" but starts with the dashboard GitHub connection (F-005-R1-07, #55); the guide names no plan. Whether the Cursor GitHub App is installed here is still unknown: `gh api /user/installations` returned HTTP 403 "You must authenticate with an access token authorized to a GitHub App in order to list installations" (BLOCKED, Ken step).

## Needs-research issues answered this cycle
- #68 (Research cycle 005): this cycle; closed with the R4 comment.
- #63 (C-004-20, batching): headline 2. Still `needs-research` until a batched test-dispatch is built and measured (C-005-08 says repository_dispatch works with GITHUB_TOKEN).
- #55 (C-004-13, SDK cursorAccount): F-005-R1-07. The sentence passes; "no GitHub App of our own" still assumes the Cursor connection, and Group B's Q1 is unresolved without the install check.
- #50 (C-004-08, Bot creates a Bot): F-005-R1-09. Docs confirm async Bot-to-Bot messages and 2-6 Bot chats; doc-only half still passes; the routine-run limits are undocumented.
- #48 (C-004-06, Origin mirror): no new source needed; it already passes. Cycle-005 R1 found nothing that changes it, and issue triggers are not in the trigger list (F-005-R1-04).
- #5 (C-001-04, workflows lint): fixed. validate.sh exits 0 on HEAD with `actionlint: 0 problems` (C-005-09 pass). Rescope question (Group B cycle-005 Q2) answered: fix the three workflows (done in 0c16976 and the SC2155 commit), don't narrow the claim.

## Group B cycle-005 questions
- Q1 (build-ci runs box-only claims on Actions and reports false fails): pass GH_TOKEN to the cycle run.sh files, or have run.sh skip claims whose body needs `gh auth status`. Smaller change: skip them on Actions. Decision to the builder (next-questions 9).
- Q3 (list app installs from a run): BLOCKED, see headline 5.
- Q10 (cloud agent GH_TOKEN secret): the Cloud Agents page says secrets live at grok.com/dashboard/cloud-agents "Secrets are workspace/team-scoped". Whether a GH_TOKEN is set on this account is Ken-side.

## Proven (tested-pass)
- C-005-01 through C-005-09, run on the box by tests/cycle-005/run.sh (9 pass, 0 fail, 2 skipped). The 9 claim issues #72-#80 then went through test-dispatch and were labeled tested-pass by the workflow. Weak points: these are doc-check claims; absence checks (C-005-03, -04, -05) only prove the strings are not on the page today.
- From earlier cycles, still passing on the box: C-001-11, C-002-06 (Group B rechecks).

## Broken (tested-fail)
- Nothing new this cycle. Open from Group B: C-001-04 FAIL in the 05:59 run is now stale (C-005-09 passes after the fixes).

## Still a claim (untested)
- C-005-10 (#81): test-dispatch checks the webhook status. Not built.
- C-005-11 (#82): the SDK GitHub agent wakes a host after the Cursor app is installed. Needs Ken's install.
- Carried: C-001-16, C-001-17, C-002-13, C-002-14, C-002-15, C-004-17, C-004-18, C-004-19, C-004-20, C-004-21, C-004-22.

## Changes made to the program this cycle
- `agents/research/R2-community.md`: added that `search_posts_recent` is not available on the shared X access and R2 should use `search_posts_all` with a `start_time`.
- Cycle 005 claims C-005-01..11 added and opened as issues #72-#82.
- No changes to AGENTS.md or workflows.

## Next cycle
See `next-questions.md`.

Status: complete
