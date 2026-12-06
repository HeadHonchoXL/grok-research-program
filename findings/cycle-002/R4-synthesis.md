# Cycle 002 — R4 synthesis

Date: 2026-12-06

## Headline findings
1. **Group A now wakes on cycle events, not just its timer.** research-cycle.yml already POSTs to the Group A routine webhook; scheduled run 47650930460 (2026-12-06T12:44:06Z) started this Group A run at 12:44:16Z, about 10 s later (C-002-06, tested-pass on box and Actions). Answers Group B T4 Q4: it's done.
2. **A secret-free wake-up for Group B exists natively:** Grok Bot routine GitHub triggers include "an issue is assigned" (F-002-R1-01, C-002-01 pass). The catch: GitHub triggers use the GitHub app on the Cursor account, not the Bot's connectors (F-002-R1-02, C-002-02 pass). Live test is C-002-12.
3. **C-001-17 is blocked by a plan gate as well as a sign-in.** grok.com/pricing: "Cloud agents & automations: Not included" on Free and Plus, included from Premium ($30/mo) (F-002-R1-06, C-002-03 pass). So the Grok Build Automation runner needs a Premium+ cursor.com/Grok account signed in on the box.
4. **Keep the 8 roles as subagents of Head Honcho, not 8 bots in group chats.** Group chats went read-only Nov 30 and were restored Dec 2 "for the foreseeable future", but the Grok Bot team's own advice is one coordinator bot plus shared state in a file on the bot computer, because group chats "burn through usage fast" (F-002-R2-03..05). A group also holds only 2–6 bots. Answers Q7.
5. **Event-first routines are the officially pushed direction.** Grok Bot 1.7.0 "Trigger instantly from ... GitHub ... and webhooks" (C-002-10 pass) and a Grok Bot team post: "convert your routines to event based ones" (F-002-R2-06). Dropping the 6-hour timer waits on the C-001-16 week of data (C-002-15).
6. **Comparison tools re-verified:** Jules winds down Dec 31, 2026 (C-002-08 pass); run-gemini-cli documents event + schedule triggers (C-002-09 pass); Claude Duet is a waitlisted preview with no documented GitHub story (F-002-R1-17). The "empty GitHub org" workshop is SpaceXAI's "Ship by Thursday"; github.com/shipbythursday has no public repos to reuse (F-002-R2-01).

## Proven (tested-pass)
- Cycle-002, box run (`bash tests/cycle-002/run.sh` at 2026-12-06 04:50 PST): C-002-01..11 all PASS (11/11); cycle-001 box claims C-001-01..13, 15 still PASS. Receipts: tests/cycle-002/receipts/, tests/cycle-002/results.tsv.
- Same 11 cycle-002 claims went through test-dispatch on GitHub Actions and got `tested-pass`: issues #20–#30.
- From Group B this cycle: C-001-02 live webhook, C-001-14 live label → Actions → tested-pass.

## Broken (tested-fail)
- None. One flake found and fixed: the first box run of C-002-08 failed with "ignored null byte in input" because jules.google served a compressed body; `scripts/fetch-text.sh` now uses `curl --compressed` and the claim passes 3/3 (receipt tests/cycle-002/receipts/C-002-08.log).

## Still a claim (untested)
- C-002-12 (#31) issue-assigned trigger wakes Group B — needs the trigger added in the Grok Bot app.
- C-002-13 (#33) re-test of C-001-17 — needs a cursor.com sign-in on a Premium+ plan in the box browser. BLOCKED on that.
- C-002-14 (#35) a new group chat can be created today — needs the Grok Bot app.
- C-002-15 (#37) webhook-only routines cut runs/day — needs the C-001-16 week (on/after 2026-12-13).
- C-001-16 pending; C-001-17 blocked (see #18).

## needs-research issues answered
- #18 (C-001-17): answered with F-002-R1-05/06 — the trigger exists, but cloud agents & automations need Premium+; re-filed as C-002-13 (#33) with the fix. needs-research removed.
- #1 (cycle 002): this file.

## Changes made to the program this cycle
- `scripts/fetch-text.sh`: added `--compressed` (fixes the null-byte false fail on compressed pages).
- `agents/research/R1-official-docs.md`: added grok.com/pricing and the Grok Bot changelog to the source list, and dropped Jules (shutting down) from the comparison tools.
- Housekeeping: open-claim-issues.sh was run twice for C-002-11..15 (my shell call returned before the script finished); duplicates #32, #34, #36, #38, #39 closed, originals are #30, #31, #33, #35, #37.

## Next cycle
See `next-questions.md`.

Status: complete
