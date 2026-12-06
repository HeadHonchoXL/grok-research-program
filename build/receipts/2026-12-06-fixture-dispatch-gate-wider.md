# Receipt: fixture-dispatch-gate-wider

- Date: 2026-12-06 (Pacific)
- Code commit: 6fcd246 `build: fixture-dispatch-gate-wider (code)` — build-ci's fixture-dispatch gate now uses
  `grep -E '^(scripts/hn-.*\.sh|scripts/fixture-dispatch-check\.sh|tests/fixtures/hn-.*\.json|\.github/workflows/hn-frontpage\.yml)$'`
  instead of only `scripts/hn-*.sh`. Local check: hn-watch-notify.sh, fixture-dispatch-check.sh, tests/fixtures/hn-111.json and hn-frontpage.yml match; hn-111.expect and scripts/other.sh don't.
- Proof push: 4412232 `build: fixture-dispatch-gate-wider (fixture-only push: pretty-print hn-111.json)` — touches only `tests/fixtures/hn-111.json` (same data, indent=2).

## Proof (build-ci run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686416382, success)
```
changed hn scripts: tests/fixtures/hn-111.json
dispatching hn-frontpage.yml ref=main fixture=tests/fixtures/hn-109.json at 2026-12-06T18:37:35Z
child run: https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686425738
child conclusion: success (watch exit 0)
log line: seen-again webhook HTTP status: 200
fixture-dispatch: PASS
```
Before (code push 6fcd246, build-ci run 47686397347, which only touched build-ci.yml): `changed hn scripts: none` -> skipped, as expected since build-ci.yml is not in the gate.

Fixture suite on 4412232 locally: `fixtures: 3 passed, 0 failed, 0 skipped` (an earlier local run mid-pull showed 2 transient fails; re-run clean, and CI passed).
