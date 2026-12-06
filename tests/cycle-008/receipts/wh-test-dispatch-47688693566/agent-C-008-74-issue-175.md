# Agent test: C-008-74 (#175), 2026-12-06 11:05 PST, host grok-bot-vm-562412892

Claim: after Dec 7, an '@build' comment on an issue starts a Grok Build cloud agent with no reinstall, if the Cursor GitHub App is installed.

What I did on the box:
- `gh api /user/installations` → HTTP 403 "You must authenticate with an access token authorized to a GitHub App in order to list installations". The App install can't be seen from the HeadHonchoXL gh login.
- Today is 2026-12-06 (PST); the claim is about behavior after Dec 7, so an @build comment now would not test the claim.

Result: NOT RUN. Needs (1) Dec 7 or later, and (2) Ken to confirm at github.com/settings/installations that the Cursor GitHub App is installed on grok-research-program (already asked of Ken 2026-12-06 05:55 PST). Re-run then: open a throwaway issue, comment '@build say hi', look for an agent run.
