#!/usr/bin/env bash
# ci-fail-reasons: turn build-ci check outputs into a JSON array of short reasons for the HH webhook body.
# fail-reason-in-webhook. Reads (each optional, missing file = nothing from it):
#   RUN_ALL_OUT  (default /tmp/run-all.out)   lines "FAIL tests/x.sh (exit N, Ns)"   -> "run-all: tests/x.sh FAIL (exit N)"
#   CYCLE_OUT    (default /tmp/cycle003.out)  lines "C-001-11 FAIL (exit N)"         -> "cycle003: C-001-11 FAIL (exit N)"
#   DUPKEYS_OUT  (default /tmp/dupkeys.out)   lines "DUPLICATE f:l key 'k' ..." / "PARSE ERROR f: msg" -> "dupkeys: ..."
#   VALIDATE_OUT (default /tmp/validate.out)  actionlint/shellcheck "file:line:col: msg" lines -> "validate: ..."
#   FORCE_FAIL=true adds "force_fail input set".
# Prints one JSON array on stdout (always valid JSON, [] when nothing failed). Exit 0.
set -uo pipefail
ra="${RUN_ALL_OUT:-/tmp/run-all.out}"; cy="${CYCLE_OUT:-/tmp/cycle003.out}"
dk="${DUPKEYS_OUT:-/tmp/dupkeys.out}"; va="${VALIDATE_OUT:-/tmp/validate.out}"
{
  [ -f "$ra" ] && grep -E '^FAIL tests/' "$ra" | sed -E 's/^FAIL (tests\/[^ ]+) \(exit ([0-9]+).*/run-all: \1 FAIL (exit \2)/'
  [ -f "$cy" ] && grep -E '^C-[0-9]+-[0-9]+ FAIL' "$cy" | sed -E 's/^(C-[0-9]+-[0-9]+) FAIL ?(.*)/cycle003: \1 FAIL \2/; s/ +$//'
  [ -f "$dk" ] && grep -E '^(DUPLICATE|PARSE ERROR) ' "$dk" | sed 's/^/dupkeys: /'
  [ -f "$va" ] && grep -E '^\.github/workflows/[^ :]+:[0-9]+:[0-9]+: |^(scripts|tests)/[^ :]+: line [0-9]+: |YAML parse error' "$va" | head -10 | sed 's/^/validate: /'
  [ "${FORCE_FAIL:-}" = true ] && echo "force_fail input set"
} 2>/dev/null | jq -R . | jq -cs .
exit 0
