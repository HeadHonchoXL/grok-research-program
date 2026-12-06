#!/usr/bin/env bash
# hn-snapshot-commit-conflict: commit data/hn-frontpage.json and push to main. When a concurrent snapshot
# already pushed (rebase conflict in the data file), abort the rebase, take the freshly fetched main,
# re-run the snapshot write on top of it, and commit again, so the job never goes red over the data file.
# HN_FORCE_CONFLICT=true first pushes a decoy edit of the data file to main to prove the conflict path.
set -uo pipefail
cd "$(dirname "$0")/.." || exit 1
f=data/hn-frontpage.json
if [ "${HN_FORCE_CONFLICT:-false}" = "true" ]; then
  base="$(git rev-parse HEAD)"
  cp "$f" /tmp/hn-real.json
  jq '.fetched_at = "forced-conflict decoy"' /tmp/hn-real.json > "$f"
  git add "$f" && git commit -q -m "data: hn frontpage snapshot (forced-conflict decoy) [skip ci]"
  git pull -q --rebase origin main && git push -q origin HEAD:main && echo "hn snapshot: pushed forced-conflict decoy $(git rev-parse --short HEAD)"
  git reset -q --hard "$base"
  cp /tmp/hn-real.json "$f"
fi
git add "$f"
git commit -q -m "data: hn frontpage snapshot" || { echo "hn snapshot: nothing new to commit"; exit 0; }
for attempt in 1 2 3 4 5; do
  if git pull -q --rebase origin main; then
    if git push -q origin HEAD:main; then echo "hn snapshot: pushed $(git rev-parse --short HEAD) (attempt $attempt)"; exit 0; fi
    echo "hn snapshot: push rejected (attempt $attempt), pulling again"
    continue
  fi
  echo "hn snapshot: rebase conflict in $f (attempt $attempt), taking fetched copy and re-running snapshot on top"
  git rebase --abort 2>/dev/null || true
  git fetch -q origin main
  git reset -q --hard origin/main
  bash scripts/hn-frontpage-snapshot.sh >/dev/null
  git add "$f"
  git commit -q -m "data: hn frontpage snapshot" -m "re-written on top of $(git rev-parse --short origin/main) after rebase conflict" || { echo "hn snapshot: fetched copy already current"; exit 0; }
done
echo "hn snapshot: could not push after 5 attempts"
exit 1
