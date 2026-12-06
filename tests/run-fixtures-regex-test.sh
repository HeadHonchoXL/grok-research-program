#!/usr/bin/env bash
# regex-expect-negative-test: prove the "~" (regex must match) and "!~" (regex must NOT match) expect lines
# in tests/run-fixtures.sh can fail, so the new line types can't silently break.
# 1. Copy tests/fixtures (json, expect, env) to a temp FIXTURE_DIR.
# 2. Plant on the hn-109 copy: a "~" regex that cannot match and a "!~" regex that always matches
#    (hn-109 always prints "look-at-dedupe: HN item 50779419").
# 3. Pass only when run-fixtures.sh exits 1, prints both "missing regex:" and
#    "regex present (must be absent):" for the planted lines, and marks hn-109 FAIL.
# Picked up by tests/run-all.sh with no workflow edit. Needs GH_TOKEN (issues read), same as run-fixtures.sh.
set -uo pipefail
cd "$(dirname "$0")/.."
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
cp tests/fixtures/*.json tests/fixtures/*.expect "$tmp"/
cp tests/fixtures/*.env "$tmp"/ 2>/dev/null || true
nomatch='~zz-never-printed-[0-9]{9}-regex-plant'
yesmatch='!~look-at-dedupe: HN item 5077941[0-9]'
printf '%s\n%s\n' "$nomatch" "$yesmatch" >> "$tmp/hn-109.expect"
echo "planted on $tmp/hn-109.expect:"; echo "  $nomatch"; echo "  $yesmatch"
out="$(FIXTURE_DIR="$tmp" bash tests/run-fixtures.sh 2>&1)"; code=$?
echo "$out" | grep -E '^(PASS|FAIL|fixtures:)|regex'
ok=1
if [ "$code" = 1 ]; then echo "ok: run-fixtures exited 1"; else echo "BAD: run-fixtures exited $code (want 1)"; ok=0; fi
if grep -qF "missing regex: ${nomatch:1}" <<<"$out"; then echo "ok: unmatched ~ line reported as missing regex"; else echo "BAD: unmatched ~ line not reported"; ok=0; fi
if grep -qF "regex present (must be absent): ${yesmatch:2}" <<<"$out"; then echo "ok: matching !~ line reported as present"; else echo "BAD: matching !~ line not reported"; ok=0; fi
if grep -qx 'FAIL hn-109' <<<"$out"; then echo "ok: hn-109 marked FAIL"; else echo "BAD: hn-109 not marked FAIL"; ok=0; fi
if [ "$ok" = 1 ]; then echo "run-fixtures-regex-test: PASS"; exit 0; else echo "run-fixtures-regex-test: FAIL"; exit 1; fi
