#!/usr/bin/env bash
# Given hn-diff.sh output ({"new":[...], "climbing":[...]}, file), comment them on the "HN watch" issue
# (created if missing) and POST {event:'hn-new-story', titles, climbing, run_url, comment_url} to BUILD_HH_WEBHOOK_URL.
set -euo pipefail
difffile="${1:?hn-diff json}"
# notify-own-tmpdir: every scratch file lives in a per-run dir, so two notify runs on one box (fixtures, CI, builders)
# never read each other's diff (hn-climb printed #109's stories when another run rewrote $T/hn-diff-tagged.json).
T="$(mktemp -d)"
repo="${GITHUB_REPOSITORY:-HeadHonchoXL/grok-research-program}"
run_url="${RUN_URL:-local run}"
# hn-notify-own-scratch: every run gets its own scratch dir, so two fixture runs on one box never read each other's files
scratch="$(mktemp -d)"; trap 'rm -rf "$scratch"' EXIT
# accept the old plain-array format too
if [ "$(jq -r 'type' "$difffile")" = "array" ]; then jq '{new: ., climbing: []}' "$difffile" > $scratch/hn-diff-obj.json; difffile=$scratch/hn-diff-obj.json; fi
count_new="$(jq '.new | length' "$difffile")"
count_climb="$(jq '.climbing | length' "$difffile")"
echo "new stories in top 10: $count_new"
echo "climbing stories: $count_climb"
if [ "$count_new" = "0" ] && [ "$count_climb" = "0" ]; then echo "nothing entered or climbed the top 10"; exit 0; fi

# hn-keywords-file: build keywords live in data/hn-keywords.txt (one grep -iE regex per line, # comments).
kw_file="${HN_KEYWORDS_FILE:-$(dirname "$0")/../data/hn-keywords.txt}"
match_kw() { # prints the first keyword line that matches $1, or nothing
  [ -f "$kw_file" ] || { grep -qiE 'github actions|webhook|agent' <<<"$1" && grep -oiE 'github actions|webhook|agent' <<<"$1" | head -1; return 0; }
  while IFS= read -r kw; do
    kw="$(printf '%s' "$kw" | tr -d '\r')"; [ -z "$kw" ] && continue; [ "${kw:0:1}" = "#" ] && continue
    if grep -qiE -- "$kw" <<<"$1"; then echo "$kw"; return 0; fi
  done < "$kw_file"
}
echo "keywords: $(grep -vE '^(#|$)' "$kw_file" 2>/dev/null | paste -sd '|' -)"
# tag every new/climbing story with the keyword that hit (null when none)
tagged=$scratch/hn-diff-tagged.json
jq -c '.' "$difffile" > "$tagged"
for sect in new climbing; do
  n="$(jq ".$sect | length" "$tagged")"
  for ((i=0; i<n; i++)); do
    t="$(jq -r ".$sect[$i].title" "$tagged")"
    k="$(match_kw "$t")"
    jq --arg k "$k" --arg s "$sect" --argjson i "$i" '.[$s][$i].keyword = (if $k == "" then null else $k end)' "$tagged" > "$tagged.tmp" && mv "$tagged.tmp" "$tagged"
    [ -n "$k" ] && echo "keyword hit: $k <- $t"
    # keyword-hit-stats: one TSV row per hit (Pacific time, keyword, HN id, title, run URL) in data/hn-keyword-hits.tsv.
    # Live runs append to the repo file (committed by scripts/hn-commit-keyword-hits.sh); dry runs only when
    # HN_KEYWORD_HITS_FILE is set, so fixture suites never touch the data file.
    if [ -n "$k" ]; then
      hits_file="${HN_KEYWORD_HITS_FILE:-}"
      if [ -z "$hits_file" ] && [ "${HN_WATCH_DRY:-0}" != "1" ]; then hits_file="$(dirname "$0")/../data/hn-keyword-hits.tsv"; fi
      if [ -n "$hits_file" ]; then
        [ -s "$hits_file" ] || printf 'time_pt\tkeyword\thn_id\ttitle\trun_url\n' > "$hits_file"
        hid="$(jq -r ".$sect[$i].id" "$tagged")"
        printf '%s\t%s\t%s\t%s\t%s\n' "$(TZ=America/Los_Angeles date '+%Y-%m-%dT%H:%M:%S%z')" "$k" "$hid" "$(tr '\t' ' ' <<<"$t")" "$run_url" >> "$hits_file"
        echo "keyword-hits: appended $k / HN $hid to $hits_file"
      fi
    fi
  done
done
difffile="$tagged"

