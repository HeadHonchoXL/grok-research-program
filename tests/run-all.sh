#!/usr/bin/env bash
# ci-tests-dir-runner: run every test script in tests/ and report PASS/FAIL per script.
# Picks up tests/*-test.sh, tests/run-*.sh (except this file) and tests/hn-*.sh that are not thin
# wrappers (a file whose only command is "exec ... run-fixtures.sh" is skipped so the suite runs once).
# A new test is a one-file drop: add tests/<name>-test.sh. Writes a table to $GITHUB_STEP_SUMMARY when set.
# Exit 0 when every script passes, 1 otherwise.
# run-all-own-log-names: the table is also written to build/logs/run-all-<sha7>-<pid>.md (gitignored) and the
# path printed as "run-all table: <path>", so concurrent local runs never quote each other's table from a shared /tmp log.
set -uo pipefail
cd "$(dirname "$0")/.."
summary="${GITHUB_STEP_SUMMARY:-/dev/null}"
mkdir -p build/logs
own_log="build/logs/run-all-$(git rev-parse --short HEAD 2>/dev/null || echo nosha)-$$.md"
scripts=()
for f in tests/*-test.sh tests/run-*.sh tests/hn-*.sh; do
  [ -f "$f" ] || continue
  [ "$f" = "tests/run-all.sh" ] && continue
  if grep -qE '^exec bash .*run-fixtures\.sh' "$f"; then echo "SKIP $f (wrapper for run-fixtures.sh)"; continue; fi
  case " ${scripts[*]:-} " in *" $f "*) continue ;; esac
  scripts+=("$f")
done
pass=0; fail=0; rows=""
for f in "${scripts[@]}"; do
  echo "########## $f ##########"
  start=$(date +%s)
  bash "$f"; code=$?
  secs=$(( $(date +%s) - start ))
  if [ "$code" = 0 ]; then st=PASS; pass=$((pass+1)); else st=FAIL; fail=$((fail+1)); fi
  echo "$st $f (exit $code, ${secs}s)"
  rows="$rows| \`$f\` | $st | $code | ${secs}s |"$'\n'
done
{
  echo "### tests/run-all.sh: $pass passed, $fail failed"
  echo
  echo "| script | result | exit | time |"
  echo "|---|---|---|---|"
  printf '%s' "$rows"
} | tee -a "$summary" | tee "$own_log"
echo "run-all table: $own_log"
[ "$fail" = 0 ]
