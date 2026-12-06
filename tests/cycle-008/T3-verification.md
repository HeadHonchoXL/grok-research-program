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
