# Cycle 001 — R4 synthesis

Date: 2026-12-04

## Headline findings
1. **Grok Bot can run this whole loop with routines, but its GitHub trigger doesn't see issue labels.** Routines wake on PRs, reviews, comments, issue assignment, CI (narrowed to one PR or branch), email, schedules and webhooks (https://docs.grok.com/grok-bot/routine-triggers). So `needs-test` is handled by GitHub Actions, and Actions wakes Grok Bot through a routine webhook.
2. **Grok Build Automations are the GitHub-native option**: they fire cloud agents on "Issue label changed", CI completed and more (https://docs.grok.com/build/agents-window/cloud-agent/automations). An upgrade path for Group B (C-001-17), and `@cursor` → `@build` on GitHub from Dec 7.
3. **GitHub's rule shapes the wiring**: events made with a workflow's own GITHUB_TOKEN don't start other workflows; `workflow_dispatch` always does (GitHub docs). Labels must come from a real login (the bot's or Ken's `gh`).
4. **Community-proven pattern = few one-job agents, the repo as the board.** Google's Stitch pod of role-scoped daily Jules agents; the official "multiple teams" guide (channel + roster + board + Blocked); community fleets that hand off through GitHub issues and keep skills as files on GitHub. "More bots is not better. Better roles are better."
5. **Event triggers beat timers** for watchers (Grok Bot 1.4.0, per an X post; the 285→12 figure is untested, C-001-16).

## Proven (tested-pass)
- C-001-01 to C-001-15 (15 pass). C-001-14 is proven live: label `needs-test` → test-dispatch → `tested-pass` on https://github.com/HeadHonchoXL/grok-research-program/issues/15 (run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47632232940). Receipts: tests/cycle-001/github-live.md. Doc claims are doc-proven; the live halves wait for GitHub.

## Broken (tested-fail)
- None now. C-001-11 failed until `gh` was signed in as HeadHonchoXL (2026-12-06), then passed.

## Still a claim (untested)
- C-001-16 (event vs. timer run counts), C-001-17 (Grok Build as Group B runner).

## Changes made to the program this cycle
- Added the webhook step to all 3 workflows and the "schedule + webhook" triggers to both group routines (from C-001-01/02).
- `open-claim-issues.sh` adds the label in a second step with a real login so the `labeled` event fires (from C-001-03).
- `validate.sh` downloads actionlint when missing so C-001-04 passes on a GitHub runner.
- Cycle 002 scaffolded with these questions plus T4's.

## Next cycle
See `next-questions.md`.

Status: complete
