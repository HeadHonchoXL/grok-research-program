#!/usr/bin/env bash
# model-inventory-test: scripts/model-inventory.py writes a first snapshot, then reports added/removed/changed (swap signal).
set -uo pipefail
cd "$(dirname "$0")/.."
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
cat > "$tmp/v1.json" <<'EOF'
{"data":[{"id":"a/one","name":"One","created":1,"context_length":1000,"pricing":{"prompt":"0.1","completion":"0.2"}},
{"id":"b/two","name":"Two","created":2,"context_length":2000,"pricing":{"prompt":"0.3","completion":"0.4"}},
{"id":"c/three","name":"Three","created":3,"context_length":3000,"pricing":{"prompt":"0","completion":"0"}}]}
EOF
cat > "$tmp/v2.json" <<'EOF'
{"data":[{"id":"a/one","name":"One","created":1,"context_length":1000,"pricing":{"prompt":"0.1","completion":"0.2"}},
{"id":"b/two","name":"Two","created":2,"context_length":8000,"pricing":{"prompt":"0.05","completion":"0.4"}},
{"id":"d/four","name":"Four","created":4,"context_length":4000,"pricing":{"prompt":"1","completion":"2"}}]}
EOF
fail=0
o1="$(python3 scripts/model-inventory.py --source "$tmp/v1.json" --out "$tmp/inv.json" --md "$tmp/inv.md" --changes "$tmp/c1.json")"
printf '%s\n' "$o1"
o2="$(python3 scripts/model-inventory.py --source "$tmp/v2.json" --out "$tmp/inv.json" --md "$tmp/inv.md" --changes "$tmp/c2.json")"
printf '%s\n' "$o2"
check() { if printf '%s\n' "$1" | grep -qxF "$2"; then echo "ok: $2"; else echo "FAIL: missing line: $2"; fail=1; fi; }
check "$o1" "model-inventory: 3 models, +0 -0 ~0 (first snapshot)"
check "$o2" "ADDED d/four ctx=4000 prompt=1 completion=2"
check "$o2" "REMOVED c/three"
check "$o2" "CHANGED b/two context_length:2000->8000 prompt:0.3->0.05"
check "$o2" "model-inventory: 3 models, +1 -1 ~1"
if [ "$(jq -c '[.added,.removed,(.changed|map(.id))]' "$tmp/c2.json")" = '[["d/four"],["c/three"],["b/two"]]' ]; then echo "ok: changes json"; else echo "FAIL: changes json $(cat "$tmp/c2.json")"; fail=1; fi
if grep -q -- '- b/two: context_length 2000 -> 8000, prompt 0.3 -> 0.05' "$tmp/inv.md"; then echo "ok: md swap row"; else echo "FAIL: md swap row"; fail=1; fi
[ "$fail" = 0 ] && echo "model-inventory-test: PASS"
exit "$fail"
