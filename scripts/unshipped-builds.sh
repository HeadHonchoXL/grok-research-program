#!/usr/bin/env bash
# unshipped-builds: list every HH builder worktree (/workspace/hh-builds/<slug>) that holds work not on origin/main.
# Run it first on every builder wake, then ship (git pull --rebase origin main && git push origin HEAD:main)
# or drop (scripts/builder-worktree.sh --remove <slug>) each listed folder before taking a new backlog item.
# Usage: scripts/unshipped-builds.sh [--all]     (--all also prints folders that are fully shipped)
# Env: BUILDER_MAIN_CHECKOUT (default /workspace/grok-research-program), BUILDER_WORKTREE_BASE (default /workspace/hh-builds),
#      UNSHIPPED_NO_FETCH=1 to skip git fetch.
# "unpushed" counts commits on the branch whose patch is not on origin/main (git cherry, so rebased+pushed commits count as shipped).
# "dirty" counts uncommitted changed/untracked files. A folder is listed when unpushed>0 or dirty>0.
# "receipt" says whether build/receipts/*-<slug>.md already exists on origin/main (shipped by another run -> safe to drop).
# Last line: "unshipped: N of M builder folders". Exit 0 always.
set -uo pipefail
main="${BUILDER_MAIN_CHECKOUT:-/workspace/grok-research-program}"
base="${BUILDER_WORKTREE_BASE:-/workspace/hh-builds}"
all=0; [ "${1:-}" = "--all" ] && all=1
[ "${UNSHIPPED_NO_FETCH:-}" = 1 ] || git -C "$main" fetch -q origin main 2>/dev/null || true
now=$(date +%s)
total=0; listed=0
printf '| slug | unpushed | dirty | last commit | age | receipt on main |\n|---|---|---|---|---|---|\n'
while IFS= read -r line; do
  case "$line" in "worktree "*) dir="${line#worktree }";; *) continue;; esac
  case "$dir" in "$base"/*) ;; *) continue;; esac
  [ -d "$dir" ] || continue
  slug="${dir#$base/}"
  total=$((total+1))
  unpushed=$(git -C "$dir" cherry origin/main HEAD 2>/dev/null | grep -c '^+' || true)
  dirty=$(git -C "$dir" status --porcelain 2>/dev/null | wc -l | tr -d ' ')
  if [ "$unpushed" -gt 0 ]; then
    ref=$(git -C "$dir" cherry origin/main HEAD | grep '^+' | tail -1 | cut -c3-)
  else ref=HEAD; fi
  subj=$(git -C "$dir" log -1 --format='%h %s' "$ref" | cut -c1-70)
  ts=$(git -C "$dir" log -1 --format=%ct "$ref")
  if [ "$dirty" -gt 0 ]; then
    mt=$(git -C "$dir" status --porcelain | cut -c4- | while read -r f; do stat -c %Y "$dir/$f" 2>/dev/null; done | sort -n | tail -1)
    [ -n "$mt" ] && [ "$mt" -gt "$ts" ] && ts=$mt
  fi
  mins=$(( (now - ts) / 60 ))
  if [ "$mins" -ge 60 ]; then age="$((mins/60))h$((mins%60))m"; else age="${mins}m"; fi
  if git -C "$main" ls-tree -r --name-only origin/main build/receipts/ | grep -q -- "-$slug\.md$"; then rc=yes; else rc=no; fi
  if [ "$unpushed" -gt 0 ] || [ "$dirty" -gt 0 ] || [ "$all" = 1 ]; then
    [ "$unpushed" -gt 0 ] || [ "$dirty" -gt 0 ] && listed=$((listed+1))
    printf '| %s | %s | %s | %s | %s | %s |\n' "$slug" "$unpushed" "$dirty" "$subj" "$age" "$rc"
  fi
done < <(git -C "$main" worktree list --porcelain)
echo
echo "unshipped: $listed of $total builder folders"
exit 0
