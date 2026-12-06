#!/usr/bin/env bash
# Tests scripts/bump-look-at.py on every push (build-ci step "bump-look-at test").
# 1) Fixture backlog: the #109 line must move to the first "- [ ]" slot, and a second run must say "already at top".
# 2) Unknown issue on the fixture must exit 2.
# 3) Live build/BACKLOG.md copy: the live issue must either move to the top (exit 0) or report no line (exit 2).
#    Live issue = $BUMP_ISSUE if set, else the newest open "hot"-labeled "Look at:" issue (gh issue list -l hot), else 109.
set -u
cd "$(dirname "$0")/.."
ISSUE="${BUMP_ISSUE:-}"
if [ -n "$ISSUE" ]; then
  echo "live issue: #$ISSUE (from BUMP_ISSUE)"
else
  ISSUE="$(gh issue list -l hot --state open --search 'Look at: in:title' --json number,title,createdAt \
    --jq '[.[] | select(.title | startswith("Look at:"))] | sort_by(.createdAt) | last | .number // empty' 2>/dev/null || true)"
  if [ -n "$ISSUE" ]; then echo "live issue: #$ISSUE (newest open hot Look at: issue)"
  else ISSUE=109; echo "live issue: #109 (fallback, no open hot Look at: issue found)"; fi
fi
fail=0
tmp="$(mktemp -d)"

first_open() { grep -m1 '^- \[ \]' "$1"; }

echo "== fixture: move #109 to top"
cp tests/fixtures/backlog-bump.md "$tmp/fx.md"
python3 scripts/bump-look-at.py 109 "$tmp/fx.md"; rc=$?
top="$(first_open "$tmp/fx.md")"
echo "exit=$rc first open: $top"
if [ "$rc" = 0 ] && [[ "$top" == *"(from issue #109"* ]]; then echo "PASS fixture move"; else echo "FAIL fixture move"; fail=1; fi
n="$(grep -c '(from issue #109' "$tmp/fx.md")"
if [ "$n" = 1 ]; then echo "PASS fixture line count 1"; else echo "FAIL fixture line count $n"; fail=1; fi

echo "== fixture: second run is a no-op"
out="$(python3 scripts/bump-look-at.py 109 "$tmp/fx.md")"; rc=$?
echo "$out"
if [ "$rc" = 0 ] && [[ "$out" == *"already at top"* ]]; then echo "PASS fixture idempotent"; else echo "FAIL fixture idempotent"; fail=1; fi

echo "== fixture: unknown issue exits 2"
python3 scripts/bump-look-at.py 999999 "$tmp/fx.md"; rc=$?
if [ "$rc" = 2 ]; then echo "PASS unknown issue exit 2"; else echo "FAIL unknown issue exit $rc"; fail=1; fi

echo "== live backlog copy: issue #$ISSUE"
cp build/BACKLOG.md "$tmp/live.md"
python3 scripts/bump-look-at.py "$ISSUE" "$tmp/live.md"; rc=$?
top="$(first_open "$tmp/live.md")"
echo "exit=$rc first open: ${top:0:160}"
if [ "$rc" = 0 ] && [[ "$top" == *"(from issue #$ISSUE"* ]]; then echo "PASS live move"
elif [ "$rc" = 2 ]; then echo "PASS live: no unchecked line for #$ISSUE (exit 2 reported)"
else echo "FAIL live (exit $rc)"; fail=1; fi

rm -rf "$tmp"
if [ "$fail" = 0 ]; then echo "bump-look-at test: PASS"; else echo "bump-look-at test: FAIL"; fi
exit "$fail"
