#!/usr/bin/env bash
# orphan-receipt-auto-salvage: land a receipt that only exists in a builder folder that is about to be dropped.
# Usage: scripts/salvage-receipt.sh <slug> <receipt-path>
#   Reads <receipt-path> from $BUILDER_WORKTREE_BASE/<slug> (working tree first, then any commit on its branch),
#   makes a fresh builder worktree salvage-<slug> from origin/main, copies the receipt in, checks off the
#   backlog line for **<slug>** (appending "Shipped in `<path>` (salvaged from dropped folder)") when it is
#   still unchecked, commits "build: salvage <slug> receipt", ships it with scripts/ship-build.sh salvage-<slug>,
#   then removes the salvage worktree.
# Prints "salvage: SHIPPED <slug> <path> <sha>" on success, "salvage: ALREADY <slug> <path>" if main already has it,
#   or "salvage: FAILED <slug> <path> (<why>)". Exit 0 on SHIPPED/ALREADY, non-zero otherwise.
# Env: BUILDER_MAIN_CHECKOUT, BUILDER_WORKTREE_BASE (same defaults as builder-worktree.sh), SHIP_DRY=1 passes through.
set -uo pipefail
slug="${1:?usage: salvage-receipt.sh <slug> <receipt-path>}"
path="${2:?usage: salvage-receipt.sh <slug> <receipt-path>}"
main="${BUILDER_MAIN_CHECKOUT:-/workspace/grok-research-program}"
base="${BUILDER_WORKTREE_BASE:-/workspace/hh-builds}"
here="$(cd "$(dirname "$0")" && pwd)"
src="$base/$slug"
git -C "$main" fetch -q origin main 2>/dev/null || true
if git -C "$main" cat-file -e "origin/main:$path" 2>/dev/null; then echo "salvage: ALREADY $slug $path"; exit 0; fi
tmp="$(mktemp)"
if [ -f "$src/$path" ]; then cp "$src/$path" "$tmp"
else
  h="$(git -C "$src" log --format=%H -1 -- "$path" 2>/dev/null)"
  if [ -z "$h" ] || ! git -C "$src" show "$h:$path" >"$tmp" 2>/dev/null; then
    echo "salvage: FAILED $slug $path (receipt not found in $src)"; rm -f "$tmp"; exit 2
  fi
fi
sv="salvage-$slug"
out="$(bash "$here/builder-worktree.sh" "$sv" 2>&1)" || { echo "salvage: FAILED $slug $path (worktree: $out)"; rm -f "$tmp"; exit 3; }
dir="$(printf '%s\n' "$out" | tail -1)"
mkdir -p "$dir/$(dirname "$path")"
cp "$tmp" "$dir/$path"; rm -f "$tmp"
note="Shipped in \`$path\` (salvaged from dropped folder $slug)."
if grep -q -- "^- \[ \] \*\*$slug\*\*" "$dir/build/BACKLOG.md"; then
  python3 - "$dir/build/BACKLOG.md" "$slug" "$note" <<'PY'
import sys
p, slug, note = sys.argv[1:4]
lines = open(p).read().split("\n")
for i, l in enumerate(lines):
    if l.startswith("- [ ] **%s**" % slug):
        lines[i] = "- [x] **%s** — %s Original:%s" % (slug, note, l[len("- [ ] **%s**" % slug):].replace(" —", "", 1))
        break
open(p, "w").write("\n".join(lines))
PY
  echo "salvage: checked off backlog line **$slug**"
else
  echo "salvage: no unchecked backlog line for **$slug** (left backlog as is)"
fi
git -C "$dir" add "$path" build/BACKLOG.md
git -C "$dir" commit -q -m "build: salvage $slug receipt" || { echo "salvage: FAILED $slug $path (commit)"; exit 4; }
sout="$(bash "$here/ship-build.sh" "$sv" 2>&1)"; rc=$?
printf '%s\n' "$sout" | sed 's/^/  /'
if [ "$rc" = 0 ]; then
  sha="$(git -C "$dir" rev-parse --short HEAD)"
  bash "$here/builder-worktree.sh" --remove "$sv" >/dev/null 2>&1 || true
  echo "salvage: SHIPPED $slug $path $sha${SHIP_DRY:+ (SHIP_DRY=1, not pushed)}"
  exit 0
fi
echo "salvage: FAILED $slug $path (ship-build exit $rc, folder kept at $dir)"
exit 5
