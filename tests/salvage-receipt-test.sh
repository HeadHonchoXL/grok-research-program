#!/usr/bin/env bash
# salvage-checkoff-proof: end-to-end test of the check-off branch of scripts/salvage-receipt.sh (picked up by run-all.sh).
# Builds a throwaway world in a temp dir: a bare origin, a main checkout holding copies of the real sweep scripts and a
# BACKLOG with "- [ ] **zz-plant**", a "build: zz-plant (code)" commit on main (so the folder counts as already shipped),
# and a planted builder folder under a temp BUILDER_WORKTREE_BASE whose unpushed commit adds a receipt main lacks plus
# an uncommitted tracked edit (so the sweep sees it as a stale drop candidate). Then runs
# unshipped-builds.sh --drop-shipped and checks the temp origin got the receipt, the line is "- [x]", and the folder is gone.
set -u
cd "$(dirname "$0")/.."
root="$(pwd)"; tmp="$(mktemp -d)"; fail=0
origin="$tmp/origin.git"; seed="$tmp/seed"; main="$tmp/main"; base="$tmp/hh-builds"
receipt="build/receipts/2026-12-06-zz-plant.md"
g() { git -c user.name=t -c user.email=t@t "$@"; }
git init -q --bare -b main "$origin"
git init -q -b main "$seed"
mkdir -p "$seed/scripts" "$seed/build/receipts"
for s in unshipped-builds.sh salvage-receipt.sh builder-worktree.sh ship-build.sh; do cp "$root/scripts/$s" "$seed/scripts/$s"; done
printf '# Build backlog\n\n- [ ] **zz-plant** — planted test line for salvage-checkoff-proof.\n\n- [ ] **zz-other** — must stay unchecked.\n' > "$seed/build/BACKLOG.md"
g -C "$seed" add -A; g -C "$seed" commit -q -m "seed"
echo 'echo zz-plant' > "$seed/scripts/zz-plant.sh"
g -C "$seed" add -A; g -C "$seed" commit -q -m "build: zz-plant (code)"
git -C "$seed" push -q "$origin" main
git clone -q "$origin" "$main"
git -C "$main" config user.name "salvage-test"; git -C "$main" config user.email "salvage-test@example.invalid"
mkdir -p "$base"
git -C "$main" worktree add -q -B build/zz-plant "$base/zz-plant" origin/main
mkdir -p "$base/zz-plant/build/receipts"
echo "# zz-plant receipt (planted by tests/salvage-receipt-test.sh)" > "$base/zz-plant/$receipt"
g -C "$base/zz-plant" add "$receipt"; g -C "$base/zz-plant" commit -q -m "build: zz-plant receipt"
echo 'echo dirty' >> "$base/zz-plant/scripts/zz-plant.sh"
out="$(BUILDER_MAIN_CHECKOUT="$main" BUILDER_WORKTREE_BASE="$base" UNSHIPPED_DROP_MIN_AGE=0 UNSHIPPED_SHIP_MIN_AGE=0 \
  bash "$main/scripts/unshipped-builds.sh" --drop-shipped 2>&1)"
echo "$out"
git -C "$main" fetch -q origin main
bl="$(git -C "$main" show origin/main:build/BACKLOG.md)"
echo "--- origin/main build/BACKLOG.md after sweep:"; echo "$bl"
echo "--- origin/main log:"; git -C "$main" log --oneline origin/main
chk() { if eval "$2"; then echo "PASS $1"; else echo "FAIL $1"; fail=1; fi; }
chk "sweep flagged drop candidate" '[[ "$out" == *"sweep: DROP-CANDIDATE zz-plant"* ]]'
chk "sweep saw orphan receipt" '[[ "$out" == *"sweep: ORPHAN-RECEIPT zz-plant $receipt"* ]]'
chk "salvage checked off line" '[[ "$out" == *"salvage: checked off backlog line **zz-plant**"* ]]'
chk "sweep SALVAGED" '[[ "$out" == *"sweep: SALVAGED zz-plant $receipt"* ]]'
chk "sweep DROPPED folder" '[[ "$out" == *"sweep: DROPPED zz-plant"* ]] && [ ! -d "$base/zz-plant" ]'
chk "temp origin has receipt" 'git -C "$main" cat-file -e "origin/main:$receipt"'
chk "line is [x] on origin" 'grep -q -- "^- \[x\] \*\*zz-plant\*\* — Shipped in \`$receipt\` (salvaged from dropped folder zz-plant)" <<<"$bl"'
chk "other line untouched" 'grep -q -- "^- \[ \] \*\*zz-other\*\*" <<<"$bl"'
chk "salvage commit on origin" '[[ "$(git -C "$main" log -1 --format=%s origin/main)" == "build: salvage zz-plant receipt" ]]'
chk "salvage worktree removed" '[ ! -d "$base/salvage-zz-plant" ]'
rm -rf "$tmp"
if [ "$fail" = 0 ]; then echo "salvage-receipt test: PASS"; else echo "salvage-receipt test: FAIL"; fi
exit "$fail"
