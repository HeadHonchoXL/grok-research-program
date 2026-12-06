# C-008-74 (#175) agent test — Group B run 2026-12-06 11:00 PST

Claim: after Dec 7, an '@build' comment on an issue in this repo starts a Grok Build cloud agent with no reinstall, if the Cursor GitHub App is installed.

What was done:
- Date check: box clock 2026-12-06 (PST). The claim is gated on Dec 7, so an @build comment today does not test it.
- App-install check: `gh api /user/installations` with the box's user login is refused (HTTP 403, documented in C-005-13 #95), so the box can't prove the App is installed.

Result: NOT RUN (time-gated).
Verdict: HOLD — first Group B run on or after 2026-12-07 should open a throwaway issue, comment '@build' with a one-line task, and record whether an agent run/reply appears within 15 minutes.
