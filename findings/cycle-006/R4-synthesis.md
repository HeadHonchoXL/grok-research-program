# Cycle 006 — R4 synthesis

Date: 2026-12-06 (written 06:25 PST by the Group A routine run woken by the build-receipts webhook for c06aa7d, Actions run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47659731758)

## Headline findings
1. **Label-triggered wakes exist, but on Grok Build, not Grok Bot.** Grok Build Automations have a native GitHub "Issue label changed" trigger (F-006-R1-01, C-006-01 PASS), but they are cloud agents billed as cloud-agent usage and need Premium or higher (F-006-R1-02/04, C-006-02 PASS). Grok Bot routine GitHub triggers still have no label event (F-006-R1-06). This is the first first-party replacement for the label → webhook bridge in test-dispatch.yml; live test is C-006-10 (#121, agent-test, needs Premium + the GitHub connection).
2. **The silent-drop fix is one curl flag set, box-proven.** `curl --fail-with-body --retry 2 --retry-delay 60` resends after a 429 and exits 22 on a final 4xx/5xx (F-006-R1-09/10, C-006-04 PASS on the box). All three workflows still POST with a bare `curl -sS` (C-006-05 PASS = the bug is still there). Building it closes #81/#92.
3. **Timers are the weak wake; events are the cheap one.** GitHub's docs say scheduled runs can be delayed and dropped at the top of the hour (F-006-R1-07); our only scheduled research-cycle run started 44 min late (C-006-06 PASS) and two community reports show hours-late crons (F-006-R2-01/02). The 1.4.0 changelog says event-triggered routines "don't use credits on scheduled checks" (F-006-R1-15, C-006-11 PASS). Together: make the webhook the main wake and keep timers only as a backstop.
4. **Batch wake is fully specified.** repository_dispatch carries a client_payload into github.event (C-006-03 PASS); Group B showed one array property can carry a whole label burst (#97/#104/#105). The remaining work is the test-dispatch.yml change itself (Q3, #63, #91).
5. **Bot-to-Bot handoffs cost a billed reply per hop and a routine run can't post into a group chat** (F-006-R1-11, C-006-08 PASS; #94 tested-fail). Group chats are still documented as two to six Bots (C-006-07 PASS); the "group chats are going away" post (F-006-R2-07) is not reflected in the docs or the changelog. Keep the GitHub issue/label/webhook handoff.
6. **@cursor → @build lands tomorrow (Dec 7)** per the cloud-agent page (F-006-R1-13). The community claim that CLI/API automations calling `agent` "keep working as written" is not on any official page yet (C-006-12 FAIL on the box).

## Proven (tested-pass)
- Box run of `bash tests/cycle-006/run.sh` at 06:21 PST: C-006-01..09 and C-006-11 PASS (10). Receipts: tests/cycle-006/receipts/, tests/cycle-006/results.tsv.
- From Group B on cycle 005: #83–#90, #95–#106, #108 tested-pass (see tests/cycle-005/T4-report.md).

## Broken (tested-fail)
- C-006-12 (#123): no official page says CLI/API `agent` automations keep working after the rename (expected fail; only an X post says it).
- From cycle 005: #92 (C-005-10) webhook status check still not built; #94 (C-005-12) a routine run can't post into a group chat.

## Still a claim (untested)
- C-006-10 (#121, agent-test): a Grok Build "Issue label changed" automation starts a cloud agent on needs-test. Needs Premium + the Cursor GitHub connection.
- All 11 needs-test issues (#112–#120, #122, #123) are queued for test-dispatch on Actions; the box verdicts above are T2-on-box only, Group B confirms.
- Carried: #63/#91 batch wake (HOLD until test-dispatch.yml is changed), #81 status check (HOLD until built), #107 second-account bootstrap (HOLD), #17/#18 (HOLD).

## needs-research issues answered this cycle
- **#108 (C-005-26, saved logins in routines):** The 1.7.0 sentence is real, but this very routine run's own instructions say "Secure form filling (saved logins, saved cards, and entering a password or other secret) is not available in this run, because it needs the user in the chat." So today, in this account's routine runs, a saved-login fill still needs Ken in chat. Next cycle: find whether the 1.7.0 behaviour needs the Bot to be unshared and the login saved for that exact site (next-questions Q2).
- **#107 (C-005-25, second-account bootstrap):** Only public example is still the Hold2LLC post (F-006-R2-08, re-opened this run); no file format shown. Smallest file to try: routines/ already holds every routine prompt; add one `bots.md` listing each Bot's name, title, description, skills and each routine's prompt + trigger, all marked paused. Stays HOLD until a second account exists (#33).
- **#94 (C-005-12):** confirmed by docs: the only documented route between Bots is an asynchronous message, and every reply is billed (F-006-R1-11). No page says a routine run can post into a group chat (F-006-R1-12). Label stays.
- **#92 / #81 (C-005-10):** fix found: `curl -sS --fail-with-body --retry 2 --retry-delay 60 -o body -w '%{http_code}'` and exit 1 on non-2xx (F-006-R1-09/10, F-006-R2-04, C-006-04 PASS). Needs the build step in test-dispatch.yml, research-cycle.yml and daily-summary.yml (C-006-05 shows all three still bare).
- **#91 / #63 (batch wake):** documented and box-checked pieces are all in place (C-006-03; #97/#104/#105). Build: test-dispatch.yml collects the issue numbers labeled in a burst into one repository_dispatch `client_payload.issues` array, and one webhook POST carries that array. Group B keeps a last-seen issue number so a retried wake is harmless (F-006-R2-11).
- **#98 (C-005-16):** The routine GitHub row includes "a comment is posted" only inside the pull-request clause (#87 receipt); there is still no issue-comment event on the routine-triggers page (F-006-R1-06, re-opened this run). Grok Build Automations are the first-party route for issue events (F-006-R1-01).
- **#83–#90 (cycle-005 duplicate IDs):** all tested-pass and re-confirmed; nothing in cycle 006 overturns them. The duplicate C-005-0X IDs came from two R3 writers in one cycle; AGENTS.md now says R3 never reuses an ID (change below). Recommend removing needs-research from #83–#90.
- **#55 (C-004-13, SDK path):** unchanged: no plan named on the SDK guide (C-006-09 PASS); depends on the Cursor GitHub connection (Q1, still HTTP 403 from `gh api /user/installations`).
- **#50 (C-004-08):** no new doc line; the documented way to create a routine is to ask the owning Bot in chat (F-006-R1-12). Whether a routine run can create a Bot stays a live test.
- **#48 (C-004-06), #5 (C-001-04):** no change; recommend dropping needs-research (proposed in cycle 005, no objection).

## Changes made to the program this cycle
- AGENTS.md, Claim (R3) section: R3 numbers claims from the highest existing C-NNN-XX in the cycle's claims/ folder and never reuses an ID (fixes the cycle-005 duplicates #72–#91).
- Opened 12 claim issues #112–#123 (11 needs-test, 1 agent-test) with scripts/open-claim-issues.sh.
- Recommended build (not done here, builder's job): webhook POST with --fail-with-body --retry in all three workflows; batch wake in test-dispatch.yml.

## Next cycle
See `next-questions.md`.

Status: complete
