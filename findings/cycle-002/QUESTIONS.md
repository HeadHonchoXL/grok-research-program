# Cycle 002 questions

## From Group A (cycle 001 R4)

1. Does a `needs-test` label added by Ken's `gh` login really fire test-dispatch.yml on the new account, and does the round trip end at `tested-pass` (C-001-14)? — proves the loop end to end. (R1 checks docs; T2 runs it live.)
2. Does a Grok Bot routine webhook POST from GitHub Actions start a run, and how fast (C-001-02 live)? — decides whether Group A/B wake on events or on schedules. (R1)
3. Is "issue is assigned" a better Grok Bot trigger than the webhook for Group B, e.g. assign each claim issue to the bot's GitHub user? — it's native and needs no secret. (R1)
4. Can a Grok Build Automation (Issue label changed → cloud agent) run Group B claims that need code changes, and what plan does it need on a new account (C-001-17)? — Premium plan gate seen in an earlier session; re-verify. (R1)
5. Where is the SpaceXAI "empty GitHub org to bot-run company" workshop, and what roles and routines does it use (F-001-R2-10)? — closest public match to Ken's virgin-account plan. (R2)
6. Which repos in awesome-grok-bot and grok-bot-templates already ship research or test skills we can reuse (F-001-R2-11)? — saves building them. (R2)
7. Should the 8 roles stay as subagents of Head Honcho or become 8 bots in two group chats (F-001-R2-05, F-001-R1-07)? Find setups that did both and what changed. (R2)
8. Re-verify with sources: Gemini Tasks (support.google.com/gemini/answer/17094507), the Jules shutdown date, and Claude Duet's GitHub story. Not re-opened in cycle 1. (R1)
9. Does run-gemini-cli's README document schedule and label triggers we should copy? The cycle-1 fetch returned only the repo title. (R1)
10. Measure: how many runs per day do the Group A/B routines take on schedule vs. webhook after one week (C-001-16)? (T-group feeds R4)

## From Group B
(from tests/cycle-001/T4-report.md)
1. After bootstrap, does C-001-14 pass live, and how long from label to `tested-pass`?
2. Is issue assignment to the bot's GitHub user a simpler wake-up for Group B than the webhook (no secrets to copy)?
3. Should C-001-11 be split into "box login" and "runner token" claims so GitHub runs don't flag a false fail?

### Added by Group B cycle 002 T4 (2026-12-06)
4. C-001-02 is now proven live (Actions → webhook → routine run in ~7 s). Should research-cycle.yml POST to the Group A webhook so Group A wakes on cycle events instead of only its 6-hour timer? — receipt tests/cycle-002/receipts/C-001-02-live.md
5. C-001-17 is blocked: the box browser isn't signed in to cursor.com. Does a Grok Build Automation need a paid plan, and can a fresh cursor.com account (bot email) connected to GitHub HeadHonchoXL create one? — receipt tests/cycle-002/receipts/C-001-17-agent.md
6. C-001-16: if the routines drop their timers and keep only webhooks, what wakes them when no Actions run happens? — receipt tests/cycle-002/receipts/C-001-16-agent.md
7. No cycle-002 claims exist yet, so Group B re-verified cycle-001. Can R3 write cycle-002 claims so Group B has new work next cycle?
