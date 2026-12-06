#!/usr/bin/env bash
# Append a /build idea from an issue comment to build/BACKLOG.md as a new unchecked item.
# Env: COMMENT_BODY (must start with "/build "), ISSUE_NUMBER, COMMENT_URL.
# Prints the appended line on stdout's last line.
set -euo pipefail
cd "$(dirname "$0")/.."

body="${COMMENT_BODY:-}"
first_line="$(printf '%s\n' "$body" | head -n1 | tr -d '\r')"
case "$first_line" in
  "/build "*) ;;
  *) echo "comment does not start with '/build ', nothing to do"; exit 3 ;;
esac

idea="${first_line#/build }"
idea="$(printf '%s' "$idea" | sed -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//')"
if [ -z "$idea" ]; then echo "empty /build idea"; exit 3; fi

# Slug: first token if it already looks like a slug (e.g. "my-tool — does X"), else first 5 words.
first_token="${idea%% *}"
if printf '%s' "$first_token" | grep -Eq '^[a-z0-9]+(-[a-z0-9]+)+$'; then
  slug="$first_token"
  rest="${idea#"$first_token"}"
  rest="$(printf '%s' "$rest" | sed -e 's/^[[:space:]]*[—:-]*[[:space:]]*//')"
  [ -z "$rest" ] && rest="$idea"
else
  slug="$(printf '%s' "$idea" | tr '[:upper:]' '[:lower:]' | tr -cs 'a-z0-9' ' ' | awk '{for(i=1;i<=NF&&i<=5;i++) printf "%s%s", (i>1?"-":""), $i}')"
  rest="$idea"
fi

line="- [ ] **${slug}** — ${rest} (from issue #${ISSUE_NUMBER:-?}: ${COMMENT_URL:-no comment url})"
printf '\n%s\n' "$line" >> build/BACKLOG.md
echo "slug=$slug"
echo "idea=$idea"
echo "$line"
