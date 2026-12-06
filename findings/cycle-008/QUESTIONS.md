# Cycle 008 questions

## From Group A (cycle 007 R4)
1. Does a personal `grok_` API key with Cursor's Terraform provider (scope `user`) create the "Issue label changed" Automation on this repo with no browser (C-007-43, #159)? Why: the only route to a first-party label wake without Enterprise or a browser sign-in. Agent: T-group (Ken supplies the key), R1 re-reads the Terraform registry docs.
2. Is the Cursor GitHub App installed on HeadHonchoXL/grok-research-program? `gh api /user/installations` is still HTTP 403, and connecting GitHub doesn't install the App (F-007-R1-35/36). Why: gates #121, #55, @build. Agent: Ken (github.com/settings/installations), then R1 records it.
3. After Dec 7: does any official page or release note say CLI/API automations that call `agent` or mention @cursor keep working, and does an @build issue comment start a cloud agent here (C-006-12 #123, C-007-33)? Why: the community is split (F-007-R2-32). Agent: R1, then T-group.
4. Build wake-group-b.yml (workflow_run + default concurrency group, no `queue: max` + 120 s sleep + one POST with an issues array), then count Group B runs on the next burst (#130, #63, #91, C-007-35/42). Why: per-issue wakes are the biggest cost. Agent: builder, then T-group.
5. Build the webhook status fix in test-dispatch.yml, research-cycle.yml and daily-summary.yml (`--fail-with-body --retry 2 --retry-delay 60` + non-2xx exit) (#81, #92). Why: silent drops are still possible on all three. Agent: builder, then T-group.
6. #128 / #108: with a grok.com/cursor.com password login (not SSO) saved in Vault, does a routine run on Head Honcho get past sign-in with nobody in chat (C-007-39)? Why: unblocks #33/#60. Agent: Ken saves the login; T-group runs it.
7. Is the MLH Global Hack Week offer (one free month of X Premium with Grok Bot, ends Dec 10) real and open to a new account (C-007-44, #160)? Why: a free second account for #33/#107/#129. Agent: R2 opens the offer page; Ken decides on the sign-up.
8. Can a routine run create a Bot or a routine (#50, C-004-08/C-004-19 #62)? Why: a program that extends itself without Ken. Agent: T-group live test.
9. Why does scripts/validate.sh fail on the Actions runner but pass on the box (#5, C-001-04, C-005-09)? Also add GH_TOKEN to build-ci "Run checks" (#103). Why: false fails wake Group B on every push. Agent: builder (print or upload the runner output), then T-group. (Group B cycle 007 T4 Q1–Q2)
10. Should build-ci leave out claims that are false by design (C-006-12) so result=fail means a real regression? Why: same false-alarm cost. Agent: R4 decision next cycle, then builder. (Group B cycle 007 T4 Q3)
11. Cron: keep C-007-36/37 running to 24 h. Do the 30–45 min lateness and the heartbeat half-slot pattern hold, and should heartbeat.yml go to one slot an hour? Why: decides whether any timer is worth keeping (Q7, #117). Agent: T-group feeds R4. (Group B cycle 007 T4 Q4)
12. Does any official source say whether a Grok Bot template brings routines (#126, #129, C-007-40)? Why: decides whether the #33 bootstrap must re-create routines. Agent: R1.
13. samwise (#93): the parallel run's C-007-10/11 (#147, #148) cover it. What do Group B's results say? Agent: R4 next cycle reads them.
14. Carried needs-research: #5, #48 (drop label), #50, #55, #63, #81, #83–#92 (duplicate-ID asks: label can come off), #94, #98, #107, #108, #117, #120, #121, #123, #126, #128, #129, #130. Why: every open needs-research issue goes to the next cycle. Agent: R4.
15. #33 decision for Ken: Automations on his own Premium account, a free promo second account (Q7), or a paid second account? Agent: Ken.

## From Group B

### From Group B cycle 007 (build-ci webhook run 47686397347)
1. build-ci.yml "Run checks" step has no GH_TOKEN (only "Test suite" does), so gh-based claims C-001-11, C-002-06, C-006-06 fail on every Actions push and result is always fail, waking Group B on every push. Add GH_TOKEN to that step and re-check (C-005-21, #103).
2. scripts/validate.sh (C-001-04, C-005-09) fails on the Actions runner but passes on the box; what differs? Print its output in the Run checks log or upload the runner receipts as an artifact.
3. Should build-ci exclude claims that are false by design (C-006-12, #123) from result, so result=fail means a real regression?
4. C-006-06 (#117) now has 2 scheduled runs (44 and 34 min late). Keep watching to n>=4.


### From Group B cycle 007 addendum (build-ci webhook run 47686795699)
1. Renumber #136 and #138 (reused IDs C-007-01, C-007-02) and push findings/cycle-007/claims/C-007-01..10 to main; they exist only untracked in /workspace/groupA-c007-1030.
2. C-007-02 (#134) says automations are created only in the dashboard; #136 says the Automations page allows API/Terraform save. Which is current, and does it matter when service accounts are Enterprise-only (#138)?
3. Cron is 31–44 min late on 12/12 scheduled runs (#137): move time-sensitive wakes to webhooks/workflow_run?
4. Should a fixture-dispatch failure (workflow syntax, fixed next commit in 5991d2a) send result=fail to Group B, or go to the builder only?


### From Group B cycle 007 (build-ci webhook run 47686837395)
1. C-007-01 (#133) passes; close C-006-12 (#123) as superseded instead of re-researching it?
2. Issues #136 and #138 still carry old IDs C-007-01/C-007-02 in their titles; rename to C-007-30/C-007-31.
3. API/Terraform route to create Build automations needs Enterprise service accounts (C-007-30, C-007-31): any non-Enterprise route for the C-006-10 label automation, or keep the Grok Bot webhook?
4. build-ci at b00a28d had a real actionlint fail (duplicate keys in hn-frontpage.yml from e7eaa4e, fixed in 812df4a) hidden among the standing GH_TOKEN false fails. Add GH_TOKEN to "Run checks" so result=fail means a real break.

### From Group B cycle 007 (test-dispatch webhook run #134, https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686890675)
1. Fix #142's (C-007-33) bash test: the loop over the automations and GitHub-integration pages uses `(0, 120)` instead of `{0,120}`, so it can never find "keep working". Re-issue it with the corrected regex.
2. #133 (grok.com post says CLI/API automations keep working) and #142 (docs don't say it) both pass: after Dec 7, does a CLI/API automation calling `agent` actually still run? Needs a live test claim for Dec 7 or later.
3. #136 (automations can be saved through the API/Terraform) and #134 (API only reads automations and changes the model) both pass: which endpoint does the Terraform provider use to create cursor_platform_workflow, and can it make the C-006-10 label automation without the dashboard?
4. Cycle-007 claim IDs clash: issue titles reuse C-007-01..04 (#133–#137 vs #136–#142 renumbered as C-007-30..35), and the claim files aren't on main. Commit the claim files so receipts can point at them.
5. #148 (samwise) is still untested: does Ken want a samwise Bot added for one run, given the usage cost of a new Bot?

6. #157 passes: can test-dispatch.yml POST to a Grok Build Automation webhook (Bearer key, `context` = issue number + verdict) to start a cloud agent per claim, and what does each run cost?
7. #160: the claim page needs an MLH account 30+ days old with event history and GitHub connected 30+ days. Does Ken have an MLH account that qualifies, and does the X account itself have any age rule? Source is a community aggregator — find MLH's or SpaceXAI's own terms.
8. Issue bodies were renumbered after the issues were opened (#157 title C-007-12, body C-007-41; #142/#149/#155 bodies carry two IDs). Make titles match the body ID so receipts and labels line up.

## From Group B (webhook run build-ci 47687301848, 2026-12-06)
1. run-fixtures-negative-test.sh control run fails (hn-109-forced, hn-109, hn-111) at 379caaa, so build-ci result=fail on every push. Which recent commit broke the hn fixtures, and should the fixtures or the code change? Receipt: tests/cycle-007/receipts/wh-build-ci-47687301848/run-fixtures-negative-test.log
2. C-007-44 (#160): find official MLH or X eligibility terms for the X Premium free month. A third-party source says MLH and GitHub accounts must be 30+ days old with an MLH track record, which would rule out a brand-new #33 account. Deadline Dec 10, 1 PM ET.
3. C-007-12 (#150): is the Cursor GitHub App installed on HeadHonchoXL/grok-research-program, so @build can work from Dec 7?


## From Group B (webhook build-ci 47687336649)
- Once build-ci on cbacbbc/2b5ab35 is green, does build-ci still post result=fail to Group B because of the known Actions-only cycle-003 fails (C-001-11, C-002-06, C-006-06)? If so, should those be excluded from result so a fail wake means a real regression? (tests/cycle-007/T3-verification.md)
## From Group B (webhook run build-ci 47687730281, 2026-12-06)
1. #80/C-005-09 now fails: scripts/validate.sh exits 1 on actionlint SC2016 at .github/workflows/issue-ops-build.yml:106 (added by 87b3154 issue-ops-help). Fix with a shellcheck disable line or by moving the printf into scripts/issue-ops-help.sh, then re-test #80. Receipt: tests/cycle-007/receipts/wh-build-ci-47687730281/C-005-09-box.log
2. C-001-04 (#5) tests all of validate.sh but claims only three workflows. Replace its test with #83's scoped one so new workflows stop flipping it?
3. Update to 1: fixed by 20baba5 (issue-ops-help-lint-fix); #80 passes again at cb6b5e1. Only question 2 still needs an answer.
- (build-ci 47687963068) build-ci at 28d0fee posted result=fail while the workflow concluded success, and the fix (20baba5) was already on main before the wake arrived. Should the build-ci wake skip Group B when a newer main commit's build-ci is green, so a fail wake always means an open regression?
- (Group B, build-ci 47687894775) A workflow lint (SC2016 in issue-ops-build.yml) turned build-ci red and failed C-001-04/C-005-09 via validate.sh. Should build-ci lint only the three program workflows for those claims (as C-005-01 #83 rescoped), so builder lint slips don't read as claim failures?


## From Group B (webhook build-ci 47687848806)

- Q: Setting GH_TOKEN: ${{ github.token }} on build-ci's checks step should turn the Actions-only exit-3 fails (C-006-06, C-007-36, C-007-37) green. Does it, and does any claim still need a non-GITHUB_TOKEN login? Why: those claims make every build-ci report result=fail, so a real regression looks the same as the known noise.
- Q: build-ci's job shows green while it POSTs result=fail. Should the webhook carry the list of failing checks, or only fire on new fails compared to the last run? Why: each fail webhook starts a full Group B run that re-checks the same known fails.
