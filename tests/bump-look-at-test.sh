#!/usr/bin/env bash
# Tests scripts/bump-look-at.py on every push (build-ci step "bump-look-at test").
# 1) Fixture backlog: the #109 line must move to the first "- [ ]" slot, and a second run must say "already at top".
# 2) Unknown issue on the fixture must exit 2.
# 3) Live build/BACKLOG.md copy: the live issue must either move to the top (exit 0) or report no line (exit 2).
#    Live issue = $BUMP_ISSUE if set, else the newest open "hot"-labeled "Look at:" issue that still has an
#    unchecked "(from issue #N" line in build/BACKLOG.md, else 109.
#    Hot issues whose backlog line is already checked off get the receipt link commented and "hot" removed
#    (set HOT_SWEEP_DRY=1 to only print what would happen).
set -u
cd "$(dirname "$0")/.."
REPO_URL="https://github.com/${GITHUB_REPOSITORY:-HeadHonchoXL/grok-research-program}"
ISSUE="${BUMP_ISSUE:-}"
if [ -n "$ISSUE" ]; then
  echo "live issue: #$ISSUE (from BUMP_ISSUE)"
else
  hot="$(gh issue list -l hot --state open --search 'Look at: in:title' --json number,title,createdAt \
    --jq '[.[] | select(.title | startswith("Look at:"))] | sort_by(.createdAt) | reverse | .[].number' 2>/dev/null || true)"
  echo "open hot Look at: issues (newest first): $(echo $hot)"
  for n in $hot; do
    if grep -q "^- \[ \].*(from issue #$n[^0-9]" build/BACKLOG.md; then
      [ -z "$ISSUE" ] && ISSUE="$n"
      echo "hot #$n: unchecked backlog line found"
    elif line="$(grep -m1 "^- \[x\].*(from issue #$n[^0-9]" build/BACKLOG.md)"; then
      receipt="$(printf '%s\n' "$line" | grep -o 'build/receipts/[^`) ]*\.md' | head -1)"
      slug="$(printf '%s\n' "$line" | sed -n 's/^- \[x\] \*\*\([^*]*\)\*\*.*/\1/p')"
      link="${receipt:+$REPO_URL/blob/main/$receipt}"
      echo "hot #$n: backlog line '$slug' is checked off (receipt: ${link:-none}), removing hot"
      if [ "${HOT_SWEEP_DRY:-0}" = 1 ]; then echo "hot #$n: dry run, no comment / label change"
      else
        body="Backlog line **$slug** for this issue is already built and checked off, so removing the \`hot\` label (hot-skips-built-lines).
Receipt: ${link:-no receipt link in the backlog line}
Run: ${GITHUB_SERVER_URL:-https://github.com}/${GITHUB_REPOSITORY:-HeadHonchoXL/grok-research-program}/actions/runs/${GITHUB_RUN_ID:-local}"
        curl_out="$(gh issue comment "$n" --body "$body" 2>&1)"; echo "hot #$n: comment: $curl_out"
        gh issue edit "$n" --remove-label hot >/dev/null 2>&1 && echo "hot #$n: label hot removed" || echo "hot #$n: label removal failed"
      fi
    else
      echo "hot #$n: no backlog line at all"
    fi
  done
  if [ -n "$ISSUE" ]; then echo "live issue: #$ISSUE (newest open hot Look at: issue with an unchecked line)"
  else ISSUE=109; echo "live issue: #109 (fallback, no open hot Look at: issue with an unchecked line)"; fi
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
