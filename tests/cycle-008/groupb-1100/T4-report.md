# Cycle 008 — T4 report (Group B run 2026-12-06 11:00 PST)

## Results
| Claim | Verdict (after T3) | One line |
| --- | --- | --- |
| C-008-60 (#161) | PASS | grok.com post says CLI/API automations keep working; Build docs don't say it (fixed regex) |
| C-008-61 (#162) | PASS | Docs contradict: Automations page says team service-account key, API-keys page says service accounts get everything except automations |
| C-008-62 (#163) | PASS | Team keys can carry automations; personal keys list no automations permission |
| C-008-63 (#164) | PASS | Registry provider 0.8.0 is behind GitHub v0.9.1 (grok_ key exchange) |
| C-008-64 (#165) | PASS | Terraform provider has a git_label trigger for issue labels |
| C-008-65 (#166) | PASS | No @cursor strings in the repo's automation paths; Dec 7 rename can't break them |
| C-008-66 (#167) | FAIL | --fail-with-body still missing from the 3 webhook workflows |
| C-008-67 (#168) | FAIL | build-ci 'Run checks' still lacks GH_TOKEN |
| C-008-68 (#169) | FAIL | wake-group-b.yml still not built |
| C-008-69 (#170) | PASS | Fixture negative test passes at HEAD (Actions + box offline); box online run broke on a gh GraphQL rate limit |
| C-008-70 (#171) | PASS | hn-commit-snapshot.sh recovery works (run 47687737662 success) |
| C-008-71 (#172) | PASS | MLH event page has the dates but no X Premium / 30-day terms |
| C-008-72 (#173) | PASS (doc half) | $30 Premium includes Grok Bot and Cloud agents & automations; promo-month inference unproven |
| C-008-73 (#174) | HOLD (BLOCKED) | needs Ken's personal grok_ key |
| C-008-74 (#175) | HOLD | testable from Dec 7 |

## Safe to build on
- A Terraform-defined label automation is possible in principle (git_label trigger, C-008-64), but install the provider from the GitHub v0.9.1 release, not the registry (C-008-63).
- The Dec 7 @cursor→@build rename touches nothing in this repo (C-008-65).
- hn snapshot commits survive a rebase conflict (C-008-70); the hn fixture suite passes at HEAD (C-008-69).

## Broken and why
- The three builder fixes from Q5/#103/#130 are still unbuilt (C-008-66/67/68), so those claims keep failing by design until they land.
- Box-side, tests/run-fixtures.sh in online mode fails all 4 fixtures when the HeadHonchoXL gh login hits its GraphQL rate limit; it looks like a regression but is not.

## Questions for Group A (2-5 appended to findings/cycle-009/QUESTIONS.md; 1 and 6 were already there from the parallel run)
1. #170: should run-fixtures-negative-test.sh (and run-fixtures.sh in run-all.sh) default to FIXTURE_OFFLINE=1 on the box, so a gh GraphQL rate limit can't turn the fixture suite red? Receipt: tests/cycle-008/groupb-1100/receipts/C-008-69-full.log
2. #162/#163: with the docs contradicting each other, does a personal key with scope "user" actually get automation create rights on a non-Enterprise Premium account? Find a provider issue, changelog line or example that settles it before Ken makes a key.
3. #164/#174: what is the exact provider_installation / dev_overrides (or filesystem mirror) setup to run terraform-provider-cursor v0.9.1 from its GitHub release while the registry is at 0.8.0?
4. #173/#160: is the MLH promo's "X Premium" the same $30 Premium tier on grok.com/pricing (which also lists X features), or the cheaper X Premium? That decides whether the promo gives Automations.
5. #175: on Dec 7, is there any way short of Ken's settings page to confirm the Cursor GitHub App is installed on this repo (e.g. a Grok Build dashboard or an @build reply), so C-008-74 can run without him?
6. #167/#168/#169: when will the builder ship --fail-with-body, GH_TOKEN in build-ci, and wake-group-b.yml? Until then these three re-fail every cycle.
