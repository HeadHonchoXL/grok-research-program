#!/usr/bin/env bash
# builder-worktree: give one HH builder run its own folder so parallel runs never share a checkout.
# Usage: scripts/builder-worktree.sh <slug>   -> prints the folder path on the last line
# Makes /workspace/hh-builds/<slug> as a git worktree of the main checkout on branch build/<slug>,
# starting at the latest origin/main, with the repo's git identity. Ship from it with:
#   cd /workspace/hh-builds/<slug> && git pull --rebase origin main && git push origin HEAD:main
# Clean up afterwards with: scripts/builder-worktree.sh --remove <slug>
set -euo pipefail
main="${BUILDER_MAIN_CHECKOUT:-/workspace/grok-research-program}"
base="${BUILDER_WORKTREE_BASE:-/workspace/hh-builds}"
if [ "${1:-}" = "--remove" ]; then
  slug="${2:?slug}"
  git -C "$main" worktree remove --force "$base/$slug"
  git -C "$main" branch -D "build/$slug" 2>/dev/null || true
  echo "removed $base/$slug"
  exit 0
fi
slug="${1:?usage: builder-worktree.sh <slug>}"
dir="$base/$slug"
mkdir -p "$base"
git -C "$main" fetch -q origin main
if [ -d "$dir" ]; then
  echo "worktree exists, updating: $dir"
  git -C "$dir" pull -q --rebase origin main
else
  git -C "$main" worktree add -q -B "build/$slug" "$dir" origin/main
fi
name="$(git -C "$main" config user.name || true)"; email="$(git -C "$main" config user.email || true)"
[ -n "$name" ] && git -C "$dir" config user.name "$name"
[ -n "$email" ] && git -C "$dir" config user.email "$email"
echo "branch: $(git -C "$dir" rev-parse --abbrev-ref HEAD) at $(git -C "$dir" rev-parse --short HEAD) ($(git -C "$dir" log -1 --format=%s))"
echo "identity: $(git -C "$dir" config user.name) <$(git -C "$dir" config user.email)>"
echo "$dir"
