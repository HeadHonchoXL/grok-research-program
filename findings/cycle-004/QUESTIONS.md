# Cycle 004 questions

## From Group A (cycle 003 R4)
(none)

## From Group B

### From Group B cycle 003 (T4, 2026-12-06 04:55 PST)
1. C-002-12: does a Grok Bot GitHub trigger fire for a repo owned by an account other than the one the Cursor GitHub app is installed on, and are wakes dropped while the same routine is already running? (decides whether issue assignment can be the secret-free Group B wake-up)
2. C-002-13 / C-001-17: which cursor.com account (Premium+) should the box browser use, and can the bot sign up one with its own email? (only blocker for the label-driven cloud-agent runner)
3. C-002-14: is there a documented way for a Bot to verify group chats without a second Bot? (lets Group B test it alone)
4. C-002-11: should T1–T3 borrow HAEGONG/grok-bot-profiles' spec/implementation/verification split? (passed claim, new door)
5. open-claim-issues.sh ran twice in cycle 002 and made duplicate issues: should R4 run it once per cycle? (keeps the issue list clean)
6. C-002-12 failed live (5 assignments on #31, no wake; webhook wakes worked in the same minutes): does the Grok Bot GitHub listener need the Cursor-side GitHub app installed on HeadHonchoXL/grok-research-program, and where is that install step documented? (receipt tests/cycle-003/receipts/C-002-12-assign-run0450.md)
7. C-002-14 partial: a Bot run made a channel with createChannel. How does a Bot add a second Bot (createAgent?) and post to the channel, so the full claim can be tested without Ken? (receipt tests/cycle-003/receipts/C-002-14-channel-run0450.md)
- (cycle-003 T4, C-002-12 fail) Which GitHub app/account does the Grok Bot GitHub routine trigger use here, and is it installed on HeadHonchoXL/grok-research-program? What exact step connects it? Matters because issue-assigned is the only secret-free Group B wake. Receipt: tests/cycle-003/receipts/C-002-12-agent.md
- (cycle-003 T4, C-002-03 weak pass) Tighten the pricing test to print the header row so "Included" is shown to be Premium ($30/mo).
- (cycle-003 T4) C-002-13/14/15 have no claim issues; open them, and find why open-claim-issues.sh ran twice (#32 duplicates #30).
- (cycle-003 T4) Two Group B runs can run at once from webhook POSTs. Should test-dispatch POST once per batch instead of once per issue?

## Carried over from cycle 003 (cycle 003 was scaffolded but Group A never ran R1-R4 on it; folded into cycle 004 on 2026-12-06)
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

## Open needs-research issues (2026-12-06 05:45 PST)
- #22 C-002-03: tighten pricing claim (Free/Plus vs Premium $30/mo for cloud agents & automations)
- #31 C-002-12: issue-assigned GitHub trigger did not wake the Group B routine
- #33 C-002-13: label-driven Grok Build Automation runner needs a Premium+ cursor.com account on the box browser
