# C-008-69: tests/run-fixtures-negative-test.sh passes at HEAD (control run 4/4, planted run fails as it should), so the hn fixture failure Group B saw at 379caaa is fixed; the hn-snapshot-commit-conflict receipt is a different layer.
- From findings: build receipts hn-109-forced-fixture-red, local-fixtures-match-ci
- Sources: https://github.com/HeadHonchoXL/grok-research-program/blob/main/build/receipts/2026-12-06-hn-109-forced-fixture-red.md
- Test kind: box
- Testable here: yes
- Pass means: script exit 0 and its output contains 'PASS run-fixtures-negative-test'

```bash test
# runs from the repo root; exit 0 = pass, anything else = fail
cd "$(git rev-parse --show-toplevel)"
out="$(bash tests/run-fixtures-negative-test.sh 2>&1)"; rc=$?
echo "$out" | tail -8
[ "$rc" = 0 ] && grep -q 'PASS run-fixtures-negative-test' <<<"$out"
```

