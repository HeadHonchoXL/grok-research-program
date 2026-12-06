#!/usr/bin/env bash
# keyword-hit-stats: commit data/hn-keyword-hits.tsv (rows appended by hn-watch-notify.sh) and push to main.
# Runs after the notify step in hn-frontpage.yml. On a rebase conflict it keeps both sides' rows (union).
set -uo pipefail
cd "$(dirname "$0")/.." || exit 1
f=data/hn-keyword-hits.tsv
[ -f "$f" ] || { echo "keyword hits: no $f, nothing to commit"; exit 0; }
if git diff --quiet -- "$f" 2>/dev/null && git ls-files --error-unmatch "$f" >/dev/null 2>&1; then echo "keyword hits: no new rows"; exit 0; fi
cp "$f" /tmp/hn-keyword-hits.mine
git add "$f"
git commit -q -m "data: hn keyword hits [skip ci]" || { echo "keyword hits: nothing new to commit"; exit 0; }
for attempt in 1 2 3 4 5; do
  if git pull -q --rebase origin main; then
    if git push -q origin HEAD:main; then echo "keyword hits: pushed $(git rev-parse --short HEAD) ($(($(wc -l < "$f")-1)) rows, attempt $attempt)"; exit 0; fi
    continue
  fi
  echo "keyword hits: rebase conflict (attempt $attempt), merging rows"
  git rebase --abort 2>/dev/null || true
  git fetch -q origin main && git reset -q --hard origin/main
  { git show origin/main:"$f" 2>/dev/null; tail -n +2 /tmp/hn-keyword-hits.mine; } | awk '!seen[$0]++' > "$f"
  git add "$f"; git commit -q -m "data: hn keyword hits [skip ci]" || exit 0
done
echo "keyword hits: could not push after 5 attempts"; exit 1
