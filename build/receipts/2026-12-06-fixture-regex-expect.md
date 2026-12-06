# Receipt: fixture-regex-expect (2026-12-06)

**What:** `tests/run-fixtures.sh` now understands two more `.expect` line types:
- `~<regex>` — extended regex (`grep -E`) that must match the notify output
- `!~<regex>` — extended regex that must NOT match

Also added `FIXTURE_DIR` (default `tests/fixtures`) so the suite can run against a copied/planted fixture folder.

New expect lines:
- `hn-109.expect`: `~seen-again count on #109: [0-9]+`, `~^- #[0-9]+ \[The bitter lesson for agent memory\]\(.*\) — [0-9]+ points`, `!~look-at-dedupe: HN item [0-9]+ already has issue #1(1[0-9]|[2-9][0-9])\b`
- `hn-111.expect`: `~^- #[0-9]+ \[How Hot`

## Local run (tested)
```
$ bash tests/run-fixtures.sh
  ok regex: seen-again count on #109: [0-9]+
  ok regex: ^- #[0-9]+ \[The bitter lesson for agent memory\]\(.*\) — [0-9]+ points
  ok regex absent: look-at-dedupe: HN item [0-9]+ already has issue #1(1[0-9]|[2-9][0-9])\b
PASS hn-109
  ok regex: ^- #[0-9]+ \[How Hot
PASS hn-111
PASS hn-climb
fixtures: 3 passed, 0 failed, 0 skipped   (exit 0)
```

## Planted failure (tested)
```
$ t=$(mktemp -d); cp tests/fixtures/* $t/
$ printf '~seen-again count on #109: [a-z]+\n!~^- #[0-9]+ \\[The bitter\n' >> $t/hn-109.expect
$ FIXTURE_DIR=$t bash tests/run-fixtures.sh      # exit 1
  missing regex: seen-again count on #109: [a-z]+
  regex present (must be absent): ^- #[0-9]+ \[The bitter
FAIL hn-109
fixtures: 2 passed, 1 failed, 0 skipped
```

## Actions run
- Code commit 02f61f9, build-ci: https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686393229 (job success)
- Log: all 4 `~`/`!~` lines `ok`, `fixtures: 3 passed, 0 failed`, `tests/run-all.sh: 4 passed, 0 failed`, HH webhook HTTP 200.
- Note: that run's overall `checks result: fail` comes from `tests/cycle-003/run.sh` research tests C-001-04 and C-005-09, which went red at 5c932b5 (`build: keywords-from-issue-ops (code)`, run 47686353107), before this commit. Group B webhook got HTTP 200 for it. Not caused by this item; logged as backlog item `ci-red-since-keywords`.
