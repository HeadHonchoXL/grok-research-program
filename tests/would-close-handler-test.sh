#!/usr/bin/env bash
# would-close-handler test (picked up by tests/run-all.sh): plant a checked "(from issue #110" line in a temp
# backlog and feed a build-ci body with would_close: [110]; the handler must pass exactly #110 to
# close-built-look-at.sh (CLOSE_DRY=1) and report "would close". An empty would_close must do nothing.
set -uo pipefail
cd "$(dirname "$0")/.."
ok=1
tmp=$(mktemp)
cp build/BACKLOG.md "$tmp"
printf '\n- [x] **look-at-planted-110** — planted for would-close-handler test. Shipped in `build/receipts/2026-12-06-would-close-handler.md`. (from issue #110: https://github.com/HeadHonchoXL/grok-research-program/issues/110, label build)\n' >> "$tmp"
echo "== non-empty would_close [110] (dry, temp backlog) =="
out=$(echo '{"event":"build-ci","result":"pass","would_close":[110]}' | CLOSE_DRY=1 BACKLOG="$tmp" bash scripts/would-close-handler.sh - 2>&1)
echo "$out"
echo "$out" | grep -q 'would_close=\[110\]' || { echo "FAIL: did not parse would_close"; ok=0; }
echo "$out" | grep -q '#110: dry run, would close as completed' || { echo "FAIL: #110 not picked for close"; ok=0; }
echo "$out" | grep -q 'open Look at: issues: 110$' || { echo "FAIL: handler did not pass exactly #110"; ok=0; }
echo "== wrapped routine-wake shape =="
out=$(jq -cn '{body: ({event:"build-ci",would_close:[110]}|tojson)}' | CLOSE_DRY=1 BACKLOG="$tmp" bash scripts/would-close-handler.sh - 2>&1)
echo "$out" | grep -q '#110: dry run, would close' && echo "wrapped: ok" || { echo "FAIL: wrapped body not handled"; ok=0; }
echo "== empty would_close =="
out=$(echo '{"event":"build-ci","would_close":[]}' | bash scripts/would-close-handler.sh - 2>&1)
echo "$out"
echo "$out" | grep -q 'would-close: none' || { echo "FAIL: empty list should be a no-op"; ok=0; }
rm -f "$tmp"
[ "$ok" = 1 ] && echo "would-close-handler-test: PASS" || { echo "would-close-handler-test: FAIL"; exit 1; }
