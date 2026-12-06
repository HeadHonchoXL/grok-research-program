# C-006-24 (#128) agent test — run wh112, 2026-12-06 06:25 PST

Plan: Ken saves a cursor.com/grok.com password login in Settings → Vault; a routine run (not a chat turn) on Head Honcho opens grok.com/dashboard/integrations in the box browser and reports the signed-in page.
What this run has: no browser, no Vault access, and it is not a routine run on Head Honcho with a saved login. Docs side: C-006-20 PASS (1.7.0 changelog: a routine on your own unshared Bot can fill saved logins) — tests/cycle-006/receipts/t2-run-112/C-006-20.log.
Result: BLOCKED — needs Ken to save the login in Vault (Ken step) and a routine run with the box browser; this run has neither.
