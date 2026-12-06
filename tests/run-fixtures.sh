#!/usr/bin/env bash
# ci-fixture-suite: run hn-watch-notify.sh in dry mode on every tests/fixtures/<name>.json that has a
# matching tests/fixtures/<name>.expect, and require every non-empty line not starting with "# " of the .expect file to
# appear (fixed string) in the output. A line starting with "!" means the rest must NOT appear
# (fixture-expect-absent), e.g. "!dry run: would open" so a regression that re-opens a Look at: issue fails.
# A line starting with "~" is an extended regex (grep -E) that must match (fixture-regex-expect), e.g.
# "~seen-again count on #109: [0-9]+", and "!~" is a regex that must NOT match, so output whose numbers
# change run to run can still be pinned. FIXTURE_DIR overrides the fixtures folder (default tests/fixtures).
# New cases are a two-file drop: <name>.json + <name>.expect (plus optional <name>.env, KEY=value per line).
# Fixtures without an .expect are listed and skipped. Never posts: HN_WATCH_DRY=1, NOTIFY_SKIP_COMMENT=true,
# no webhook URL. Needs GH_TOKEN (issues read) for the dedupe lookups.
set -uo pipefail
cd "$(dirname "$0")/.."
pass=0; fail=0; skip=0
FIXTURE_DIR="${FIXTURE_DIR:-tests/fixtures}"
# local-fixtures-match-ci: FIXTURE_OFFLINE=1 puts tests/fixtures/gh-stub/gh first on PATH, so issue lookups come from
# canned JSON (refresh: scripts/fixture-gh-capture.sh) and the box and build-ci see identical issue data.
if [ "${FIXTURE_OFFLINE:-0}" = "1" ]; then
  export PATH="$PWD/tests/fixtures/gh-stub:$PATH"
  echo "offline: gh stubbed from tests/fixtures/gh-stub ($(command -v gh))"
fi
for json in "$FIXTURE_DIR"/*.json; do
  name="$(basename "$json" .json)"; expect="$FIXTURE_DIR/$name.expect"
  if [ ! -f "$expect" ]; then echo "SKIP $name (no $expect)"; skip=$((skip+1)); continue; fi
  # notify-force-unbuilt-single-block: optional <name>.env (KEY=VALUE lines) is exported for that fixture only.
  envargs=()
  if [ -f "$FIXTURE_DIR/$name.env" ]; then
    while IFS= read -r kv || [ -n "$kv" ]; do kv="$(printf '%s' "$kv" | tr -d '\r')"; [ -z "$kv" ] || [ "${kv:0:1}" = "#" ] && continue; envargs+=("$kv"); done < "$FIXTURE_DIR/$name.env"
    echo "env for $name: ${envargs[*]}"
  fi
  out="$(env -u BUILD_HH_WEBHOOK_URL "${envargs[@]}" NOTIFY_SKIP_COMMENT=true HN_WATCH_DRY=1 bash scripts/hn-watch-notify.sh "$json" 2>&1)"
  code=$?
  echo "===== $name (exit $code) ====="
  echo "$out"
  ok=1
  [ "$code" = "0" ] || { echo "  missing: exit 0 (got $code)"; ok=0; }
  while IFS= read -r line || [ -n "$line" ]; do
    line="$(printf '%s' "$line" | tr -d '\r')"; [ -z "$line" ] && continue; [ "${line:0:2}" = "# " ] && continue
    if [ "${line:0:2}" = "!~" ]; then
      re="${line:2}"
      if grep -qE -- "$re" <<<"$out"; then echo "  regex present (must be absent): $re"; ok=0; else echo "  ok regex absent: $re"; fi
      continue
    fi
    if [ "${line:0:1}" = "~" ]; then
      re="${line:1}"
      if grep -qE -- "$re" <<<"$out"; then echo "  ok regex: $re"; else echo "  missing regex: $re"; ok=0; fi
      continue
    fi
    if [ "${line:0:1}" = "!" ]; then
      absent="${line:1}"
      if grep -qF -- "$absent" <<<"$out"; then echo "  present (must be absent): $absent"; ok=0; else echo "  ok absent: $absent"; fi
      continue
    fi
    if grep -qF -- "$line" <<<"$out"; then echo "  ok: $line"; else echo "  missing: $line"; ok=0; fi
  done < "$expect"
  if [ "$ok" = "1" ]; then echo "PASS $name"; pass=$((pass+1)); else echo "FAIL $name"; fail=$((fail+1)); fi
done
echo "fixtures: $pass passed, $fail failed, $skip skipped"
[ "$fail" = "0" ] && [ "$pass" -gt 0 ]
