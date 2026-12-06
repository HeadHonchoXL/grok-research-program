#!/usr/bin/env bash
# issue-ops-keyword: handle a "/keyword <regex>" comment.
# Appends <regex> to data/hn-keywords.txt (unless the exact line is already there), then prints
# status=added|exists, keyword=<regex>, count=<n keyword lines>, and the current keyword list.
# Env: COMMENT_BODY (required), KEYWORDS_FILE (default data/hn-keywords.txt).
set -euo pipefail
file="${KEYWORDS_FILE:-data/hn-keywords.txt}"
body="${COMMENT_BODY:?COMMENT_BODY required}"
first="$(printf '%s\n' "$body" | head -n 1 | tr -d '\r')"
kw="${first#/keyword }"
kw="$(printf '%s' "$kw" | sed -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//')"
if [ -z "$kw" ] || [ "$kw" = "$first" ]; then
  echo "error=empty keyword (use: /keyword <regex>)"; exit 1
fi
# the HN watch runs these through grep -iE, so the line must be a valid ERE
set +e; echo "probe" | grep -iE -- "$kw" >/dev/null 2>/tmp/kw-err; rc=$?; set -e
if [ "$rc" -eq 2 ]; then echo "error=invalid regex: $(cat /tmp/kw-err)"; exit 1; fi
if grep -qxF -- "$kw" "$file"; then status=exists; else printf '%s\n' "$kw" >> "$file"; status=added; fi
count="$(grep -cvE '^[[:space:]]*(#|$)' "$file")"
echo "status=$status"
echo "keyword=$kw"
echo "count=$count"
echo "--- keywords ---"
grep -vE '^[[:space:]]*(#|$)' "$file"
