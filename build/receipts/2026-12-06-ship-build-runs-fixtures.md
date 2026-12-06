# Receipt: ship-build-runs-fixtures (2026-12-06)

Woken by: build-ci pass on bae1599 ("build: local-fixtures-match-ci", run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47688043280, would_close: []).

## What shipped
`scripts/ship-build.sh` now checks which files the push touches (commits vs origin/main, working tree, untracked). When any is `scripts/hn-*.sh` or under `tests/fixtures/`, it runs `FIXTURE_OFFLINE=1 bash tests/run-fixtures.sh` (gh stubbed, same issue data as build-ci) and refuses to push on FAIL, printing the PASS/FAIL rows and missing lines. `SHIP_FORCE_FIXTURES=1` runs the suite regardless. C-001-04 (validate.sh claim) is already covered by tests/validate-test.sh in the same gate, since cycle-003/run.sh has no --only flag.

## Commands and output (local, in /workspace/hh-builds/ship-build-runs-fixtures)

### 1. Clean: only scripts/ship-build.sh changed
```
$ SHIP_DRY=1 bash scripts/ship-build.sh .
ship-build: /workspace/hh-builds/ship-build-runs-fixtures on build/ship-build-runs-fixtures at 60356d8
ship-build: tests/validate-test.sh PASS
ship-build: tests/workflow-dup-keys-test.sh PASS
ship-build: no scripts/hn-*.sh or tests/fixtures/ change, fixtures skipped
ship-build: gate green, SHIP_DRY=1 so not pushing (1 commits ahead)
exit=0
```

### 2. Planted break: impossible line appended to tests/fixtures/hn-111.expect
```
$ echo 'this line cannot appear zz-planted' >> tests/fixtures/hn-111.expect
$ SHIP_DRY=1 bash scripts/ship-build.sh .
ship-build: /workspace/hh-builds/ship-build-runs-fixtures on build/ship-build-runs-fixtures at 60356d8
ship-build: tests/validate-test.sh PASS
ship-build: tests/workflow-dup-keys-test.sh PASS
ship-build: HN path touched, running fixtures:
  tests/fixtures/hn-111.expect
ship-build: tests/run-fixtures.sh FAIL (exit 1)
  PASS hn-109-forced
  PASS hn-109
    missing: this line cannot appear zz-planted
  FAIL hn-111
  PASS hn-climb
  fixtures: 3 passed, 1 failed, 0 skipped
ship-build: REFUSED to push (fix the lines above, then rerun)
exit=1
```
Push refused, exit 1. Plant reverted with git checkout.

### 3. Forced fixtures on a clean tree
```
$ SHIP_FORCE_FIXTURES=1 SHIP_DRY=1 bash scripts/ship-build.sh .
ship-build: /workspace/hh-builds/ship-build-runs-fixtures on build/ship-build-runs-fixtures at 60356d8
ship-build: tests/validate-test.sh PASS
ship-build: tests/workflow-dup-keys-test.sh PASS
ship-build: HN path touched, running fixtures:
  (forced by SHIP_FORCE_FIXTURES=1)
ship-build: tests/run-fixtures.sh PASS (fixtures: 4 passed, 0 failed, 0 skipped)
ship-build: gate green, SHIP_DRY=1 so not pushing (1 commits ahead)
exit=0
```

## Shipped with
`bash scripts/ship-build.sh ship-build-runs-fixtures` -> SHIPPED ec1ae85 to main; build-ci run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47688245167
