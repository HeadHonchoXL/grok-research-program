#!/usr/bin/env bash
# workflow-dup-key-lint: run scripts/workflow-dup-keys.py on the real tree (must pass) and on a temp copy with
# a planted duplicate input key (must fail and name file, line and key). Picked up by tests/run-all.sh.
set -uo pipefail
cd "$(dirname "$0")/.."
ok=1
echo "== real tree =="
python3 scripts/workflow-dup-keys.py . ; real=$?
if [ "$real" = 0 ]; then echo "real tree: clean (exit 0)"; else echo "FAIL: real tree has duplicate keys (exit $real)"; ok=0; fi

echo "== planted duplicate =="
tmp=$(mktemp -d)
mkdir -p "$tmp/.github/workflows"
cp .github/workflows/*.yml "$tmp/.github/workflows/"
cat > "$tmp/.github/workflows/zz-planted-dup.yml" <<'YAML'
name: planted-dup
on:
  workflow_dispatch:
    inputs:
      force_unbuilt:
        type: boolean
      force_unbuilt:
        type: string
jobs:
  x:
    runs-on: ubuntu-latest
    steps:
      - run: echo hi
YAML
out=$(GITHUB_STEP_SUMMARY=/dev/null python3 scripts/workflow-dup-keys.py "$tmp" 2>&1); planted=$?
echo "$out"
if [ "$planted" != 0 ] && echo "$out" | grep -q 'zz-planted-dup.yml' && echo "$out" | grep -q 'force_unbuilt' && echo "$out" | grep -qE 'zz-planted-dup.yml:7'; then
  echo "planted duplicate: caught (exit $planted, file:line and key named)"
else
  echo "FAIL: planted duplicate not reported as zz-planted-dup.yml:7 force_unbuilt (exit $planted)"; ok=0
fi
rm -rf "$tmp"
[ "$ok" = 1 ] && echo "workflow-dup-keys-test: PASS" || { echo "workflow-dup-keys-test: FAIL"; exit 1; }
