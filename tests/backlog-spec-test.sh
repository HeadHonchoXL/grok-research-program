#!/usr/bin/env bash
# backlog-spec-test: scripts/backlog-spec-check.py flags items with no proof step or no repo file, and lists look-at issues.
set -uo pipefail
cd "$(dirname "$0")/.."
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
cat > "$tmp/b.md" <<'EOF'
# Build backlog
- [x] **done-one** — Already shipped. No proof here and that is fine.
- [ ] **good-one** — Add scripts/foo.sh. Prove it with one run log.
- [ ] **no-proof** — Change .github/workflows/bar.yml so it does more.
- [ ] **look-at-thing** — Look at: Thing. https://example.com/scripts/x.sh (from issue #42: https://github.com/o/r/issues/42, label build)
EOF
out="$(python3 scripts/backlog-spec-check.py "$tmp/b.md" --md "$tmp/r.md" --issues "$tmp/i.txt")"
printf '%s\n' "$out"
fail=0
check() { if printf '%s\n' "$out" | grep -qxF "$1"; then echo "ok: $1"; else echo "FAIL: missing line: $1"; fail=1; fi; }
check "SPEC good-one"
check "BLANK no-proof missing=proof"
check "BLANK look-at-thing missing=proof,files issue=#42"
check "backlog-spec: 3 unchecked, 1 spelled out, 2 with blanks"
if printf '%s\n' "$out" | grep -q done-one; then echo "FAIL: checked item reported"; fail=1; fi
if [ "$(cat "$tmp/i.txt")" = "42" ]; then echo "ok: issues file = 42"; else echo "FAIL: issues file: $(cat "$tmp/i.txt")"; fail=1; fi
if grep -q '| look-at-thing | proof, files | #42 |' "$tmp/r.md"; then echo "ok: md row"; else echo "FAIL: md row missing"; fail=1; fi
[ "$fail" = 0 ] && echo "backlog-spec-test: PASS"
exit "$fail"
