# Receipt: label-to-backlog

Date: 2026-12-06 (Pacific)
Item: label-to-backlog
Files: `.github/workflows/label-to-backlog.yml`, `scripts/label-to-backlog.sh`

## What it does
On `issues: labeled` with label `build` (or `workflow_dispatch` with an issue number), the workflow reads the issue, appends its title and body to `build/BACKLOG.md` as a new unchecked item, commits and pushes, then POSTs `{event:'label-to-backlog', issue, title, run_url}` to `BUILD_HH_WEBHOOK_URL` (bearer `BUILD_HH_WEBHOOK_KEY`).

## Runs (real, triggered by labeling issues `build`)
1. Issue #66 labeled `build` -> run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47657733099 (success). Backlog line added:
   `- [ ] **issue-ops-react** — label-to-backlog test. ... (from issue #66: https://github.com/HeadHonchoXL/grok-research-program/issues/66, label build)`
2. Issue #69 labeled `build` -> run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47658380589 (success, 9s).
   - Commit: https://github.com/HeadHonchoXL/grok-research-program/commit/a1fa38184e82f19e0eac1eec7f918c0e65be814e (`backlog: label build on issue #69`)
   - Backlog line added: `- [ ] **label-to-backlog-ack** — After label-to-backlog appends an issue, comment the new backlog line and commit link on that issue and close it as moved to the backlog. ... (from issue #69: ..., label build)`
   - Log: `webhook HTTP status: 200`

Check: `gh run view 47658380589 --log | grep -E 'webhook HTTP status|commit: '`

## Also checked this run
build-ci run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47658335617 (sha d97277e) reported result=fail: C-001-04 (actionlint warnings in heartbeat.yml / label-to-backlog.yml), C-001-11, C-002-06. The actionlint warnings were already fixed in 0c16976; `bash scripts/validate.sh` on HEAD now prints `actionlint: 0 problems` and exits 0. C-001-11 / C-002-06 are research-claim checks that the Cycle 005 recheck (tests/cycle-005) passes on the box; not builder workflows.

Result: tested, works.

## Follow-up fix

- actionlint flagged SC2155 (export with command substitution) in label-to-backlog.yml, which made scripts/validate.sh fail and build-ci red. Split into assign-then-export; scripts/validate.sh now exits 0 locally.
