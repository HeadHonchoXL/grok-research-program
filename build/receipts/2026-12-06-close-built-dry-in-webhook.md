# Receipt: close-built-dry-in-webhook

Date: 2026-12-06 (Pacific)
Code commit: 9684192 `build: close-built-dry-in-webhook (code)`

## What was built
`.github/workflows/build-ci.yml` has a new step **Built-but-open Look at issues (dry close)** that runs
`CLOSE_DRY=1 bash scripts/close-built-look-at.sh` against live issues and the real backlog, collects every
`#N: dry run, would close` line into a JSON array and exposes it as `steps.dryclose.outputs.would_close`.
The HH builder webhook body now carries `would_close: [N..]`, and the step echoes
`webhook body would_close: ...` (field only, no secrets).

## Local run
```
CLOSE_DRY=1 bash scripts/close-built-look-at.sh            -> open Look at: issues: 110 / #110 leaving open / would_close: []
CLOSE_DRY=1 bash scripts/close-built-look-at.sh 109 110    -> #109: dry run, would close as completed / forced would_close: [109]
```
validate.sh: all OK; workflow-dup-keys: duplicates 0.

## Actions run
build-ci run on the code push: https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47687106472 (success, checks result: pass)
```
open Look at: issues: 110
#110: backlog line still unchecked, leaving open
would_close: []
webhook body would_close: []
webhook HTTP status: 200
```
Live result is `[]` because #109 (the only built Look at: issue) is already closed; the forced local run shows the [109] path.
