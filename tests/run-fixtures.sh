#!/usr/bin/env bash
# ci-fixture-suite: run hn-watch-notify.sh in dry mode on every tests/fixtures/<name>.json that has a
# matching tests/fixtures/<name>.expect, and require every non-empty line not starting with "# " of the .expect file to
# appear (fixed string) in the output. A line starting with "!" means the rest must NOT appear
# (fixture-expect-absent), e.g. "!dry run: would open" so a regression that re-opens a Look at: issue fails.
# New cases are a two-file drop: <name>.json + <name>.expect.
# Fixtures without an .expect are listed and skipped. Never posts: HN_WATCH_DRY=1, NOTIFY_SKIP_COMMENT=true,
# no webhook URL. Needs GH_TOKEN (issues read) for the dedupe lookups.
set -uo pipefail
cd "$(dirname "$0")/.."
pass=0; fail=0; skip=0
for json in tests/fixtures/*.json; do
  name="$(basename "$json" .json)"; expect="tests/fixtures/$name.expect"
  if [ ! -f "$expect" ]; then echo "SKIP $name (no $expect)"; skip=$((skip+1)); continue; fi
  out="$(env -u BUILD_HH_WEBHOOK_URL NOTIFY_SKIP_COMMENT=true HN_WATCH_DRY=1 bash scripts/hn-watch-notify.sh "$json" 2>&1)"
  code=$?
  echo "===== $name (exit $code) ====="
  echo "$out"
  ok=1
  [ "$code" = "0" ] || { echo "  missing: exit 0 (got $code)"; ok=0; }
  while IFS= read -r line || [ -n "$line" ]; do
    line="$(printf '%s' "$line" | tr -d '\r')"; [ -z "$line" ] && continue; [ "${line:0:2}" = "# " ] && continue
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
