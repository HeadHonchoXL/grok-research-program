# Receipt: bump-test-live-issue-from-hot

Date: 2026-12-06 (Pacific)
Woken by: build-ci webhook (pass) for 839bae3 "build: ci-tests-dir-runner (code)", run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47685771977

## What changed
Code landed earlier in commit 0672196 ("build: bump-test-live-issue-from-hot", already on main) but had no receipt and the backlog line was still open. This run verifies it and checks it off.
- `tests/bump-look-at-test.sh`: the live-copy check now picks its issue from `$BUMP_ISSUE` if set, else the newest open `hot`-labeled "Look at:" issue (`gh issue list -l hot --state open`), else falls back to #109. It prints `live issue: #N (<source>)` so every build-ci log names the chosen issue.
- `build-ci.yml` passes `GH_TOKEN` to the test step so `gh issue list` works on Actions.

## Local run (on the box)
```
$ bash tests/bump-look-at-test.sh
live issue: #109 (newest open hot Look at: issue)
...
bump-look-at test: PASS
$ BUMP_ISSUE=111 bash tests/bump-look-at-test.sh
live issue: #111 (from BUMP_ISSUE)
PASS live: no unchecked line for #111 (exit 2 reported)
bump-look-at test: PASS
```
Current hot issues: `gh issue list -l hot --state all` -> #109 OPEN "Look at: The bitter lesson for agent memory".

## Actions run
build-ci https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47685771977 (result=pass), step "Test suite (tests/run-all.sh ...)":
```
2026-12-06T18:31:20Z live issue: #109 (newest open hot Look at: issue)
PASS fixture move / PASS fixture line count 1 / PASS fixture idempotent / PASS unknown issue exit 2
PASS live: no unchecked line for #109 (exit 2 reported)
bump-look-at test: PASS
| tests/bump-look-at-test.sh | PASS | 0 | 1s |
| tests/run-fixtures.sh | PASS | 0 | 2s |
```
Result: tested, passing. The hot issue was picked from the live label on Actions, not hard-coded.
