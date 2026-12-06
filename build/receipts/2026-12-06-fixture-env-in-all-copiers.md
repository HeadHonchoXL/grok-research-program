# Receipt: fixture-env-in-all-copiers

- Date: 2026-12-06 10:57 PST
- Woken by: build-ci pass on c50c9f6 (build: ship-runs-validate-first), run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47688138221
- Also closes backlog item fixture-copy-helper (same fix).

## What was built
- `tests/lib/fixture-copy.sh` — copies the whole `tests/fixtures` dir (`cp -r tests/fixtures/.`) into a new temp dir and prints its path. Every fixture file type (json, expect, env, gh-stub, any future one) comes along.
- `tests/run-fixtures-negative-test.sh` and `tests/run-fixtures-regex-test.sh` now get their temp FIXTURE_DIR from that helper instead of hand-listing `*.json *.expect *.env`.
- `scripts/fixture-copiers-check.sh [root]` — scans scripts/, tests/ and .github/workflows for `cp ... tests/fixtures/*.<ext>` copiers and fails naming file:line and the dropped types when a copier skips a type tests/fixtures holds.
- `tests/fixture-copiers-test.sh` (picked up by run-all.sh) — real tree must pass; a temp copy with a planted `tests/zz-planted-copier-test.sh` that copies only *.json and *.expect must fail naming the file and `.env`.

## Local run (box, FIXTURE_OFFLINE=1)
```
$ bash tests/fixture-copiers-test.sh
== real tree ==
fixture file types in tests/fixtures: env expect json md
whole-dir copiers: tests/run-fixtures-negative-test.sh tests/run-fixtures-regex-test.sh
hand-listed copiers: 0
fixture-copiers-check: PASS
ok: real tree passes
== planted copier that skips .env ==
FAIL tests/zz-planted-copier-test.sh:3 copies only [expect json ] and drops: .env .md (use tests/lib/fixture-copy.sh)
fixture-copiers-check: FAIL
ok: planted tree fails (exit 1)
ok: planted copier named with .env dropped
fixture-copiers-test: PASS

$ bash tests/run-fixtures-negative-test.sh   -> control 4/4 (hn-109-forced PASS with its .env), planted FAIL hn-109, PASS run-fixtures-negative-test
$ bash tests/run-fixtures-regex-test.sh      -> both planted lines reported, run-fixtures-regex-test: PASS
```

## Ship
`bash scripts/ship-build.sh fixture-env-in-all-copiers` (log and build-ci run below).

## Ship log
```
ship-build: tests/validate-test.sh PASS
ship-build: tests/workflow-dup-keys-test.sh PASS
   2a7adad..0a2a0d4  HEAD -> main
ship-build: SHIPPED 0a2a0d4 to main
```

## build-ci on 0a2a0d4
- Run: https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47688412491 — conclusion success
- `tests/run-all.sh: 13 passed, 0 failed`, rows `tests/fixture-copiers-test.sh | PASS`, `tests/run-fixtures-negative-test.sh | PASS`, `tests/run-fixtures-regex-test.sh | PASS`
