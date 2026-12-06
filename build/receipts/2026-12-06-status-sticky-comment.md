# Receipt: status-sticky-comment

- Date: 2026-12-06 06:05 PST
- Woken by: build-ci pass on 1132e4e (label-to-backlog lint fix), run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47658549103

## What was built
- `scripts/status-comment.sh` reads `data/github-status.json` (jq) and comments the indicator, description, fetch time and run link on the open "Daily summary" issue, creating that issue if it is missing. Prints the issue number and comment URL.
- `.github/workflows/github-status.yml`: after the snapshot is committed, one step runs the script and writes its output to the job summary.
- Cleanup: earlier overlapping runs had left three copies of the comment step, a triple `issues: write` key (duplicate YAML key) and a second script (`scripts/status-sticky-comment.sh`, never committed but referenced by the workflow). Collapsed to one step, one permission line, one script.

## Run
Local:
```
bash scripts/status-comment.sh
issue: #67
comment: https://github.com/HeadHonchoXL/grok-research-program/issues/67#issuecomment-7458676378
```
Actions:
```
gh workflow run github-status.yml --ref main
```
Run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47658619476 — conclusion **success**. Log:
```
issue: #67
comment: https://github.com/HeadHonchoXL/grok-research-program/issues/67#issuecomment-7458680562
```
From now on, every hourly github-status snapshot (and every build-chain fan-out that calls it) posts a status comment on issue #67.
