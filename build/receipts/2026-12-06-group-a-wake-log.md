# Receipt: group-a-wake-log

- Date: 2026-12-06 (Pacific)
- Item: group-a-wake-log
- Workflow commit: df2795c "receipts-wake-group-a: log each wake to data/group-a-wakes.log [skip ci]"
- File: `.github/workflows/receipts-wake-group-a.yml`

## What changed

- `permissions: contents: write`.
- The webhook step no longer exits early; it saves the HTTP code as a step output and in the job summary.
- New step "Log wake to data/group-a-wakes.log" (`if: always()`) appends one line per wake and commits it with `[skip ci]`:
  `<Pacific time> | sha=<short> | files=<receipt files> | http=<status> | <run URL>`
- Final step fails the job if the wake was not HTTP 200 (same pass/fail meaning as before).

## Commands

```
git push   # df2795c, then a receipt push from issue-ops-ack triggered it on its own
gh workflow run receipts-wake-group-a.yml
gh run view <id> --log | grep -E 'http=|HTTP status'
git show origin/main:data/group-a-wakes.log
```

## Runs

| Run | Trigger | Webhook | Log line written | Pushed to main |
|---|---|---|---|---|
| https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47659127768 | push 1058c60 (issue-ops-ack receipt) | 200 | `2026-12-06 06:09:18 PST \| sha=1058c60 \| files=build/receipts/2026-12-06-issue-ops-ack.md \| http=200 \| …/47659127768` | no: push lost a race (`cannot lock ref 'refs/heads/main'`) |
| https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47659235791 | workflow_dispatch | 200 | `2026-12-06 06:10:25 PST \| sha=c9bf16b \| files=build/receipts/2026-12-06-issue-ops-ack.md \| http=200 \| …/47659235791` | **yes**, now on main |
| https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47659257323 | push a8a7dc2 | 200 | `2026-12-06 06:10:38 PST \| sha=a8a7dc2 \| … \| http=200 \| …/47659257323` | no: same ref race |
| https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47659332876 | push 2a69cd0 (workflow-dup-key-check receipt) | 200 | `2026-12-06 06:11:19 PST \| sha=2a69cd0 \| files=build/receipts/2026-12-06-workflow-dup-key-check.md \| http=200 \| …/47659332876` | **yes**, commit bd26598 |

## What happened

Every run woke Group A (HTTP 200) and wrote its line. Two lines from two real runs are durable on main (`data/group-a-wakes.log`, commits for runs 47659235791 and 47659332876); two other runs lost the push because other workflows and bots push to main in the same second. Those runs show red even though the wake itself succeeded. Follow-up backlog item `logs-on-data-branch` moves these append-only logs to their own branch so they stop competing with main.