num="$(gh issue list --repo "$repo" --state open --search '"HN watch" in:title' --json number,title \
  --jq '[.[] | select(.title == "HN watch")][0].number // empty')"
if [ -z "$num" ]; then
  url="$(gh issue create --repo "$repo" --title "HN watch" \
    --body "Stories that enter the Hacker News top 10, posted by the hn-frontpage workflow after each snapshot.")"
  num="${url##*/}"
  echo "created HN watch issue: $url"
fi

{
  echo "**HN top 10 update** ($(TZ=America/Los_Angeles date '+%Y-%m-%d %H:%M %Z'))"
  echo
  if [ "$count_new" != "0" ]; then
    echo "### New"
    jq -r '.new[] | "- #\(.rank) [\(.title)](\(.url)) — \(.score) points · [discuss](https://news.ycombinator.com/item?id=\(.id))\(if .keyword then " · 🔑 `\(.keyword)`" else "" end)"' "$difffile"
    echo
  fi
  if [ "$count_climb" != "0" ]; then
    echo "### Climbing"
    jq -r '.climbing[] | "- #\(.rank) [\(.title)](\(.url)) — \(.prev_score) → \(.score) points (+\(.gain)) · [discuss](https://news.ycombinator.com/item?id=\(.id))\(if .keyword then " · 🔑 `\(.keyword)`" else "" end)"' "$difffile"
    echo
  fi
  echo "Run: $run_url"
} > $scratch/hn-comment.md
cat $scratch/hn-comment.md
if [ "${HN_WATCH_DRY:-}" = "1" ]; then comment_url="(dry run, no comment)"; else
if [ "${NOTIFY_SKIP_COMMENT:-false}" = "true" ]; then
  comment_url="(skipped: NOTIFY_SKIP_COMMENT=true)"
else
  comment_url="$(gh issue comment "$num" --repo "$repo" --body-file $scratch/hn-comment.md)"
fi; fi
echo "comment: $comment_url"
echo "comment_url=$comment_url" >> "${GITHUB_OUTPUT:-/dev/null}"

# hn-watch-to-backlog: new stories whose title mentions GitHub Actions / webhook / agent become
# "Look at: <title>" issues labeled build, then label-to-backlog is dispatched for each one
# (issues opened with GITHUB_TOKEN don't fire issues:labeled, so we dispatch it directly).
# FORCE_KEYWORD=true treats the first new story as a match to prove the path.
look_at_urls=()
while IFS= read -r story; do
  [ -z "$story" ] && continue
  title="$(jq -r .title <<<"$story")"
  forced="$(jq -r '.forced_keyword // false' <<<"$story")"
  hit="$(jq -r '.keyword // empty' <<<"$story")"
  if [ -n "$hit" ] || [ "$forced" = "true" ]; then
    # look-at-dedupe: skip if any open or closed "Look at:" issue already carries this HN item id.
    item_id="$(jq -r .id <<<"$story")"
    existing="$(gh issue list --repo "$repo" --state all --limit 500 --search '"Look at:" in:title' --json number,body       --jq '[.[] | select(.body | test("item\\?id='"$item_id"'([^0-9]|$)"))][0].number // empty')"
    if [ -n "$existing" ]; then
      echo "look-at-dedupe: HN item $item_id already has issue #$existing, skipping ($title)"
      # forced-look-at-autoclose: a forced-test Look at: issue (off-topic story opened by force_keyword) gets no
      # seen-again comment, wake or bump unless the story now hits a real keyword.
      if [ -z "$hit" ] && gh issue view "$existing" --repo "$repo" --json labels --jq '[.labels[].name] | index("forced-test")' | grep -qv null; then
        echo "forced-test: #$existing is a forced test issue, no seen-again for it ($title)"
        continue
      fi
      # seen-again-skip-built-bump-wake: a Look at: issue whose backlog line is already checked off still gets the
      # seen-again comment (signal), but no builder wake and no backlog bump, so a built story re-entering the
      # top 10 stops spending builder wakes (#109 woke the builder 10+ times after it was built).
      built_line="$(grep -m1 "^- \[x\].*(from issue #$existing[^0-9]" "$(dirname "$0")/../build/BACKLOG.md" 2>/dev/null || true)"
      built_receipt="$(grep -o 'build/receipts/[^`) ]*\.md' <<<"$built_line" | head -1 || true)"
      # notify-force-unbuilt-single-block (was two blocks from fixture-dispatch-unbuilt-case): SEEN_AGAIN_FORCE_UNBUILT=1
      # or =true ignores the checked line, so the wake (seen-again webhook, HTTP 200) branch can be proven end to end
      # on a built fixture like hn-109. The hot guard below still reads the real line. A forced run never bumps the
      # backlog (the real line is checked).
      force_unbuilt=false
      case "${SEEN_AGAIN_FORCE_UNBUILT:-false}" in 1|true) want_force=true ;; *) want_force=false ;; esac
      if [ "$want_force" = "true" ] && [ -n "$built_line" ]; then
        echo "seen-again: SEEN_AGAIN_FORCE_UNBUILT=${SEEN_AGAIN_FORCE_UNBUILT}, treating built #$existing as unbuilt"
        built_line=""; built_receipt=""; force_unbuilt=true
      fi
      # look-at-seen-again-comment: a re-entering story adds signal to the existing issue.
      seen_body="seen again in the HN top 10: #$(jq -r .rank <<<"$story") · $(jq -r .score <<<"$story") points · [discuss](https://news.ycombinator.com/item?id=$item_id) ($(TZ=America/Los_Angeles date '+%Y-%m-%d %H:%M %Z'))
