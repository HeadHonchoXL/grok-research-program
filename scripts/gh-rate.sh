#!/usr/bin/env bash
# gh-rate-limit-backoff-note: write data/gh-rate.json from `gh api rate_limit` (that endpoint is free and
# still answers when the budget is spent), so builders can see remaining calls and the reset time in Pacific.
# GH_RATE_SOURCE labels whose token was measured (e.g. "actions GITHUB_TOKEN" or "box HeadHonchoXL").
set -euo pipefail
cd "$(dirname "$0")/.."
out="${GH_RATE_OUT:-data/gh-rate.json}"
src="${GH_RATE_SOURCE:-box $(gh api user --jq .login 2>/dev/null || echo unknown)}"
raw="$(gh api rate_limit)"
now="$(TZ=America/Los_Angeles date '+%Y-%m-%d %H:%M:%S %Z')"
pt() { TZ=America/Los_Angeles date -d "@$1" '+%Y-%m-%d %H:%M:%S %Z'; }
core_reset="$(printf '%s' "$raw" | jq -r '.resources.core.reset')"
gql_reset="$(printf '%s' "$raw" | jq -r '.resources.graphql.reset')"
mkdir -p "$(dirname "$out")"
printf '%s' "$raw" | jq --arg now "$now" --arg src "$src" --arg core_pt "$(pt "$core_reset")" --arg gql_pt "$(pt "$gql_reset")" '{
  fetched_at: $now,
  source: $src,
  core: (.resources.core + {reset_pt: $core_pt}),
  graphql: (.resources.graphql + {reset_pt: $gql_pt}),
  search: .resources.search
}' > "$out"
jq -r '"gh-rate (\(.source)): core \(.core.remaining)/\(.core.limit) left, resets \(.core.reset_pt); graphql \(.graphql.remaining)/\(.graphql.limit) left, resets \(.graphql.reset_pt)"' "$out"
echo "wrote $out"
