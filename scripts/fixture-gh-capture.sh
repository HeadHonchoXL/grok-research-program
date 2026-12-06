#!/usr/bin/env bash
# local-fixtures-match-ci: snapshot the live GitHub issue data that hn-watch-notify.sh reads into
# tests/fixtures/gh-stub/*.json, so FIXTURE_OFFLINE=1 runs of tests/run-fixtures.sh see the same issues everywhere.
# Usage: bash scripts/fixture-gh-capture.sh   (needs gh signed in; commit the refreshed files)
set -euo pipefail
cd "$(dirname "$0")/.."
repo="${GITHUB_REPOSITORY:-HeadHonchoXL/grok-research-program}"
d=tests/fixtures/gh-stub
gh issue list --repo "$repo" --state open --search '"HN watch" in:title' --json number,title > "$d/issues-hn-watch.json"
gh issue list --repo "$repo" --state all --limit 500 --search '"Look at:" in:title' --json number,body > "$d/issues-look-at.json"
echo '{"labels":[],"state":"OPEN"}' > "$d/view-default.json"
echo '[]' > "$d/comments-default.json"
for n in $(jq -r '.[].number' "$d/issues-look-at.json"); do
  gh issue view "$n" --repo "$repo" --json labels,state > "$d/view-$n.json"
  gh api "repos/$repo/issues/$n/comments" --paginate --jq '[.[] | {body: .body}]' | jq -s 'add // []' > "$d/comments-$n.json"
done
echo "captured: $(jq length "$d/issues-hn-watch.json") HN watch, $(jq length "$d/issues-look-at.json") Look at: issues into $d"
