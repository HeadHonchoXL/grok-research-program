# Agent test: C-008-73 (#174), 2026-12-06 11:05 PST, host grok-bot-vm-562412892

Claim: a personal grok_ key (scope "user") + provider v0.9.1+ lets `terraform apply` create the 'Issue label changed (needs-test)' Automation with no browser.

What I did on the box:
- `which terraform` → no output (terraform not installed).
- Looked for a personal grok_ API key saved for the box: none present (only GROK_BOT_CLAIM_PRINCIPAL in env, which is not an API key).
- Registry check from #164 this run: Terraform Registry latest cursor/cursor = 0.8.0, below v0.9.1 (receipt tests/cycle-008/receipts/wh-test-dispatch-47688693566/issue-164.log), so a registry install would also need a pin to the GitHub release build.

Result: NOT RUN. Blocked on a person's step: Ken creates a personal API key at grok.com/dashboard and saves it for the box. Same blocker as C-007-43 (#159), already reported to Ken on 2026-12-06 10:52 PST.
