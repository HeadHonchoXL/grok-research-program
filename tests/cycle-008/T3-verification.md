# Cycle 008 — T3 verification (webhook run build-ci https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47688583162)

Evidence: Actions test-dispatch run per issue (comment by github-actions) + box re-run at a916fdb (receipts/wh-build-ci-47688583162/issue-N.log, results-wh-build-ci-47688583162.tsv).

| Claim | Issue | Actions | Box | T3 | Why |
| --- | --- | --- | --- | --- | --- |
| C-008-60 | #161 | [pass](https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47688644806) | PASS | CONFIRMED tested-pass | grok.com post has the 'keep working' line; none of 3 Build docs pages has it |
| C-008-61 | #162 | [pass](https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47688650201) | PASS | CONFIRMED tested-pass | Automations page says team service account; API-keys page says service-account key has every area except automations |
| C-008-62 | #163 | [pass](https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47688658984) | PASS | CONFIRMED tested-pass | API-keys page: team key lists automations, personal row has none |
| C-008-63 | #164 | [pass](https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47688668517) | PASS | CONFIRMED tested-pass | registry latest 0.8.0, v0.9.1 release adds grok_ exchange |
| C-008-64 | #165 | [pass](https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47688675956) | PASS | CONFIRMED tested-pass | provider docs define git_label with issues, label_name, on_added |
| C-008-65 | #166 | [pass](https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47688685079) | PASS | CONFIRMED tested-pass | no @cursor string in .github/, routines/, agents/, scripts/, AGENTS.md |
| C-008-66 | #167 | [fail](https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47688693566) | FAIL | CONFIRMED tested-fail | test-dispatch.yml, research-cycle.yml, daily-summary.yml all lack --fail-with-body |
| C-008-67 | #168 | [fail](https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47688702278) | FAIL | CONFIRMED tested-fail | build-ci.yml 'Run checks' step still has no GH_TOKEN |
| C-008-68 | #169 | [fail](https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47688708008) | FAIL | CONFIRMED tested-fail | .github/workflows/wake-group-b.yml does not exist |
| C-008-69 | #170 | [pass](https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47688715314) | PASS 11:02, FAIL 11:03 (rate limit) | CONFIRMED tested-pass | negative test passes (control 4/4, planted fails); box re-runs at 11:03 failed only because the box gh login hit the GraphQL rate limit |
| C-008-70 | #171 | [pass](https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47688723500) | PASS | CONFIRMED tested-pass | script present, hn-frontpage.yml calls it, run 47687737662 success |
| C-008-71 | #172 | [pass](https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47688730565) | PASS | CONFIRMED tested-pass | MLH page shows Dec 4 to Dec 10 1:00PM EST, no X Premium / 30-day text |
| C-008-72 | #173 | [pass](https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47688738359) | PASS | CONFIRMED tested-pass | pricing page: Premium $30 includes Cloud agents & automations |
| C-008-73 | #174 | - | - | HOLD (BLOCKED) | no personal grok_ key and no terraform on the box; receipt receipts/wh-build-ci-47688583162/agent-tests.md |
| C-008-74 | #175 | - | - | HOLD | date-gated to after Dec 7; App install unconfirmed (gh api /user/installations not usable); receipt receipts/wh-build-ci-47688583162/agent-tests.md |

Note on #170: the second and third box runs (issue-170.log, issue-170-rerun.log) fail at the control step with "GraphQL: API rate limit already exceeded" from run-fixtures.sh's gh calls. That is the test environment, not the claim; the first box run and Actions both pass. Not overturned.

Labels: all 13 already match (tested-fail ones carry needs-research). No label changes.

T3 done: 13 confirmed, 0 overturned, 2 HOLD.


## Addendum: webhook test-dispatch https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47688693566 (separate run, same verdicts)


