# C-008-73 (#174) agent test — Group B run 2026-12-06 11:00 PST

Claim: terraform apply with a personal grok_ key (scope "user") and provider v0.9.1+ creates the 'Issue label changed (needs-test)' Automation, and labeling a test issue starts a cloud agent.

What was done:
- Looked for a personal grok_ / Cursor API key in this run's environment: `env | grep -iE 'grok_|CURSOR_API' | cut -d= -f1` → only `GROK_BOT_CLAIM_PRINCIPAL` (value starts "box", not a key).
- No key file on the box from earlier runs either (C-007-43 receipt, tests/cycle-007/receipts/wh-build-ci-47687301848/agent-C-007-43-issue-159.md, same result).
- C-008-63 (#164) receipt in this run: Terraform Registry latest cursor/cursor = 0.8.0, below the v0.9.1 that added grok_ key exchange, so the provider would need a GitHub-release install, not the registry.

Result: NOT RUN. terraform apply was never attempted because there is no key.
Verdict: HOLD (BLOCKED) — needs Ken to create a personal API key (scope "user") on his grok.com / Grok Build dashboard and put it where the box can read it.
