#!/usr/bin/env bash
# Tests scripts/unshipped-builds.sh (picked up by tests/run-all.sh): makes 3 throwaway worktrees in a temp base
# (shipped = at origin/main, ahead = one local commit, dirty = an uncommitted file) and checks only ahead + dirty are listed.
set -u
cd "$(dirname "$0")/.."
root="$(pwd)"; base="$(mktemp -d)"; fail=0
git fetch -q origin main 2>/dev/null || true
for s in ut-shipped ut-ahead ut-dirty; do git worktree add -q -B "build/$s" "$base/$s" origin/main; done
git -C "$base/ut-ahead" -c user.name=t -c user.email=t@t commit -q --allow-empty -m "local only work"
echo x > "$base/ut-dirty/scratch.txt"
out="$(BUILDER_MAIN_CHECKOUT="$root" BUILDER_WORKTREE_BASE="$base" UNSHIPPED_NO_FETCH=1 bash scripts/unshipped-builds.sh)"
echo "$out"
chk() { if eval "$2"; then echo "PASS $1"; else echo "FAIL $1"; fail=1; fi; }
chk "ahead listed with 1 unpushed" '[[ "$out" == *"| ut-ahead | 1 | 0 | "*"local only work"* ]]'
chk "dirty listed with 1 dirty file" '[[ "$out" == *"| ut-dirty | 0 | 1 | "* ]]'
chk "shipped not listed" '[[ "$out" != *"| ut-shipped |"* ]]'
chk "count line" '[[ "$out" == *"unshipped: 2 of 3 builder folders"* ]]'
for s in ut-shipped ut-ahead ut-dirty; do git worktree remove --force "$base/$s"; git branch -q -D "build/$s"; done
rm -rf "$base"
if [ "$fail" = 0 ]; then echo "unshipped-builds test: PASS"; else echo "unshipped-builds test: FAIL"; fi
exit "$fail"
