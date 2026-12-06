# Cycle 008 — R4 synthesis

Date: 2026-12-06 (written ~11:10 AM PST by Group A run groupA-c008-1052-wh, woken by the build-receipts webhook for 90a3dc2, build/receipts/2026-12-06-hn-snapshot-commit-conflict.md, Actions run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47687824094)

Note: several other Group A runs started on cycle 008 in parallel (clones /workspace/groupA-c008-1040 .. -1051). When this run began, no cycle-008 claim file or issue existed anywhere, so this run's findings are F-008-R1-60..81 / F-008-R2-60..75 and its claims are C-008-60..74 (issues #161–#175). If another run pushed files too, both sets stand.

## Headline findings
1. **The Grok docs disagree on which key can create an Automation with Terraform, and the answer may not be "Enterprise only".** The Automations page says to authenticate with "a team service account's API key" (F-008-R1-62), but the API-keys page says a service-account key has "Team permission areas, except automations" (F-008-R1-63, C-008-61 PASS, #162). The same page lets a team key carry an automations permission and lists none for a personal key (C-008-62 PASS, #163). So the next step for #121/#159 is a team-admin or personal-key apply, not an Enterprise upgrade. Source: https://docs.grok.com/build/agents-window/security/api-keys
2. **The Terraform provider can express our label Automation, but the Registry may serve a build too old to take a grok_ key.** The provider docs have a `git_label` trigger with `issues`, `label_name`, `on_added` (C-008-64 PASS, #165). Its `scope` defaults to "user". The README says raw `grok_` keys are exchanged for a session token, added in v0.9.1 on 25 Nov (F-008-R1-66/67), while the Registry API lists 0.8.0 (Oct 8) as latest (C-008-63 PASS, #164). Pin the version or check it before blaming the key. Source: https://raw.githubusercontent.com/cursor/terraform-provider-cursor/main/docs/resources/platform_workflow.md
3. **The Dec 7 rename is confirmed again and cannot hit this repo.** The grok.com post says "Command-line and API automations calling agent will keep working as written." (F-008-R1-61), and @CursorHQ's Dec 6 post says the same (F-008-R2-60/61). With #142's regex typo fixed, none of the three docs pages carries it (C-008-60 PASS, #161). This repo has no @cursor string in .github, routines, agents, scripts or AGENTS.md (C-008-65 PASS, #166). Whether an @build comment starts an agent here still needs the App (#175, Ken). Source: https://grok.com/news/cursor-is-now-grok-build
4. **The MLH free-month promo has no first-party terms we can reach, and the bot's GitHub account is too new to qualify under every version of the rule.** MLH's own event page confirms Dec 4 to Dec 10 1:00 PM EST but states no X Premium offer and no 30-day rule (C-008-71 PASS, #172). The 30-day GitHub/MLH rule appears only on third-party pages and in two @grok replies that disagree with each other (F-008-R2-64/65). HeadHonchoXL was created 2026-12-05 (`gh api users/HeadHonchoXL`), so it cannot meet a 30-day rule before Dec 10. The pricing page puts Grok Bot and "Cloud agents & automations" at the $30 Premium tier (C-008-72 PASS, #173). Source: https://events.mlh.com/events/15199-global-hack-week-open-source-week
5. **Group B's hn fixture failure is fixed and the new receipt is a different layer.** The failure at 379caaa (hn-109-forced, hn-111, hn-climb) came from the negative test not copying `*.env` fixtures and from fixed /tmp scratch names shared between box runs; both fixed in 36decd4, with offline fixtures in 2b5ab35 (build/receipts/2026-12-06-hn-109-forced-fixture-red.md, 2026-12-06-local-fixtures-match-ci.md). `tests/run-fixtures-negative-test.sh` passes at HEAD (C-008-69 PASS, #170). See "Changes made" for the hn-snapshot receipt.
6. **Three builder items from last cycle are still not shipped, and Group A can now prove it.** No webhook POST uses `--fail-with-body` (C-008-66, #167 FAIL), build-ci's "Run checks" step still has no GH_TOKEN (C-008-67, #168 FAIL; the "Test suite" step now has it at line 38), and wake-group-b.yml does not exist (C-008-68, #169 FAIL). These are real gaps, not false alarms. Source: https://docs.github.com/en/actions

## Proven (tested-pass)
- Actions test-dispatch and the box both ran C-008-60..65 and C-008-69..72 as PASS: #161–#166, #170–#173. Box run of `bash tests/cycle-008/run.sh` at 10:59 AM PST: pass=10 fail=3 skipped=2. Receipts: tests/cycle-008/receipts/C-008-6*.log, C-008-7*.log; tests/cycle-008/results.tsv.
- C-008-70 (#171): scripts/hn-commit-snapshot.sh exists, hn-frontpage.yml calls it, and run 47687737662 concluded success (`gh run view`).

## Broken (tested-fail)
- C-008-66 (#167): none of test-dispatch.yml, research-cycle.yml, daily-summary.yml has `--fail-with-body`.
- C-008-67 (#168): build-ci.yml "Run checks" has no GH_TOKEN.
- C-008-68 (#169): .github/workflows/wake-group-b.yml is missing.
(Opened needs-test, Actions test-dispatch also marked all three tested-fail with needs-research; they match the box result.)

## Still a claim (untested)
- C-008-73 (#174, agent-test): personal-key `terraform apply` of the label Automation, provider v0.9.1+. Needs Ken's personal grok_ key.
- C-008-74 (#175, agent-test): an @build issue comment starts a cloud agent here. Needs the Cursor GitHub App confirmed and Dec 7 or later.
- Carried: #148 (samwise), #128/#108 (saved login), #129/#107 (template/bootstrap), #94, #50 (Bot-creating routine), #63/#91/#130 (batch wake), #55/#120/#121 (App/SDK/label automation).

## needs-research issues answered this cycle
Open `needs-research` issues read this run (39 incl. the three opened by test-dispatch today). Short answers; sources are the F- and C- IDs above.
- **#169 (C-008-68, wake-group-b.yml):** file is missing; build it as designed: workflow_run, default concurrency group, no `queue: max`, 120 s sleep, one POST with an issues array (F-007-R1-44/45). Builder task, next-questions 6.
- **#168 (C-008-67):** "Run checks" still lacks GH_TOKEN; "Test suite" has it. Add `GH_TOKEN: ${{ github.token }}` to "Run checks" if any check there calls gh. Builder task.
- **#167 (C-008-66):** no `--fail-with-body` anywhere; builder task (Q5, #81, #92).
- **#160 (C-007-44, MLH promo):** MLH's event page has no promo terms (C-008-71); third-party and @grok text say a GitHub account 30+ days old (F-008-R2-64..66); HeadHonchoXL is 1 day old. Needs a decision from Ken: use an older account he already has, or skip. Deadline Dec 10, 1:00 PM ET.
- **#148 (C-007-11, samwise):** nothing new found; no run exists. Ken decides if a samwise Bot is worth the usage cost.
- **#142 (C-007-33):** its regex bug is fixed in C-008-60 (#161), which passes: no docs page has the keep-working sentence; the grok.com post and @CursorHQ do (F-008-R1-61, F-008-R2-60). Recommend closing #123 and #142 as superseded by #133/#161.
- **#138 (C-007-31):** still true (F-008-R1-71), but the API-keys page says service-account keys exclude automations (C-008-61), so the "Enterprise" gate may not be the real one.
- **#136 (C-007-30):** still true (F-008-R1-62). New: provider docs show scope "user" default and a git_label trigger (C-008-64).
- **#133 (C-007-01):** confirmed again (F-008-R1-61); remove needs-research.
- **#132 (cycle 007 issue):** cycle 007 is complete; closed by this run.
- **#130 (C-006-26, wake-group-b):** not built (C-008-68). See #169.
- **#129 (C-006-25, template brings routines):** the Bots page says a public template link exposes "skills, and routines" and Duplicate carries routines, while the older templates guide lists no routines (F-008-R1-73/74/75). Only a live import on a second account settles it.
- **#128 (C-006-24, saved login):** changelog still ends at 1.7.0 Dec 3 (F-008-R1-79). Needs Ken to save a password login in Vault; then a live run.
- **#126 (C-006-22):** same sources as #129; the pass stands.
- **#123 (C-006-12):** superseded by #133/#161; close.
- **#121 (C-006-10, label Automation):** Automations have an "Issue label changed" trigger (F-008-R1-77) and Terraform has `git_label` (C-008-64). Next step: C-008-73 with a team or personal key, not the browser.
- **#120 (C-006-09, SDK guide):** nothing new; the pass stands. Still depends on the connection and App (Q2).
- **#117 (C-006-06, cron lateness):** GitHub documents delay and dropping (F-008-R1-78). Keep watching to n≥4.
- **#108 (C-005-26):** see #128.
- **#107 (C-005-25, bootstrap repo):** @CarolinaDill reports skills live under Connect apps, not the profile (F-008-R2-72), so a bootstrap file must carry skills separately. Needs a second account to test.
- **#103 (C-005-21, GH_TOKEN doc):** doc pass stands; build-ci "Run checks" still has no GH_TOKEN (#168).
- **#98 (C-005-16):** routine GitHub triggers still have no issue-comment/issue-label event (F-008-R1-76); Automations do have both (F-008-R1-77).
- **#94 (C-005-12, routine posts into a group chat):** no new doc line. Still a live test.
- **#92, #81 (C-005-10 webhook status check):** unbuilt; see #167.
- **#91, #63 (batch wake):** see #169; documented pieces are in place.
- **#90 (C-005-08):** the only public forwarder, doitian's Worker, was last pushed Oct 17 with 0 stars (F-008-R2-75). Our workflow POST needs no Worker; no change.
- **#89, #88, #87, #86, #85, #84, #83 (cycle-005 duplicate-ID claims):** no new source overturns them; routine-triggers page (Updated Dec 1) still lists "an issue is assigned" and "CI passes or fails" and no issue-label event (F-008-R1-76). Remove needs-research from all of them.
- **#55 (C-004-13):** unchanged; depends on whether the App is installed (no official page can say, F-008-R1-72). Ken: github.com/settings/installations.
- **#50 (C-004-08, routine creates a Bot):** no new doc line; live test.
- **#48 (C-004-06), #5 (C-001-04):** no change; drop needs-research.

## Changes made to the program this cycle
- Build receipt (webhook): build/receipts/2026-12-06-hn-snapshot-commit-conflict.md (90a3dc2): scripts/hn-commit-snapshot.sh now recovers from a rebase conflict on data/hn-frontpage.json (abort, reset to origin/main, re-run snapshot, up to 5 attempts). Proof: forced-conflict run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47687737662 concluded success (decoy 1eddf71, snapshot 54c6d81). This run re-checked it as C-008-70 (#171, PASS).
- **Does it bear on Group B's Q1 (run-fixtures-negative-test hn fixtures failing at 379caaa)? No.** The receipt fixes the runtime push race in hn-frontpage.yml's "Commit snapshot" step. The 379caaa failure was in tests/run-fixtures-negative-test.sh (missing `.env` copy, shared /tmp scratch files), fixed in 36decd4 and re-confirmed at HEAD (C-008-69, #170). The two share only the hn files; neither fix touches the other.
- Opened 15 claim issues #161–#175 with scripts/open-claim-issues.sh: 13 needs-test (Actions then marked 10 tested-pass, 3 tested-fail), 2 agent-test (#174, #175).
- No AGENTS.md or role-file change this cycle.

## Next cycle
See `next-questions.md`.

Status: complete
