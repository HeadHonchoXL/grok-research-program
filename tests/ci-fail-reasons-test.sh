#!/usr/bin/env bash
# ci-fail-reasons-test: feed scripts/ci-fail-reasons.sh planted failing outputs and check every reason lands in the JSON array,
# and that clean outputs give []. Picked up by tests/run-all.sh.
set -uo pipefail
cd "$(dirname "$0")/.."
t="$(mktemp -d)"; trap 'rm -rf "$t"' EXIT
printf 'PASS tests/a-test.sh (exit 0, 1s)\nFAIL tests/b-test.sh (exit 3, 2s)\n' > "$t/ra"
printf 'C-001-04 PASS (exit 0)\nC-001-11 FAIL (exit 1)\npass=1 fail=1 skipped=0\n' > "$t/cy"
printf "workflow files checked: 2\nDUPLICATE .github/workflows/x.yml:7 key 'force_unbuilt' (first at line 5)\nduplicates: 1\n" > "$t/dk"
printf '.github/workflows/y.yml:12:9: shellcheck reported issue in this script: SC2016:info [shellcheck]\nok line\n' > "$t/va"
out="$(RUN_ALL_OUT=$t/ra CYCLE_OUT=$t/cy DUPKEYS_OUT=$t/dk VALIDATE_OUT=$t/va FORCE_FAIL=true bash scripts/ci-fail-reasons.sh)"
echo "planted: $out"
fail=0
for want in 'run-all: tests/b-test.sh FAIL (exit 3)' 'cycle003: C-001-11 FAIL (exit 1)' "dupkeys: DUPLICATE .github/workflows/x.yml:7 key 'force_unbuilt' (first at line 5)" 'validate: .github/workflows/y.yml:12:9: shellcheck reported issue in this script: SC2016:info [shellcheck]' 'force_fail input set'; do
  if printf '%s' "$out" | jq -e --arg w "$want" 'index($w) != null' >/dev/null; then echo "ok: $want"; else echo "MISSING: $want"; fail=1; fi
done
n="$(printf '%s' "$out" | jq length)"; [ "$n" = 5 ] || { echo "expected 5 reasons, got $n"; fail=1; }
clean="$(RUN_ALL_OUT=$t/none CYCLE_OUT=$t/none DUPKEYS_OUT=$t/none VALIDATE_OUT=$t/none bash scripts/ci-fail-reasons.sh)"
echo "clean: $clean"
[ "$clean" = "[]" ] || { echo "clean run should be []"; fail=1; }
[ "$fail" = 0 ] && echo "ci-fail-reasons-test: PASS" || echo "ci-fail-reasons-test: FAIL"
exit "$fail"
