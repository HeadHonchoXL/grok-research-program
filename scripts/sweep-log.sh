#!/usr/bin/env bash
# sweep-log: run the unshipped-worktree sweep and record its result on github.com.
# Usage: scripts/sweep-log.sh [wake-event]     (e.g. heartbeat, build-ci; default "manual")
# Runs scripts/unshipped-builds.sh --drop-shipped (SWEEP_MODE=--ship for the old ship-only sweep) from the main checkout, then prepends a section to
# data/unshipped-builds.md (in the current checkout) with a Pacific timestamp, the wake event,
# the "unshipped: N of M" line and every "sweep:" line. Keeps the newest 48 sections (one day of heartbeats).
# SWEEP_PUSH=1 also commits the file as "data: unshipped sweep (<event>) [skip ci]" and pushes to main
# (pull --rebase first). Without it the file is left for the caller's own build commit.
# The builder runs this first on every heartbeat-woken run: bash scripts/sweep-log.sh heartbeat with SWEEP_PUSH=1.
set -uo pipefail
event="${1:-manual}"
here="$(pwd)"
main="${BUILDER_MAIN_CHECKOUT:-/workspace/grok-research-program}"
sweep_script="$here/scripts/unshipped-builds.sh"
[ -f "$sweep_script" ] || sweep_script="$main/scripts/unshipped-builds.sh"
mode="${SWEEP_MODE:---drop-shipped}"
out="$(bash "$sweep_script" "$mode" 2>&1)"
printf '%s\n' "$out"
ts="$(TZ=America/Los_Angeles date '+%Y-%m-%d %H:%M %Z')"
file="$here/data/unshipped-builds.md"
mkdir -p "$here/data"
new="$(mktemp)"
{
  echo "## $ts — wake: $event (mode $mode)"
  echo
  echo '```'
  printf '%s\n' "$out" | grep -E '^unshipped:|^sweep:'
  echo '```'
  echo
} > "$new"
old_sections="$(mktemp)"
if [ -f "$file" ]; then
  # drop the header, keep existing sections
  awk 'f||/^## /{f=1; print}' "$file" > "$old_sections"
fi
{
  echo "# Unshipped builder worktree sweeps"
  echo
  echo "Newest first. Written by \`scripts/sweep-log.sh\` (runs \`scripts/unshipped-builds.sh --drop-shipped\`) at the start of builder wakes."
  echo
  cat "$new"
  awk -v max=47 '/^## /{n++} n<=max' "$old_sections"
} > "$file"
rm -f "$new" "$old_sections"
echo "sweep-log: wrote $file ($(grep -c '^## ' "$file") sections)"
if [ "${SWEEP_PUSH:-}" = 1 ]; then
  git -C "$here" add data/unshipped-builds.md
  git -C "$here" commit -q -m "data: unshipped sweep ($event) [skip ci]" && \
  git -C "$here" pull -q --rebase origin main && git -C "$here" push -q origin HEAD:main && \
  echo "sweep-log: pushed $(git -C "$here" rev-parse --short HEAD)"
fi
exit 0
