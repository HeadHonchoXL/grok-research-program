# Receipt: chain-push-race-redispatch

Date: 2026-12-06 (PT)
Woken by: build-chain webhook for parent run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686716809 (conclusion `push-race`, hn-frontpage child 47686729300 lost a push).

## What was built
- `scripts/build-chain.sh`: new `find_run` helper; when a child row is `push-race` (real `[rejected]` in its log, or the `CHAIN_FORCE_REDISPATCH=<workflow.yml>` test switch), the chain dispatches that one child again, waits for it, and writes the second run URL and conclusion in a new **Redispatch** column of the same row in `data/chain-last.md`. A redispatch that does not succeed marks the chain `failure`.
- `.github/workflows/build-chain.yml`: `workflow_dispatch` input `force_redispatch` (passed as `CHAIN_FORCE_REDISPATCH`), and each `children[]` entry in the HH webhook body now carries `redispatch`.
- Code commit: e1ce938.

## Run 1: local, real push race
Command: `CHAIN_FIXTURE_DISPATCH=0 CHAIN_FORCE_REDISPATCH=repo-pulse.yml bash scripts/build-chain.sh repo-pulse.yml hn-frontpage.yml`

repo-pulse lost a real push (not the switch): `repo-pulse.yml run 47686950079: failure is a lost push ([rejected] in log) -> push-race`, then it was redispatched and passed.

| Workflow | Run | Status | Conclusion | Duration | Redispatch |
|---|---|---|---|---|---|
| `repo-pulse.yml` | https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686950079 | completed | push-race | 10s | https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47687000709 (success) |
| `hn-frontpage.yml` | https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686949278 | completed | success | 14s | - |

## Run 2: on Actions, forced
Command: `gh workflow run build-chain.yml --ref main -f force_redispatch=repo-pulse.yml`
Parent run: https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47687065388

- `repo-pulse.yml run 47687081917: CHAIN_FORCE_REDISPATCH set -> treating as push-race`
- `repo-pulse.yml redispatch run 47687120114: success` (https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47687120114)
- Overall: push-race; chain job: success
- Webhook body `children[]` showed `"redispatch": "https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47687120114 (success)"`; `webhook HTTP status: 200`

## What didn't go right
- The `dashboard` job in that same run failed with `CONFLICT (content): Merge conflict in build/DASHBOARD.md` on `git pull --rebase` (another dashboard commit landed first). Unrelated to this item, added as backlog item `dashboard-commit-conflict`.
