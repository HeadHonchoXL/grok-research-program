#!/usr/bin/env bash
# Run a claim's ```bash test block. Usage: scripts/run-claim.sh <claim.md | ->
# Prints the output and a RESULT line. Exit code is the test's exit code (2 = no test block).
here="$(cd "$(dirname "$0")" && pwd)"
root="$(cd "$here/.." && pwd)"
src="${1:--}"
body="$(python3 "$here/extract_test.py" "$src")"
if [ -z "$(echo "$body" | tr -d '[:space:]')" ]; then
  echo "RESULT: NO-TEST-BLOCK"
  exit 2
fi
cd "$root"
out="$(bash -c "$body" 2>&1)"; rc=$?
echo "$out"
if [ "$rc" -eq 0 ]; then echo "RESULT: PASS"; else echo "RESULT: FAIL (exit $rc)"; fi
exit "$rc"