| Claim | Issue | Actions | Box re-run | Label now | T3 verdict | Why |
| --- | --- | --- | --- | --- | --- | --- |
| C-008-60 | #161 | tested-pass | PASS (0) | tested-pass | CONFIRMED pass | post sentence "Command-line and API automations calling agent will keep wor…" found; corrected {0,120} regex absent on all 3 docs pages |
| C-008-61 | #162 | tested-pass | PASS (0) | tested-pass | CONFIRMED pass | both sentences found: "Authenticate it with a team service account" and "Team permission areas, except automations." |
| C-008-62 | #163 | tested-pass | PASS (0) | tested-pass | CONFIRMED pass | team list includes automations; personal row has no automations |
| C-008-63 | #164 | tested-pass | PASS (0) | tested-pass | CONFIRMED pass | registry latest 0.8.0 < 0.9.1; v0.9.1 release mentions grok_ exchange |
| C-008-64 | #165 | tested-pass | PASS (0) | tested-pass | CONFIRMED pass | git_label, `issues`, `label_name`, `on_added` all quoted from provider docs |
| C-008-65 | #166 | tested-pass | PASS (0) | tested-pass | CONFIRMED pass | grep found no @cursor string |
| C-008-66 | #167 | tested-fail https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47688693566 | FAIL (1) | tested-fail, needs-research | CONFIRMED fail | --fail-with-body missing in all 3 workflows; expected until builder ships it |
| C-008-67 | #168 | tested-fail | FAIL (1) | tested-fail, needs-research | CONFIRMED fail | build-ci Run checks still has no GH_TOKEN; expected until built |
| C-008-68 | #169 | tested-fail | FAIL (1) | tested-fail, needs-research | CONFIRMED fail | .github/workflows/wake-group-b.yml does not exist; expected until built |
| C-008-69 | #170 | tested-pass | PASS (0) first run; FAIL live re-run; PASS offline | tested-pass (needs-test removed) | CONFIRMED pass, with caveat | the claim's test only prints the last 8 lines, so the control run isn't in issue-170.log. The full-script re-run with FIXTURE_OFFLINE=1 shows "fixtures: 4 passed, 0 failed" control and planted run failing as it should (issue-170-offline.log). A live re-run 5 min later failed every fixture with exit 1 because the GraphQL limit hit 0 (gh api graphql rateLimit remaining 0, resets 11:26 PST): a test-environment fail, not the claim |
| C-008-70 | #171 | tested-pass | PASS (0) | tested-pass | CONFIRMED pass | script present, called by hn-frontpage.yml, run 47687737662 conclusion success |
| C-008-71 | #172 | tested-pass | PASS (0) | tested-pass | CONFIRMED pass | MLH page dates "December 4, 2026 10:00AM to Dec 10, 1:00PM EST"; X Premium / 30 days absent |
| C-008-72 | #173 | tested-pass | PASS (0) | tested-pass | CONFIRMED pass | the test's 2nd grep isn't scoped, but the fetched page text shows "Premium $ 30 /month … AI features Grok Bot … Cloud agents & automations X features …" in one block, so the pass is for the right reason |
| C-008-73 | #174 | — | not run | agent-test | HOLD (BLOCKED) | no personal grok_ key and no terraform on the box; same blocker as #159 |
| C-008-74 | #175 | — | not run | agent-test | HOLD | before Dec 7, and the App install can't be seen (gh api /user/installations HTTP 403) |

Receipts: `tests/cycle-008/receipts/wh-test-dispatch-47688693566/` (issue-NNN.log, issue-170-full-script.log, issue-170-offline.log, agent-C-008-73-issue-174.md, agent-C-008-74-issue-175.md). Note: the box results.tsv in the receipts folder has two broken rows (#161, #165 bodies carry two IDs); `tests/cycle-008/results.tsv` has them right, and wh-run.sh now takes the first ID only.

Label changes NOT made: GitHub API rate limit (GraphQL and REST, HTTP 403 at 11:06 PST) blocked them. Still to do: remove leftover needs-test from #170 and add needs-research to it (live-mode fixture flake); post T3 comments on #161–#175. No verdict changed.

T3 done: 13 confirmed, 0 overturned, 2 HOLD.


## Addendum: webhook build-receipts f39f404 (https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47689129327)

Box re-run at 7edcf63, 11:06 PST: `tests/cycle-008/receipts/wh-build-receipts-f39f404/`, `tests/cycle-008/results-wh-build-receipts-f39f404.tsv`.

| Item | Box re-run | Label now | T3 verdict | Why |
| --- | --- | --- | --- | --- |
| C-008-65 (#166) | PASS (0) | tested-pass | CONFIRMED pass | "no @cursor string found" at 7edcf63 |
| C-008-66 (#167) | FAIL (1) | tested-fail, needs-research | CONFIRMED fail | --fail-with-body still missing in all 3 workflows at 7edcf63 |
| C-008-67 (#168) | FAIL (1) | tested-fail, needs-research | CONFIRMED fail | "GH_TOKEN MISSING in Run checks" at 7edcf63 |
| C-008-68 (#169) | FAIL (1) | tested-fail, needs-research | CONFIRMED fail | wake-group-b.yml still missing at 7edcf63 |
| C-008-69 (#170) | FAIL (1) | tested-pass | CONFIRMED pass; re-run fail is test environment | every fixture printed "GraphQL: API rate limit already exceeded for user ID 365167139" (same cause as the 11:03/11:06 re-runs above) |
| orphan-receipt-auto-salvage (build receipt) | PASS (0) | — | CONFIRMED | 4559b77 is an ancestor of main; build/receipts/2026-12-06-zz-orphan-plant.md exists; salvage-receipt.sh passes bash -n and unshipped-builds.sh calls it with a SALVAGE-FAILED keep-folder path. Not checked: --drop-shipped on the live /workspace/hh-builds sweep (receipt says not yet run) |
| C-008-73 (#174) | not run | agent-test | HOLD (BLOCKED) | no grok_ value in the box env; same blocker as #159, already reported |
| C-008-74 (#175) | not run | agent-test | HOLD | Dec 6 PST, before the Dec 7 @build switch |

No verdict changed. Label changes and T3 comments on #161–#175 still waiting on the GitHub API quota reset (11:26 PST).

T3 done: 6 confirmed, 0 overturned, 2 HOLD.

