# C-006-10 (#121) agent test — run wh112, 2026-12-06 06:25 PST

Plan: create a Grok Build Automation at cursor.com/automations with the GitHub "Issue label changed" trigger (label needs-test) on this repo, add needs-test to a throwaway issue, see a run within 5 min.
What this run has: shell, curl, gh (HeadHonchoXL), web fetch. No browser, no cursor.com session, and no Grok Build Automations API/tool among this run's tools (searched the tool catalog for "automation": no match).
Earlier evidence in repo: tests/cycle-006/receipts/C-006-10-agent.md (06:24 PST, sibling run): cursor.com/automations redirects to the Cursor sign-in page.
Docs side (box, same run): C-006-01 and C-006-02 PASS — the trigger exists and needs a cloud-agent plan (receipts tests/cycle-006/receipts/t2-run-112/C-006-01.log, C-006-02.log).
Result: BLOCKED — needs a signed-in cursor.com session on Ken's Premium account (browser) to create the automation. Nothing was created.
