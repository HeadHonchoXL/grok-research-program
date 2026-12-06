#!/usr/bin/env bash
# dashboard-gh-403-tolerant: build-dashboard.sh must still write every section when gh fails (e.g. HTTP 403 rate limit).
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp/bin" "$tmp/repo"
cat > "$tmp/bin/gh" <<'EOF'
#!/usr/bin/env bash
echo "HTTP 403: API rate limit exceeded for user ID 1 (stub)" >&2
exit 1
EOF
chmod +x "$tmp/bin/gh"
# copy the repo files the dashboard reads into a scratch tree so the real build/DASHBOARD.md is untouched
cp -r "$root/scripts" "$root/build" "$root/data" "$tmp/repo/"
PATH="$tmp/bin:$PATH" bash "$tmp/repo/scripts/build-dashboard.sh" >"$tmp/out.log" 2>&1 || { echo "FAIL: build-dashboard.sh exited non-zero with failing gh"; cat "$tmp/out.log"; exit 1; }
dash="$tmp/repo/build/DASHBOARD.md"
fail=0
for want in "- gh run list failed: HTTP 403: API rate limit exceeded" "## GitHub status" "## Pulse" "## Last worktree sweep"; do
  if grep -qF -- "$want" "$dash"; then echo "ok: $want"; else echo "FAIL: missing '$want'"; fail=1; fi
done
[ "$fail" = 0 ] && echo "PASS dashboard-gh-fail-test ($(wc -l < "$dash") lines)" || exit 1
