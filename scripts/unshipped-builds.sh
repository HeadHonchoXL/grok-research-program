#!/usr/bin/env bash
# unshipped-builds: list every HH builder worktree (/workspace/hh-builds/<slug>) that holds work not on origin/main.
# Run it first on every builder wake, then ship (git pull --rebase origin main && git push origin HEAD:main)
# or drop (scripts/builder-worktree.sh --remove <slug>) each listed folder before taking a new backlog item.
# Usage: scripts/unshipped-builds.sh [--all] [--ship] [--drop-shipped]   (--all also prints folders that are fully shipped)
#   --ship: after the table, run scripts/ship-build.sh <slug> on every listed folder that has unpushed commits,
#           no uncommitted tracked changes, and is at least UNSHIPPED_SHIP_MIN_AGE minutes old (default 20),
#           printing "sweep: SHIPPED <slug>" or "sweep: REFUSED <slug> (exit N)" per folder (SKIP lines say why others were left).
#           SKIP lines name the dirty tracked files. A folder whose only dirty tracked files are data/* and is at least
#           UNSHIPPED_DATA_RESET_MIN_AGE minutes old (default 60) gets "git checkout -- data/" (sweep: RESET) and is shipped.
#           A folder with non-data dirty files that is at least UNSHIPPED_DROP_MIN_AGE minutes old (default 60) and whose
#           work is already on origin/main (its receipt, a "build: <slug>" commit, or files its receipt names) prints
#           "sweep: DROP-CANDIDATE <slug> (already on main: <files>)" instead of SKIP.
#   --drop-shipped: with --ship, remove each DROP-CANDIDATE folder (scripts/builder-worktree.sh --remove <slug>) after
#           saving its unpushed commits as a patch in $BUILDER_WORKTREE_BASE/.dropped/<slug>.patch (sweep: DROPPED).
# sweep-stale-deleted-file: a folder that would SKIP for non-data dirty files, is at least UNSHIPPED_DROP_MIN_AGE minutes
#           old (default 60), and whose work is already on origin/main (its receipt build/receipts/*-<slug>.md, files from
#           "build: <slug>" commits on main, or files its unpushed commits added) prints
#           "sweep: DROP-CANDIDATE <slug> (already on main: <files>)". With --drop-shipped it is removed
#           (scripts/builder-worktree.sh --remove <slug>, "sweep: DROPPED <slug>"). Receipts the folder holds that are not on main
#           are listed as "sweep: ORPHAN-RECEIPT <slug> <path>" so they can be salvaged first.
# Env: BUILDER_MAIN_CHECKOUT (default /workspace/grok-research-program), BUILDER_WORKTREE_BASE (default /workspace/hh-builds),
#      UNSHIPPED_NO_FETCH=1 to skip git fetch.
# "unpushed" counts commits on the branch whose patch is not on origin/main (git cherry, so rebased+pushed commits count as shipped).
# "dirty" counts uncommitted changed/untracked files. A folder is listed when unpushed>0 or dirty>0.
# "receipt" says whether build/receipts/*-<slug>.md already exists on origin/main (shipped by another run -> safe to drop).
# Last line: "unshipped: N of M builder folders". Exit 0 always.
set -uo pipefail
main="${BUILDER_MAIN_CHECKOUT:-/workspace/grok-research-program}"
base="${BUILDER_WORKTREE_BASE:-/workspace/hh-builds}"
all=0; ship=0; dropshipped=0
for a in "$@"; do case "$a" in --all) all=1;; --ship) ship=1;; --drop-shipped) dropshipped=1; ship=1;; esac; done
dropage="${UNSHIPPED_DROP_MIN_AGE:-60}"
# on_main_files <slug> <dir>: print files showing the slug's work is already on origin/main (empty when none).
on_main_files() {
  local slug="$1" dir="$2" f
  {
    git -C "$main" ls-tree -r --name-only origin/main build/receipts/ | grep -- "-$slug\.md$"
    git -C "$main" log origin/main --format=%H -E --grep="^build: $slug( |$)" | while read -r h; do
      git -C "$main" diff-tree --no-commit-id --name-only -r "$h"
    done | grep -v '^build/BACKLOG.md$' | grep -v '^data/'
    git -C "$dir" cherry origin/main HEAD | grep '^+' | cut -c3- | while read -r h; do
      git -C "$dir" diff-tree --no-commit-id --name-only --diff-filter=A -r "$h"
    done
  } | sort -u | while read -r f; do
    [ -n "$f" ] && git -C "$main" cat-file -e "origin/main:$f" 2>/dev/null && echo "$f"
  done
}
minage="${UNSHIPPED_SHIP_MIN_AGE:-20}"
dataage="${UNSHIPPED_DATA_RESET_MIN_AGE:-60}"
cands=()

