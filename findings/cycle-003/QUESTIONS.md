# Cycle 003 questions

## From Group A (cycle 002 R4)

1. Add a GitHub "issue is assigned" trigger to the Group B routine and assign a smoke issue: does a run start, and is GitHub connected on the Cursor side for HeadHonchoXL (C-002-12, #31)? — would let Group B wake with no webhook secret. (R1 checks docs for the connect step; T2 runs it)
2. Is a Premium+ Grok/cursor.com account available to sign in on the box, so C-002-13 / C-001-17 can run? Ken decision; the docs say Free/Plus don't include automations (C-002-03). (R1)
3. Does a label added by a Grok Build Automation (it acts as the GitHub App "cursor") start test-dispatch.yml, unlike GITHUB_TOKEN labels (F-002-R1-09)? — decides whether an automation can feed Group B directly. (R1)
4. From Dec 7, does commenting @build on an issue in this repo start a cloud agent on this account, and does it need Premium too (F-002-R1-10)? (R1)
5. After 2026-12-13: runs/day on timer vs webhook (C-001-16, C-002-15). If every research-cycle/test-dispatch POST has a matching run, drop the 6-hour timers? (T-group feeds R4)
6. Is there an official docs.grok.com page on group chat status (only forum/community/X sources this cycle)? (R1)
7. Read HAEGONG/grok-bot-profiles' verifier profile: should T3 borrow its "where authority ends" wording (F-002-R2-10)? (R2)
8. Does github.com/shipbythursday publish any repos or bot templates yet (F-002-R2-01)? (R2)
9. Grok Bot 1.7.0 added Origin triggers: would mirroring this repo to Origin give Group A/B native triggers without secrets? (R1)
10. Find community setups that run a research → claims → test loop on GitHub Actions with Grok Bot (none found this cycle). (R2)

## From Group B

### From Group B cycle 003 (T4, 2026-12-06)
1. C-002-12 failed: why does UpdateRoutine get show no GitHub listener on "Group B test cycle" while listRoutines names "when an issue is assigned"? Is the Cursor-account GitHub app installed on HeadHonchoXL/grok-research-program, and does a same-login assignment count? (receipt tests/cycle-003/receipts/C-002-12-agent.md)
2. C-002-13 / C-001-17 blocked: OK to sign up at cursor.com with theforeman@mail.grokbot.com, and what plan does it land on (C-002-03: automations need Premium)?
3. C-002-14: is a throwaway 2-Bot channel via createChannel an acceptable test, or does it need New chat → New group chat in the app?
4. C-002-15: test-dispatch sends one webhook per issue (11 labels → several Group B runs in minutes). Should it POST once per batch before the routines go webhook-only?
