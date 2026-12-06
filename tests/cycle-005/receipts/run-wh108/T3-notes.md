# T3 notes, run wh108 (2026-12-06 06:16 PST)
Extra checks T3 ran because the test block did not cover the whole claim:
- #108: test only greps the sentence; claim says "1.7.0's changelog". issue-108-T3-section-check.log shows it sits between "Dec 3 Grok Bot 1.7.0" and "Dec 1 Grok Bot 1.6.0".
- #102: test prints "installation token only: yes" without failing if missing. issue-102-T3-token-check.log shows the full line lists only "GitHub App installation access tokens".
- #106: claim says "two to six Bots"; test checks only the answer-in-group sentence. issue-106-T3-count-check.log shows "add two to six Bots".