# on_main <slug>: print what of this folder's work is already on origin/main (empty = nothing found).
on_main() {
  local slug="$1" dir="$base/$1" hits=() f c rcpt
  for f in $(git -C "$main" ls-tree -r --name-only origin/main build/receipts/ | grep -- "-$slug\.md$"); do hits+=("$f"); done
  for c in $(git -C "$main" log origin/main --format=%h -F --grep="build: $slug" -n 5); do hits+=("commit:$c"); done
  [ "${#hits[@]}" -gt 0 ] || return 0
  rcpt=$(git -C "$dir" ls-tree -r --name-only HEAD build/receipts/ | grep -- "-$slug\.md$" | head -1)
  if [ -n "$rcpt" ]; then
    for f in $(git -C "$dir" show "HEAD:$rcpt" | grep -o '`[^` ]*`' | tr -d '`' | grep -E '^(\.github|scripts|tests|data|build)/' | sort -u); do
      git -C "$main" cat-file -e "origin/main:$f" 2>/dev/null && hits+=("$f")
    done
  fi
  printf '%s\n' "${hits[@]}" | awk '!seen[$0]++' | tr '\n' ' ' | sed 's/ $//'
}
[ "${UNSHIPPED_NO_FETCH:-}" = 1 ] || git -C "$main" fetch -q origin main 2>/dev/null || true
now=$(date +%s)
total=0; listed=0
printf '| slug | unpushed | dirty | last commit | age | receipt on main |\n|---|---|---|---|---|---|\n'
while IFS= read -r line; do
  case "$line" in "worktree "*) dir="${line#worktree }";; *) continue;; esac
  case "$dir" in "$base"/*) ;; *) continue;; esac
  [ -d "$dir" ] || continue
  slug="${dir#"$base"/}"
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
  if [ "$unpushed" -gt 0 ]; then
    tdirty=$(git -C "$dir" status --porcelain --untracked-files=no 2>/dev/null | wc -l | tr -d ' ')
    cands+=("$slug|$tdirty|$mins")
  fi
done < <(git -C "$main" worktree list --porcelain)
echo
echo "unshipped: $listed of $total builder folders"
if [ "$ship" = 1 ]; then
  echo
  echo "sweep: shipping folders with unpushed commits, clean tracked tree, age >= ${minage}m"
  shipped=0; refused=0; skipped=0; dropc=0; dropped=0
  for c in "${cands[@]}"; do
    IFS='|' read -r slug tdirty mins <<<"$c"
    if [ "$tdirty" -gt 0 ]; then
      dfiles=$(git -C "$base/$slug" status --porcelain --untracked-files=no | cut -c4- | tr '\n' ' ' | sed 's/ $//')
      nondata=$(git -C "$base/$slug" status --porcelain --untracked-files=no | cut -c4- | grep -cv '^data/' || true)
      if [ "$nondata" = 0 ] && [ "$mins" -ge "$dataage" ]; then
        echo "sweep: RESET $slug (only data/ snapshots dirty, ${mins}m old >= ${dataage}m): git checkout -- data/ [$dfiles]"
        git -C "$base/$slug" checkout -- data/
        tdirty=0
      else
        if [ "$nondata" != 0 ]; then
          if [ "$mins" -ge "$dropage" ]; then
            onmain=$(on_main_files "$slug" "$base/$slug" | tr '\n' ' ' | sed 's/ $//')
            if [ -n "$onmain" ]; then
              echo "sweep: DROP-CANDIDATE $slug (already on main: $onmain)"
              git -C "$base/$slug" cherry origin/main HEAD | grep '^+' | cut -c3- | while read -r h; do
                git -C "$base/$slug" diff-tree --no-commit-id --name-only -r "$h"
              done | grep '^build/receipts/' | sort -u | while read -r f; do
                git -C "$main" cat-file -e "origin/main:$f" 2>/dev/null || echo "sweep: ORPHAN-RECEIPT $slug $f"
              done
              if [ "$dropshipped" = 1 ]; then
                bash "$main/scripts/builder-worktree.sh" --remove "$slug" >/dev/null 2>&1 && echo "sweep: DROPPED $slug" || echo "sweep: DROP-FAILED $slug"
              fi
              skipped=$((skipped+1)); continue
            fi
            echo "sweep: no-drop $slug (${mins}m old but nothing from it found on origin/main)"
          fi
        fi
        if [ "$nondata" -gt 0 ] && [ "$mins" -ge "$dropage" ]; then
          om="$(on_main "$slug")"
          if [ -n "$om" ]; then
            echo "sweep: DROP-CANDIDATE $slug (already on main: $om) [dirty: $dfiles]"
            if [ "$dropship" = 1 ]; then
              mkdir -p "$base/.dropped"
              git -C "$base/$slug" format-patch -q --stdout origin/main..HEAD > "$base/.dropped/$slug.patch"
              git -C "$base/$slug" diff HEAD > "$base/.dropped/$slug.dirty.diff"
              bash "$main/scripts/builder-worktree.sh" --remove "$slug" | sed 's/^/  /'
              echo "sweep: DROPPED $slug (patch saved: $base/.dropped/$slug.patch)"; dropped=$((dropped+1))
            fi
            dropc=$((dropc+1)); continue
          fi
        fi
        if [ "$nondata" = 0 ]; then why="only data/ dirty but ${mins}m old, under ${dataage}m"
        elif [ "$mins" -lt "$dropage" ]; then why="$nondata non-data file(s), ${mins}m old, under ${dropage}m for drop check"
        else why="$nondata non-data file(s), work not found on main"; fi
        echo "sweep: SKIP $slug ($tdirty uncommitted tracked files: $dfiles; $why)"; skipped=$((skipped+1)); continue
      fi
    fi
    if [ "$mins" -lt "$minage" ]; then echo "sweep: SKIP $slug (${mins}m old, under ${minage}m, may still be in use)"; skipped=$((skipped+1)); continue; fi
    out="$(bash "$main/scripts/ship-build.sh" "$slug" 2>&1)"; rc=$?
    printf '%s\n' "$out" | sed 's/^/  /'
    if [ "$rc" = 0 ]; then echo "sweep: SHIPPED $slug${SHIP_DRY:+ (SHIP_DRY=1, not pushed)}"; shipped=$((shipped+1))
    else
      git -C "$base/$slug" rebase --abort 2>/dev/null || true
      echo "sweep: REFUSED $slug (exit $rc)"; refused=$((refused+1))
    fi
  done
  echo "sweep: shipped $shipped, refused $refused, skipped $skipped, drop-candidates $dropc, dropped $dropped"
fi
exit 0
