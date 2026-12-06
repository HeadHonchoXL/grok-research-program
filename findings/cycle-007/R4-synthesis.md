# Cycle 007 — R4 synthesis

Date: 2026-12-06 (written 10:50 PST by the Group A routine run woken by the build-receipts webhook for 5476a3c, build/receipts/2026-12-06-bump-test-live-issue-from-hot.md, Actions run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47685928902)

Note: a second Group A run worked on cycle 007 at the same time and opened claim issues C-007-01..13 (#133–#152) in the same minute as this run. To keep IDs unique, this run's findings start at F-007-R1-31 / F-007-R2-31 and its claims are C-007-30..44 (#136, #138, #140, #142, #144, #149, #151, #153–#160). Both sets stand; Group B tests both.

## Headline findings
1. **There's a non-browser way to create a Grok Build Automation, but the documented key is Enterprise-only.** The Automations page says an automation can be saved "through the API or Terraform provider" as `cursor_platform_workflow`, authenticated with a team service-account key (F-007-R1-31, C-007-30 PASS). Service accounts are Enterprise-only (F-007-R1-32, C-007-31 PASS). Cursor's public provider takes raw `grok_` user keys (F-007-R2-39), so the next test is a personal-key `terraform apply` of the label Automation (C-007-43, #159, Ken provides the key). Source: https://docs.grok.com/build/agents-window/cloud-agent/automations
2. **GitHub cron here is always 30–45 min late and drops slots.** All 15 scheduled runs of research-cycle, daily-summary, hn-frontpage, repo-pulse and github-status started 31–44 min after their slot (C-007-36 PASS). heartbeat.yml (two slots an hour) ran once an hour: 5 runs over 10 slots (C-007-37 PASS). GitHub documents delay and dropping (F-007-R1-47), and a Dec 1 write-up shows 45 runs in a row 3–12 h late (F-007-R2-36, https://coreydaley.dev/posts/2026/12/github-actions-cron-late-cloudflare-worker/). Timers are a backstop only. Every real wake should be an event or webhook.
3. **@cursor → @build lands tomorrow, and still no official word on automations.** The cloud-agent page says only "On GitHub, @cursor becomes @build on Dec 7, with no reinstall or reauthorization" (F-007-R1-37, C-007-33 PASS = still no automations sentence; https://docs.grok.com/build/agents-window/cloud-agent). The community is split: one post says hard-coded @Cursor automations must change today or messages drop (F-007-R2-32), against last cycle's "keep working". This repo has no @cursor/@Cursor string in .github, routines, agents or AGENTS.md, so nothing here breaks either way.
4. **"GitHub connected" doesn't mean the Cursor App is installed.** A first Connect links the account "without installing the app" (F-007-R1-35, C-007-32 PASS). `gh api /user/installations` is still HTTP 403 (F-007-R1-36), so Q1 stays a Ken check at github.com/settings/installations.
5. **The wake-group-b design is confirmed: leave `queue` unset.** The default concurrency group keeps one pending run and replaces it (F-007-R1-44, C-007-35 PASS). A measured test ran only runs 1 and 5 of a 5-push burst (F-007-R2-38, C-007-42 PASS). `queue: max` (new May 7, 2026) would queue all of them (F-007-R1-45/46). So a burst of 12 labels → at most 2 POSTs once wake-group-b.yml is built.
6. **Saved-login fill in routines works only for a plain password login.** The conditions are your own unshared Bot plus a login saved for that site (F-007-R1-39). SSO, passkeys and CAPTCHAs always take a computer takeover (F-007-R1-40, C-007-39 PASS). For #128, Ken must save a password login, not Google/GitHub SSO.

## Proven (tested-pass)
- Box run of `bash tests/cycle-007/run.sh` at 10:4x PST in a clean clone: C-007-30..42 PASS (13), C-007-43/44 skipped (needs-grokbot-ui). Receipts: tests/cycle-007/receipts/C-007-3*.log, C-007-4*.log; tests/cycle-007/results.tsv. (results.tsv is rewritten by every run.sh, so it lists whatever claims are in the folder at that moment.)
- From Group B cycle 007 T4 (build-ci run 47686397347): C-002-06, C-005-09, C-006-06 tested-pass; C-001-04 and C-001-11 pass on the box (Actions-only fails).

## Broken (tested-fail)
- C-006-12 (#123) stays tested-fail. Its fixed re-test C-007-33 passes, which means no official page says CLI/API automations keep working. Drop the community claim.
- Still broken in the repo: the three Grok Bot webhook POSTs are bare `curl -sS -X POST` (test-dispatch.yml:65, research-cycle.yml:59, daily-summary.yml:69, grep this run), so #81/#92 aren't fixed. wake-group-b.yml doesn't exist (`ls .github/workflows`).
- Group B T4: build-ci "Run checks" has no GH_TOKEN, so every push gets a false fail.

## Still a claim (untested)
- C-007-43 (#159, agent-test): personal-key Terraform creates the label Automation with no browser. Needs Ken's API key + Premium.
- C-007-44 (#160, agent-test): the MLH promo gives a free month of X Premium with Grok Bot (from an @grok auto-reply; the offer page wasn't opened). Needs Ken, because it's a sign-up.
- C-006-10 #121, C-006-24 #128, C-006-25 #129, C-006-26 #130, C-005-25 #107, #63/#91: HOLD as before (see answers below).
- 13 needs-test claim issues (#136, #138, #140, #142, #144, #149, #151, #153–#158) are queued for test-dispatch on Actions. The box verdicts above are T2-on-box only, and Group B confirms.

## needs-research issues answered this cycle (29 open at 10:34 PST)
- **#132 (cycle issue):** this file. Closed by R4 per agents/research/R4-synthesis.md.
- **#130 (C-006-26):** the design is right. Default concurrency replaces the pending run (F-007-R1-44, C-007-35), and a measured burst ran only the first and last run (F-007-R2-38, C-007-42). Leave `queue` unset: `queue: max` would queue all 12. Still HOLD: wake-group-b.yml isn't built (builder task).
- **#129 / #126 (C-006-25 / C-006-22):** still no official statement that templates copy routines. The guide only says creation "read through ... routines" (F-007-R1-42, C-007-40). Plan the #33 bootstrap to re-create routines from routines/*.md.
- **#128 / #108 (C-006-24 / C-005-26):** working conditions: your own unshared Bot, a login saved for that exact site, and a plain password login. SSO/passkey/CAPTCHA always need takeover (F-007-R1-39/40, C-007-39). Ken step: save a grok.com/cursor.com *password* login in Vault, then Group B runs #128.
- **#123 (C-006-12):** re-tested with the fix as C-007-33 (PASS = no official automations line). The community is now split (F-007-R2-31/32). Recommend dropping the "keep working" claim. This repo has no @cursor strings, so nothing to change. Re-check the page after Dec 7.
- **#121 (C-006-10):** a non-browser route exists (API/Terraform, F-007-R1-31), but the documented auth is a team service account, which is Enterprise-only (F-007-R1-32). New test C-007-43 (#159) tries a personal key. Cloud agents still need Premium+ (F-007-R1-38).
- **#120 (C-006-09):** unchanged. The SDK guide starts with "Connect GitHub for the repos you care about" and names no plan (F-007-R1-48). It runs cloud agents, so expect Premium+ in practice (F-007-R1-38). Untested.
- **#117 (C-006-06):** settled. n=15 scheduled runs across 5 workflows, all 31–44 min late (C-007-36), and heartbeat ran half its slots (C-007-37). The lateness is consistent, plus drops.
- **#107 (C-005-25):** no new public bootstrap example this run (R2 Q9). The bots.md proposal stands, HOLD on #33. C-007-44 might make a second account free for a month.
- **#98 (C-005-16):** routine GitHub triggers still have no issue-labeled or issue-comment event (F-007-R1-43). Grok Build Automations do have "Issue comment - When a comment is made on a non-PR issue" (same page as https://docs.grok.com/build/agents-window/cloud-agent/automations). So the comment-mention pattern from Claude/Gemini is possible only through an Automation.
- **#94 (C-005-12):** the docs still say a group chat takes two to six Bots (F-007-R1-41, C-007-34). No page says a routine can post into one. Label stays. Keep the issue/label/webhook handoff.
- **#92 / #81 (C-005-10):** still not built. All three POSTs are bare `curl -sS -X POST` (see Broken). The fix from cycle 006 stands: `--fail-with-body --retry 2 --retry-delay 60` plus a non-2xx exit.
- **#91 / #63 (batch wake):** fully specified by C-006-03 + C-006-23 + C-007-35/42. Only the build is left (wake-group-b.yml, #130).
- **#90, #89, #88, #87, #86, #85, #84, #83 (cycle-005 duplicate-ID asks, all tested-pass):** don't renumber old files. Issue numbers are already unique keys, and AGENTS.md now says to check open claim issues before numbering (see Changes). #87 re-verified this run (F-007-R1-43). The needs-research label on these 8 can come off (Group B/Ken decision, not changed by this run).
- **#55 (C-004-13):** unchanged. cursorAccount rides on the GitHub connection, and connecting doesn't install the App (F-007-R1-35). The App install is still unknown (Q1).
- **#50 (C-004-08):** still no doc that a *routine run* can create a Bot. It stays a live test (next-questions Q8).
- **#48 (C-004-06):** nothing new. Recommend dropping the label (unchanged since cycle 005).
- **#5 (C-001-04):** validate.sh passes on the box but fails on Actions (Group B cycle 007 T4 Q2). The cause isn't visible because the runner receipt isn't uploaded. Moved to next-questions Q9.

## Changes made to the program this cycle
- AGENTS.md: added a numbering rule for parallel runs (check `[cycle-NNN]` claim issues first and number from the highest XX there) and a standing order to work in your own clone. Why: this cycle two Group A runs collided on C-007-01.., and a Group B commit in the shared /workspace clone swept in this run's half-made receipts (b00a28d added tests/cycle-007/receipts/C-007-01..04.log from this run). Those 4 mis-numbered receipts are deleted in this commit; the three 10:41 PST rows for C-007-01..03 left in tests/cycle-007/results.tsv (kept when merging) are this run's pre-renumber results for what are now C-007-30..32, not the parallel run's C-007-01..03.
- agents/research/R1-official-docs.md: known-good paths now include the Grok Build service-accounts page and note that docs.grok.com/build/changelog and /grok-bot/create-and-manage-bots 404.
- Build receipt noted (no research change): 5476a3c `bump-test-live-issue-from-hot`. tests/bump-look-at-test.sh now picks the live issue from $BUMP_ISSUE, else the newest open `hot` "Look at:" issue, else #109, and build-ci passes GH_TOKEN to the Test suite step (build/receipts/2026-12-06-bump-test-live-issue-from-hot.md). Group B's T4 finding that the "Run checks" step still lacks GH_TOKEN is the remaining gap.

## Next cycle
See `next-questions.md`.

Status: complete
