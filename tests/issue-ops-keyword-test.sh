#!/usr/bin/env bash
# issue-ops-keyword-test: /keyword appends a new regex once, reports exists on repeat, rejects empty and invalid.
set -uo pipefail
tmp="$(mktemp)"; cp data/hn-keywords.txt "$tmp"; before="$(grep -cvE '^[[:space:]]*(#|$)' "$tmp")"
fail=0
out="$(KEYWORDS_FILE="$tmp" COMMENT_BODY='/keyword \bzz-test\b' bash scripts/issue-ops-keyword.sh)"; echo "$out"
echo "$out" | grep -qx 'status=added' || { echo "FAIL: expected added"; fail=1; }
echo "$out" | grep -qx "count=$((before+1))" || { echo "FAIL: expected count=$((before+1))"; fail=1; }
out="$(KEYWORDS_FILE="$tmp" COMMENT_BODY='/keyword \bzz-test\b' bash scripts/issue-ops-keyword.sh)"
echo "$out" | grep -qx 'status=exists' || { echo "FAIL: expected exists on repeat"; fail=1; }
KEYWORDS_FILE="$tmp" COMMENT_BODY='/keyword   ' bash scripts/issue-ops-keyword.sh && { echo "FAIL: empty accepted"; fail=1; }
KEYWORDS_FILE="$tmp" COMMENT_BODY='/keyword (unclosed' bash scripts/issue-ops-keyword.sh && { echo "FAIL: invalid regex accepted"; fail=1; }
rm -f "$tmp"
[ "$fail" = 0 ] && echo "issue-ops-keyword-test: PASS" || echo "issue-ops-keyword-test: FAIL"
exit "$fail"
