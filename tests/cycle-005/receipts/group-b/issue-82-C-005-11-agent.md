# issue #82 C-005-11 agent test, 2026-12-06 06:10 PST
- `npx --no-install agent-sdk --version` on the box: "npm error could not determine executable to run" (Agent SDK CLI not installed on the box).
- `gh api repos/HeadHonchoXL/grok-research-program/installation`: HTTP 401 "A JSON web token could not be decoded" (needs an App JWT; a user login can't prove the Cursor GitHub App is installed).
- Precondition in the claim ("once the Cursor GitHub App is installed on HeadHonchoXL/grok-research-program") is still not shown met by any receipt (same gap as C-004-17 / C-004-21).

Verdict HOLD: needs the app installed (Ken, github.com/apps/cursor) and agent-sdk serve run against the repo.
