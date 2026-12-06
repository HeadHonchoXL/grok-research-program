#!/usr/bin/env bash
# Append an issue labeled "build" to build/BACKLOG.md as a new unchecked item.
# Env: ISSUE_TITLE, ISSUE_BODY, ISSUE_NUMBER, ISSUE_URL.
set -euo pipefail
cd "$(dirname "$0")/.."

title="$(printf '%s' "${ISSUE_TITLE:-}" | tr -d '\r' | head -n1 | sed -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//')"
if [ -z "$title" ]; then echo "empty issue title"; exit 3; fi
body="$(printf '%s' "${ISSUE_BODY:-}" | tr -d '\r' | tr '\n' ' ' | sed -e 's/[[:space:]]\+/ /g' -e 's/^ //' -e 's/ $//')"

first_token="${title%% *}"
if printf '%s' "$first_token" | grep -Eq '^[a-z0-9]+(-[a-z0-9]+)+$'; then
  slug="$first_token"
  rest="${title#"$first_token"}"
  rest="$(printf '%s' "$rest" | sed -e 's/^[[:space:]]*[—:-]*[[:space:]]*//')"
else
  slug="$(printf '%s' "$title" | tr '[:upper:]' '[:lower:]' | tr -cs 'a-z0-9' ' ' | awk '{for(i=1;i<=NF&&i<=5;i++) printf "%s%s", (i>1?"-":""), $i}')"
  rest="$title"
fi
desc="$rest"
[ -n "$body" ] && desc="${desc:+$desc. }$body"
[ -z "$desc" ] && desc="$title"

line="- [ ] **${slug}** — ${desc} (from issue #${ISSUE_NUMBER:-?}: ${ISSUE_URL:-no url}, label build)"
printf '\n%s\n' "$line" >> build/BACKLOG.md
echo "slug=$slug"
echo "title=$title"
echo "$line"
