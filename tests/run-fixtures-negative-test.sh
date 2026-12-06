#!/usr/bin/env bash
# fixture-absent-negative-ci: prove the "!" (must NOT appear) check in tests/run-fixtures.sh can fail.
# 1. Copy tests/fixtures to a temp dir and run run-fixtures.sh on the untouched copy: must PASS.
# 2. Append "!look-at-dedupe: HN item 50779419" (a line hn-109 always prints) to the hn-109 copy's .expect
#    and run again: must FAIL, and the output must say "present (must be absent): look-at-dedupe: HN item 50779419".
# Picked up by tests/run-all.sh with no workflow edit. Needs GH_TOKEN (issues read), same as run-fixtures.sh.
set -uo pipefail
cd "$(dirname "$0")/.."
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
cp tests/fixtures/*.json tests/fixtures/*.expect "$tmp"/
cp tests/fixtures/*.env "$tmp"/ 2>/dev/null || true  # notify-force-unbuilt-single-block: per-fixture env files
ok=1

echo "== control: untouched fixture copy in $tmp =="
out="$(FIXTURE_DIR="$tmp" bash tests/run-fixtures.sh 2>&1)"; code=$?
echo "$out" | grep -E '^(PASS|FAIL|fixtures:)|present \(must be absent\)|missing'
if [ "$code" = 0 ]; then echo "ok: control run passed (exit 0)"; else echo "BAD: control run failed (exit $code)"; ok=0; fi

echo "== planted: hn-109.expect + '!look-at-dedupe: HN item 50779419' =="
printf '%s\n' '!look-at-dedupe: HN item 50779419' >> "$tmp/hn-109.expect"
out="$(FIXTURE_DIR="$tmp" bash tests/run-fixtures.sh 2>&1)"; code=$?
echo "$out" | grep -E '^(PASS|FAIL|fixtures:)|present \(must be absent\)|missing'
if [ "$code" != 0 ]; then echo "ok: planted run failed (exit $code)"; else echo "BAD: planted run passed, the ! check is broken"; ok=0; fi
if grep -qF 'present (must be absent): look-at-dedupe: HN item 50779419' <<<"$out"; then echo "ok: planted line reported as present"; else echo "BAD: planted line not reported"; ok=0; fi
if grep -qx 'FAIL hn-109' <<<"$out"; then echo "ok: hn-109 marked FAIL"; else echo "BAD: hn-109 not marked FAIL"; ok=0; fi

if [ "$ok" = 1 ]; then echo "PASS run-fixtures-negative-test"; exit 0; else echo "FAIL run-fixtures-negative-test"; exit 1; fi
