# Receipt: local-fixtures-match-ci

Date: 2026-12-06 (Pacific)
Code commit: 2b5ab35 `build: local-fixtures-match-ci (code)`
build-ci run: https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47687894775 (conclusion success, checks result fail from an unrelated lint, see below)

## What was built
- `tests/fixtures/gh-stub/gh`: a fake `gh` that answers hn-watch-notify.sh's read calls (`issue list` HN watch / Look at:, `issue view`, `api .../comments`) from canned JSON, applying `--jq` with real jq; any write prints `gh-stub: would gh ...` and does nothing.
- `scripts/fixture-gh-capture.sh`: refreshes the canned JSON from live GitHub (1 HN watch issue, 3 Look at: issues #109/#110/#111, their labels/state and comment bodies).
- `tests/run-fixtures.sh`: `FIXTURE_OFFLINE=1` puts the stub first on PATH and prints `offline: gh stubbed from tests/fixtures/gh-stub`.
- `tests/fixtures-offline-test.sh`: picked up by run-all.sh; runs the fixtures offline, fails if the stub is not used, if a dry run tries a gh write, or if any fixture fails.

## What differed
On this commit the box's live run already passes 4/4: the earlier box-only failures (hn-109-forced, hn-111, hn-climb) came from the missing `.env` copy and shared fixed /tmp scratch names, fixed in 36decd4 (hn-109-forced-fixture-red). The remaining difference between box and CI is live issue data, which the offline mode now pins.

## Commands and output
```
$ FIXTURE_OFFLINE=1 bash tests/run-fixtures.sh      # box
offline: gh stubbed from tests/fixtures/gh-stub (/workspace/hh-builds/local-fixtures-match-ci/tests/fixtures/gh-stub/gh)
PASS hn-109-forced / PASS hn-109 / PASS hn-111 / PASS hn-climb
fixtures: 4 passed, 0 failed, 0 skipped
$ bash tests/run-fixtures.sh                        # box, live gh
fixtures: 4 passed, 0 failed, 0 skipped
$ bash tests/fixtures-offline-test.sh               # box
offline fixtures: PASS (exit 0)
```
build-ci 47687894775 log:
```
offline: gh stubbed from tests/fixtures/gh-stub (/home/runner/work/grok-research-program/grok-research-program/tests/fixtures/gh-stub/gh)
fixtures: 4 passed, 0 failed, 0 skipped
offline fixtures: PASS
| `tests/fixtures-offline-test.sh` | PASS | 0 | 1s |
| `tests/run-fixtures.sh` | PASS | 0 | 3s |
webhook HTTP status: 200
```
Local 4/4 matches build-ci 4/4.

## Not mine, still red
`tests/validate-test.sh` FAIL in the same run: actionlint SC2016 at `.github/workflows/issue-ops-build.yml:106` (from another builder's change). Added as backlog item `issue-ops-build-sc2016-again`.
