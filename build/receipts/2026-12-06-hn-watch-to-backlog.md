# Receipt: hn-watch-to-backlog

Date: 2026-12-06 (Pacific)
Builder: HH builder, from a fresh clone at /workspace/hh-builds/hn-watch-to-backlog (the shared checkout had someone else's unresolved merge conflict in tests/cycle-005/results.tsv, left untouched)

## What it does
`scripts/hn-watch-notify.sh` (code landed in 2f1030c) now checks every new HN top-10 story. If the title contains "GitHub Actions", "webhook" or "agent" (or the `force_keyword` dispatch input is on), it opens an issue titled "Look at: <title>" with the `build` label, then dispatches `label-to-backlog.yml` for it (issues made with GITHUB_TOKEN don't fire `issues: labeled`). The HH webhook body now carries `look_at_issues`.

## Proof: a real, unforced keyword match
The scheduled hn-frontpage run found "The bitter lesson for agent memory" entering the top 10 ("agent" matched).

- hn-frontpage run: https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47659572501
  - `comment: https://github.com/HeadHonchoXL/grok-research-program/issues/70#issuecomment-7458814666`
  - `opened look-at issue: https://github.com/HeadHonchoXL/grok-research-program/issues/109`
  - `dispatched label-to-backlog for #109`
  - `webhook HTTP status: 200` (that POST is what woke this builder run, payload had `look_at_issues: [".../issues/109"]`)
- label-to-backlog run (workflow_dispatch, success): https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47659592228
- Commit 7001356 "backlog: label build on issue #109" added the line:
  `- [ ] **look-at-the-bitter-lesson** — Look at: The bitter lesson for agent memory. ... (from issue #109 ...)`
- Issue #109 is closed (label-to-backlog-ack).

Commands used to verify:
```
gh run view 47659572501 --log | grep -E "opened look-at|dispatched label|webhook HTTP"
gh run list --workflow label-to-backlog.yml -L 3
git show 7001356 --stat; grep -n "issues/109" build/BACKLOG.md
```

Result: HN story -> issue #109 -> backlog line -> builder webhook, end to end with no human step. Tested.
