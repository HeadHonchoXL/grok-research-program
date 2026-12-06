#!/usr/bin/env bash
# dead-keyword-swap-test: temp repo with one keyword added 30 days ago and one added today, both reported dead.
# Expect the old one commented out, the new one kept, the first new suggestion appended, and one "data: swap dead keywords" commit.
set -uo pipefail
here="$(cd "$(dirname "$0")/.." && pwd)"
t="$(mktemp -d)"; cd "$t" || exit 1
git init -q . && git config user.name t && git config user.email t@t
mkdir data
printf '# kw\noldkw\n' > data/hn-keywords.txt
printf 'time_pt\tkeyword\thn_id\ttitle\trun_url\n' > data/hn-keyword-hits.tsv
old="$(date -d '30 days ago' --iso-8601=seconds)"
git add . && GIT_COMMITTER_DATE="$old" GIT_AUTHOR_DATE="$old" git commit -q -m init
printf 'newkw\n\\bmath\\b\n' >> data/hn-keywords.txt && git commit -qam add
cat > wake.json <<'EOF'
{"event":"dead-keywords","keywords":["oldkw","newkw","gone"],"suggestions":["math","tencent","models"],"comment_url":"test"}
EOF
out="$(bash "$here/scripts/dead-keyword-swap.sh" wake.json 2>&1)"; echo "$out"
fail=0
chk() { if eval "$2"; then echo "ok: $1"; else echo "FAIL: $1"; fail=1; fi; }
chk "oldkw retired" "grep -qE '^# dead since [0-9-]+: oldkw$' data/hn-keywords.txt"
chk "newkw kept" "grep -qx newkw data/hn-keywords.txt"
chk "math not re-added" "[ \"\$(grep -c 'math' data/hn-keywords.txt)\" = 1 ]"
chk "tencent added" "grep -qxF '\\btencent\\b' data/hn-keywords.txt"
chk "models not added" "! grep -q models data/hn-keywords.txt"
chk "commit made" "[ \"\$(git log -1 --format=%s)\" = 'data: swap dead keywords' ]"
jq -n --arg b "$(cat wake.json)" '{body:$b}' > env.json; envout="$(DEAD_SWAP_NO_COMMIT=1 bash "$here/scripts/dead-keyword-swap.sh" env.json)"
chk "envelope body parsed" 'grep -q "dead-keyword-swap: 3 dead keywords" <<< "$envout"'
rm -rf "$t"
[ "$fail" = 0 ] && echo "dead-keyword-swap-test: PASS" || { echo "dead-keyword-swap-test: FAIL"; exit 1; }
