#!/usr/bin/env bash
# validate-in-run-all: run scripts/validate.sh (actionlint + shellcheck, YAML parse, bash -n) as a run-all.sh test,
# so a lint break shows in the test table by name (validate-test.sh FAIL) and not only as claim C-001-04 in cycle-003.
# On failure the actionlint/shellcheck/parse problem lines go to $GITHUB_STEP_SUMMARY.
set -uo pipefail
cd "$(dirname "$0")/.."
out="$(bash scripts/validate.sh 2>&1)"; rc=$?
printf '%s\n' "$out"
problems="$(printf '%s\n' "$out" | grep -E '^\.github/workflows/[^ ]+:[0-9]+:[0-9]+:|^(scripts|tests)/.*: line [0-9]+:|Traceback|Error' || true)"
n="$(printf '%s' "$problems" | grep -c . || true)"
if [ "$rc" = 0 ]; then
  echo "validate-test: PASS (actionlint 0 problems, YAML parse OK, bash -n OK)"
else
  echo "validate-test: FAIL ($n problem lines)"
  printf '%s\n' "$problems" | sed 's/^/  /'
  if [ -n "${GITHUB_STEP_SUMMARY:-}" ]; then
    {
      echo "### validate-test: FAIL ($n problem lines)"
      echo
      echo '```'
      printf '%s\n' "$problems"
      echo '```'
    } >> "$GITHUB_STEP_SUMMARY"
  fi
fi
exit "$rc"
