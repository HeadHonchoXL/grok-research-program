#!/usr/bin/env bash
# One-shot: create the repo on the signed-in GitHub account, push, make labels, open cycle-1 claim issues,
# and start the first workflow runs. Run after:  gh auth login -h github.com -p https -s workflow -w
# Options (env): REPO_NAME (default grok-research-program), VISIBILITY (public|private, default public),
#                GROKBOT_WEBHOOK_URL / GROKBOT_WEBHOOK_KEY (Grok Bot routine webhook, optional), DRY_RUN=1
set -euo pipefail
cd "$(dirname "$0")/.."
REPO_NAME="${REPO_NAME:-grok-research-program}"
VISIBILITY="${VISIBILITY:-public}"
run() { echo "+ $*"; if [ "${DRY_RUN:-0}" != 1 ]; then "$@"; fi; }

if [ "${DRY_RUN:-0}" = 1 ]; then
  OWNER="${OWNER:-<new-github-login>}"
else
  gh auth status >/dev/null 2>&1 || { echo "Not signed in. Run: gh auth login -h github.com -p https -s workflow -w"; exit 1; }
  OWNER="$(gh api user --jq .login)"
fi
REPO="$OWNER/$REPO_NAME"
echo "== Bootstrapping $REPO ($VISIBILITY)"

run gh auth setup-git
run gh repo create "$REPO" "--$VISIBILITY" --source . --remote origin --push \
  --description "Grok Bot recursive research program: Group A researches, Group B tests"

echo "== Labels"
bash scripts/create-labels.sh "$REPO"

if [ -n "${GROKBOT_WEBHOOK_URL:-}" ]; then
  echo "== Grok Bot webhook secrets"
  run gh secret set GROKBOT_WEBHOOK_URL --repo "$REPO" --body "$GROKBOT_WEBHOOK_URL"
  run gh secret set GROKBOT_WEBHOOK_KEY --repo "$REPO" --body "${GROKBOT_WEBHOOK_KEY:-}"
fi

LATEST="$(printf '%s\n' findings/cycle-* | sed 's/.*cycle-//' | sort -n | tail -1)"
echo "== Tracking issue for the open cycle ($LATEST)"
run gh issue create --repo "$REPO" --title "Research cycle $LATEST" --label cycle --label needs-research \
  --body-file "findings/cycle-$LATEST/README.md"

echo "== Cycle 1 claim issues (labels fire test-dispatch.yml)"
bash scripts/open-claim-issues.sh "$REPO" findings/cycle-001/claims

echo "== First workflow runs"
run gh workflow run daily-summary.yml --repo "$REPO"
run gh workflow run research-cycle.yml --repo "$REPO"

echo "== Done. Watch runs with: gh run list --repo $REPO"
if [ "${DRY_RUN:-0}" != 1 ]; then sleep 15; gh run list --repo "$REPO" --limit 20; fi
