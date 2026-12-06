#!/usr/bin/env bash
# would-close-handler: run by the HH builder when it is woken by a build-ci webhook body.
# Reads the body's `would_close: [N..]` (from close-built-dry-in-webhook) and runs
# scripts/close-built-look-at.sh for exactly those issues (no GitHub search), so built-but-open
# Look at: issues close on the next wake.
# Usage: bash scripts/would-close-handler.sh <payload.json | ->   (- = stdin; a raw JSON string also works)
# Env passes through to close-built-look-at.sh: CLOSE_DRY=1 (dry run), BACKLOG=<file>.
set -uo pipefail
cd "$(dirname "$0")/.."
src="${1:--}"
if [ "$src" = "-" ]; then body="$(cat)"
elif [ -f "$src" ]; then body="$(cat "$src")"
else body="$src"; fi
# The routine wake wraps the POST body as a JSON string under .body; accept either shape.
inner="$(printf '%s' "$body" | jq -c 'if (.body? | type) == "string" then (.body | fromjson) else . end' 2>/dev/null)"
if [ -z "$inner" ]; then echo "would-close: payload is not JSON, nothing to do"; exit 0; fi
event="$(printf '%s' "$inner" | jq -r '.event // "?"')"
issues="$(printf '%s' "$inner" | jq -r '(.would_close // []) | map(tostring) | join(" ")')"
echo "would-close: event=$event would_close=[${issues// /,}]"
if [ -z "$issues" ]; then echo "would-close: none"; exit 0; fi
# shellcheck disable=SC2086
bash scripts/close-built-look-at.sh $issues
