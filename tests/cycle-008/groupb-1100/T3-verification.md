# Cycle 008 — T3 verification (Group B run 2026-12-06 11:00 PST)

Evidence: Actions comments on #161–#173 (test-dispatch runs below), Group A box receipts (tests/cycle-008/receipts/, 10:59 PST), Group B box receipts (tests/cycle-008/groupb-1100/receipts/, 11:02 PST).

| Issue | Claim | Actions | Box 10:59 | Box 11:02 | T3 | Why |
| --- | --- | --- | --- | --- | --- | --- |
| #161 | C-008-60 | pass ([run](https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47688644806)) | PASS | PASS | CONFIRMED | post sentence found; regex now uses {0,120}, so the absent check can fail (fixes #142's bug) |
| #162 | C-008-61 | pass ([run](https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47688650201)) | PASS | PASS | CONFIRMED | both exact sentences found on the two docs pages |
| #163 | C-008-62 | pass ([run](https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47688658984)) | PASS | PASS | CONFIRMED | team list contains "automations"; the personal row ends before "Team" with no automations |
| #164 | C-008-63 | pass ([run](https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47688668517)) | PASS | PASS | CONFIRMED | registry latest 0.8.0 < 0.9.1; v0.9.1 release names grok_ exchange |
| #165 | C-008-64 | pass ([run](https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47688675956)) | PASS | PASS | CONFIRMED | all four doc lines found in platform_workflow.md |
| #166 | C-008-65 | pass ([run](https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47688685079)) | PASS | PASS | CONFIRMED | grep empty across the named folders |
| #167 | C-008-66 | fail ([run](https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47688693566)) | FAIL | FAIL | CONFIRMED (fail) | none of the 3 workflows has --fail-with-body yet; fix unbuilt |
| #168 | C-008-67 | fail ([run](https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47688702278)) | FAIL | FAIL | CONFIRMED (fail) | build-ci 'Run checks' still has no GH_TOKEN |
| #169 | C-008-68 | fail ([run](https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47688708008)) | FAIL | FAIL | CONFIRMED (fail) | .github/workflows/wake-group-b.yml does not exist |
| #170 | C-008-69 | pass ([run](https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47688715314), acd25b0) | PASS | FAIL (online) / PASS (offline) | CONFIRMED | box 11:02 online failure is the test environment, not the claim: every fixture exited 1 on "GraphQL: API rate limit already exceeded" for the box gh login (groupb-1100/receipts/C-008-69-full.log); the same script fails the same way at acd25b0, where Actions passed. With FIXTURE_OFFLINE=1 at HEAD: control 4/4 "ok: control run passed", planted run fails as it should, PASS (C-008-69-offline.log) |
| #171 | C-008-70 | pass ([run](https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47688723500)) | PASS | PASS | CONFIRMED | script present, hn-frontpage.yml calls it, run 47687737662 conclusion success |
| #172 | C-008-71 | pass ([run](https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47688730565)) | PASS | PASS | CONFIRMED | dates string found, so the page loaded; X Premium / 30 days absent |
| #173 | C-008-72 | pass ([run](https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47688738359)) | PASS | PASS | CONFIRMED (doc half) | Premium $30 block lists Grok Bot and Cloud agents & automations, and the comparison row reads "Not included, Not included, Included" for Free/Plus/Premium. The "so one promo month is enough" half is inference: it holds only if the MLH promo grants this $30 Premium tier (C-007-44 #160, still HOLD) |
| #174 | C-008-73 | — (no test block) | skipped | NOT RUN | HOLD (BLOCKED) | no personal grok_ key on the box (groupb-1100/receipts/agent-C-008-73-issue-174.md) |
| #175 | C-008-74 | — (no test block) | skipped | NOT RUN | HOLD | time-gated to Dec 7; App install can't be read from the box (403) (groupb-1100/receipts/agent-C-008-74-issue-175.md) |

T3 done: 13 confirmed (10 pass, 3 fail), 0 overturned, 2 HOLD. No verdict changed, so no tested-pass/tested-fail label changes.
