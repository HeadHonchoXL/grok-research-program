#!/usr/bin/env bash
# close-built-look-at-test: dry-run scripts/close-built-look-at.sh against a temp fixture backlog and check
# both branches: a checked-off "(from issue #109" line -> "would close as completed", an unchecked
# "(from issue #110" line -> "leaving open", and an issue with no line (#999999) -> "no backlog line".
# Picked up by tests/run-all.sh. Nothing is commented or closed (CLOSE_DRY=1).
set -uo pipefail
cd "$(dirname "$0")/.."
tmp="$(mktemp)"
trap 'rm -f "$tmp"' EXIT
cat > "$tmp" <<'EOF'
# Build backlog (fixture)

- [x] **look-at-the-bitter-lesson** — Shipped in `build/receipts/2026-12-06-look-at-the-bitter-lesson.md`. (from issue #109: https://github.com/HeadHonchoXL/grok-research-program/issues/109, label build)

- [ ] **look-at-openssh-adds** — Look at: OpenSSH adds support for composite ML-DSA 87 / ECDSA p384 (from issue #110: https://github.com/HeadHonchoXL/grok-research-program/issues/110, label build)
EOF
out="$(CLOSE_DRY=1 BACKLOG="$tmp" bash scripts/close-built-look-at.sh 109 110 999999 2>&1)"
printf '%s\n' "$out"
fail=0
check() { if printf '%s\n' "$out" | grep -qE "$1"; then echo "ok: $2"; else echo "MISSING: $2"; fail=1; fi; }
check '^#109: .*would close as completed' '#109 would close as completed'
check '^#110: .*leaving open' '#110 leaving open'
check '^#999999: no backlog line, leaving open' '#999999 no backlog line'
if printf '%s\n' "$out" | grep -qE '^#(109|110|999999): (receipt comment posted|closed as completed)'; then echo "BAD: dry run acted"; fail=1; fi
check "^#109: backlog line 'look-at-the-bitter-lesson' is checked off" '#109 slug parsed'
check '^built-look-at-closes: closed 0$' 'closed count 0'
[ "$fail" = 0 ] && echo "close-built-look-at-test: PASS" || echo "close-built-look-at-test: FAIL"
exit "$fail"
