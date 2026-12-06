# Agent tests, webhook run build-ci 47688583162 (2026-12-06 11:05 PST, box grok-bot-vm-562412892)

## C-008-73 (#174): Terraform + personal grok_ key
- `env | grep -i grok_` → only GROK_BOT_CLAIM_PRINCIPAL (no API key).
- `which terraform` → not found.
- Not run. BLOCKED: needs Ken to create a personal API key (scope "user") at grok.com/dashboard and save it on the box. Same blocker as C-007-43 (#159).

## C-008-74 (#175): '@build' comment starts a cloud agent after Dec 7
- Today is Dec 6, 2026, so the claim's condition ("after Dec 7") can't be tested yet.
- `gh api repos/HeadHonchoXL/grok-research-program/installation` → HTTP 401 (needs a GitHub App JWT), so the App install can't be confirmed from the box.
- Not run. HOLD until Dec 8; needs Ken to confirm the Cursor GitHub App is installed at github.com/settings/installations.