Run: $run_url"
      if [ -n "$built_line" ]; then
        seen_body="$seen_body
Already built: ${built_receipt:-backlog line checked off} (no builder wake, no backlog bump)"
        echo "seen-again: #$existing already built (${built_receipt:-checked}), no wake, no bump"
      fi
      if [ "${HN_WATCH_DRY:-}" = "1" ] || [ "${SEEN_AGAIN_SKIP:-false}" = "true" ]; then
        echo "seen-again: would comment on #$existing: $seen_body"
      else
        seen_url="$(gh issue comment "$existing" --repo "$repo" --body "$seen_body")"
        echo "seen-again comment: $seen_url"
        look_at_urls+=("$seen_url")
        # seen-again-wake-event: tell the HH builder a Look at: story came back, so it can bump that backlog line.
        if [ -n "$built_line" ]; then
          echo "seen-again wake: skipped, #$existing already built"
        elif [ -n "${BUILD_HH_WEBHOOK_URL:-}" ]; then
          seen_evt="$(jq -n --argjson issue "$existing" --argjson rank "$(jq .rank <<<"$story")" --argjson score "$(jq .score <<<"$story")" \
            --arg comment_url "$seen_url" --arg run_url "$run_url" --arg title "$title" \
            --arg forced "$force_unbuilt" \
            '{event:"look-at-seen-again", issue:$issue, title:$title, rank:$rank, score:$score, comment_url:$comment_url, run_url:$run_url, forced_unbuilt:($forced=="true")}')"
          seen_code="$(curl -sS -o $scratch/seen-again-webhook-out -w "%{http_code}" -X POST "$BUILD_HH_WEBHOOK_URL" \
            -H "Authorization: Bearer ${BUILD_HH_WEBHOOK_KEY:-}" -H "Content-Type: application/json" -d "$seen_evt")"
          echo "seen-again webhook HTTP status: $seen_code"
        else echo "seen-again webhook: BUILD_HH_WEBHOOK_URL not set, skipping"; fi
        # seen-again-bump-in-workflow: move this issue's backlog line to the top of the open list and
        # commit it in the same job, so a returning story jumps the queue even while the builder sleeps.
        if [ "$force_unbuilt" = "true" ]; then
          echo "seen-again bump: skipped, forced-unbuilt test run for #$existing"
        elif [ "${SEEN_AGAIN_BUMP:-true}" = "true" ] && [ -z "$built_line" ]; then
          root="$(cd "$(dirname "$0")/.." && pwd)"
          git -C "$root" pull -q --rebase origin main 2>/dev/null || echo "seen-again bump: pull failed, bumping on local copy"
          set +e; NO_COMMIT=1 python3 "$root/scripts/bump-look-at.py" "$existing" "$root/build/BACKLOG.md"; bump_rc=$?; set -e
          if [ "$bump_rc" = "0" ] && ! git -C "$root" diff --quiet -- build/BACKLOG.md; then
            git -C "$root" add build/BACKLOG.md
            git -C "$root" commit -q -m "backlog: bump #$existing (seen again)" -m "Run: $run_url"
            pushed=no
            for i in 1 2 3; do
              if git -C "$root" pull -q --rebase origin main && git -C "$root" push -q origin HEAD:main; then pushed=yes; break; fi
              sleep 5
            done
            echo "seen-again bump: committed $(git -C "$root" rev-parse --short HEAD) 'backlog: bump #$existing (seen again)' pushed=$pushed"
          else
            echo "seen-again bump: no change for #$existing (rc=$bump_rc)"
          fi
        fi
      fi
      # seen-again-count-label: at 3+ "seen again" comments, label the issue hot and reopen it if closed.
      seen_count="$(gh api "repos/$repo/issues/$existing/comments" --paginate --jq '[.[] | select(.body | startswith("seen again in the HN top 10"))] | length' | awk '{s+=$1} END {print s+0}')"
      echo "seen-again count on #$existing: $seen_count"
      # hot-relabel-guard: a Look at: issue whose backlog line is already checked off stays un-hot
      # (hot-skips-built-lines removes hot from built issues; this keeps the next seen-again from re-adding it).
      if grep -q "^- \[x\].*(from issue #$existing[^0-9]" "$(dirname "$0")/../build/BACKLOG.md" 2>/dev/null; then
        echo "seen-again: #$existing backlog line already built, not labeling hot (hot-skips-built-lines)"
      elif [ "$seen_count" -ge "${SEEN_AGAIN_HOT_AT:-3}" ]; then
        if [ "${HN_WATCH_DRY:-}" = "1" ]; then echo "seen-again: would label #$existing hot and reopen if closed"; else
          gh label create hot --repo "$repo" --color D93F0B --description "Look at: story that keeps re-entering the HN top 10" 2>/dev/null || true
          gh issue edit "$existing" --repo "$repo" --add-label hot >/dev/null && echo "labeled #$existing hot ($seen_count seen-again comments)"
          if [ "$(gh issue view "$existing" --repo "$repo" --json state --jq .state)" = "CLOSED" ]; then
            gh issue reopen "$existing" --repo "$repo" --comment "Reopened: seen again $seen_count times in the HN top 10. Run: $run_url" >/dev/null && echo "reopened #$existing"
          else echo "#$existing already open"; fi
        fi
      fi
      continue
    fi
    if [ "${HN_WATCH_DRY:-}" = "1" ]; then echo "dry run: would open \"Look at: $title\" (HN item $item_id)"; continue; fi
    {
      echo "HN story that matched the build keywords in data/hn-keywords.txt$( [ -n "$hit" ] && echo " (keyword: \`$hit\`)")$( [ "$forced" = "true" ] && echo ' (forced match via force_keyword dispatch input)')."
      echo
      echo "Look at this story and decide what to build from it: $(jq -r .url <<<"$story")"
      echo "HN discussion: https://news.ycombinator.com/item?id=$(jq -r .id <<<"$story")"
      echo "Found by hn-frontpage run: $run_url"
    } > $scratch/look-at-body.md
    gh label create build --repo "$repo" --color 0E8A16 2>/dev/null || true
    # forced-look-at-autoclose: a forced match with no real keyword hit is tagged forced-test, so label-to-backlog
    # closes it with a "forced test" comment instead of adding a backlog line (dedupe still sees it).
    look_labels="build"
    if [ -z "$hit" ] && [ "$forced" = "true" ]; then
      gh label create forced-test --repo "$repo" --color BFD4F2 --description "Look at: issue opened by a forced keyword test, not a real match" 2>/dev/null || true
      look_labels="build,forced-test"
    fi
    look_url="$(gh issue create --repo "$repo" --title "Look at: $title" --label "$look_labels" --body-file $scratch/look-at-body.md)"
    echo "opened look-at issue: $look_url"
    look_at_urls+=("$look_url")
    gh workflow run label-to-backlog.yml --repo "$repo" -f issue="${look_url##*/}" && echo "dispatched label-to-backlog for #${look_url##*/}"
  fi
done < <(jq -c --arg force "${FORCE_KEYWORD:-false}" '.new | to_entries[] | .value + {forced_keyword: ((.value.forced_keyword // false) or ($force == "true" and .key == 0))}' "$difffile")
look_at_json="$(printf '%s
' "${look_at_urls[@]:-}" | jq -R . | jq -s 'map(select(length > 0))')"
echo "look-at issues: $look_at_json"

if [ -z "${BUILD_HH_WEBHOOK_URL:-}" ]; then echo "BUILD_HH_WEBHOOK_URL not set, skipping webhook"; exit 0; fi
body="$(jq -n --arg run_url "$run_url" --arg comment_url "$comment_url" --argjson look_at "$look_at_json" --slurpfile s "$difffile" \
  '{event:"hn-new-story", titles: [$s[0].new[].title], climbing: [$s[0].climbing[] | {title, prev_score, score, gain}], run_url:$run_url, comment_url:$comment_url, look_at_issues:$look_at}')"
code="$(curl -sS -o $scratch/hn-webhook-out -w "%{http_code}" -X POST "$BUILD_HH_WEBHOOK_URL" \
  -H "Authorization: Bearer ${BUILD_HH_WEBHOOK_KEY:-}" -H "Content-Type: application/json" -d "$body")"
echo "webhook HTTP status: $code"
[ "$code" = "200" ]
