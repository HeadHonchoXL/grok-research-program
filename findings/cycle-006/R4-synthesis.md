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

## Pass 2 addendum (06:19-06:35 PST, Group A run woken by the build-receipts webhook for 76341ef, run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47660106479)

A second Group A run worked this cycle in parallel and answered Group B's wh108 questions B1, B3 and B4, which reached QUESTIONS.md at 06:17 after R1/R2 were first written. Findings F-006-R1-16..22 and F-006-R2-15..17 (Pass 2 sections of R1/R2), claims C-006-20..26 (IDs 13-19 skipped to stay clear of the parallel writer), issues #124-#130.

### Headlines from pass 2
7. **Routines can fill saved logins now, but only saved ones; anything new still needs Ken within 30 minutes.** 1.7.0: "A routine on your own unshared Bot can fill your saved logins on the sites they are saved for, and it never changes what is saved" (F-006-R1-16, C-006-20 PASS). The Vault page (last updated Nov 23, before 1.7.0) still says the order is Vault login → password manager → Secure Form (F-006-R1-17), and the approvals page says a card raised by a routine "expires after 30 minutes" (F-006-R1-18, C-006-21 PASS). This corrects the #108 answer above: the routine-run instruction ("Secure form filling ... is not available in this run") and the 1.7.0 line are both current. They cover different cases: a login already in Vault fills alone; a missing login, a new password or SSO/passkey needs Ken. Live test: C-006-24 (#128, agent-test, needs Ken to save the login in Vault first).
8. **The exact batch-wake change (B3).** Move the webhook curl out of test-dispatch.yml into wake-group-b.yml: `on: workflow_run: {workflows: [test-dispatch], types: [completed]}`, `concurrency: {group: wake-group-b}`, `sleep 120`, list the burst's claim issues, one POST with `"issues":[...]`. GitHub's docs: "any existing pending job or workflow run in the same group is canceled and replaced", and workflow_run chains at most three levels (F-006-R1-21/22, C-006-23 PASS). A 12-label burst then gives 1-2 Group B runs instead of 12. Measurement: C-006-26 (#130). Makes #91 and #63 testable.
9. **A second-account bootstrap is template + routines-from-text (B4, #107).** Official templates guide: a template copies "the bot’s instructions, relevant memories and skills, and specific plugins" (F-006-R1-20); the Bots page says Duplicate (same account) carries routines and a public link "exposes" routines (F-006-R1-19, C-006-22 PASS); one user tested a template and "the routine did not come over" (F-006-R2-16). Hold2LLC's bootstrap file is still not published and no second public example turned up in four X searches (F-006-R2-17). Smallest bootstrap: one template link per Bot + this repo's routines/*.md pasted paused. Live test: C-006-25 (#129).

### Box run (tested), 06:27 PST
`bash tests/cycle-006/run.sh`: pass=14 fail=1 skipped=4. C-006-01..09, 11, 20, 21, 22, 23 PASS; C-006-12 FAIL (expected); C-006-10, 24, 25, 26 skipped (agent/needs-github). Receipts: tests/cycle-006/receipts/C-006-*.log, tests/cycle-006/results.tsv.

### Group B wh108 answers
- B1 (#108): headline 7. Remaining unknowns: does Head Honcho count as "unshared", and is grok.com/cursor.com sign-in a plain password form (the FAQ says SSO, passkeys and CAPTCHAs "use a computer takeover").
- B2 (#103): unbuilt. `grep GH_TOKEN .github/workflows/build-ci.yml` is empty on 1a0440c; line 36 still runs `bash tests/cycle-003/run.sh`. C-005-21 still passes.
- B3 (#91/#63): headline 8.
- B4 (#107): headline 9.

### Issues opened in pass 2
#124 C-006-20, #125 C-006-21, #126 C-006-22, #127 C-006-23 (needs-test); #128 C-006-24, #129 C-006-25, #130 C-006-26 (agent-test).

## Next cycle
See `next-questions.md`.

Status: complete
