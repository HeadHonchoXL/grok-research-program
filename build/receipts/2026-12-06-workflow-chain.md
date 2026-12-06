# Receipt: workflow-chain

- Date: 2026-12-06 05:38 PST (America/Los_Angeles)
- Built by: HH builder routine, woken by build-ci pass on 58a39ac (https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47655731846)
- What shipped:
  - `scripts/build-chain.sh` — runs `gh workflow run github-status.yml`, finds the child run it created, waits with `gh run watch`, writes `data/chain-last.md` (parent run, child run URL, status, conclusion, head SHA), exits non-zero unless the child succeeded
  - `.github/workflows/build-chain.yml` — `workflow_dispatch` plus schedule `15 */3 * * *`, permissions `contents: write` + `actions: write`, runs the script with `GH_TOKEN: github.token`, commits `data/chain-last.md`

## Commands that ran

```
bash scripts/build-chain.sh github-status.yml          # local
gh workflow run build-chain.yml --ref main              # on Actions
gh run watch <id> --exit-status
```

## What happened

1. Local run: dispatched github-status, child run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47655797418 → success.
2. Actions run 1 https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47655855355 → chain worked (child 47655866629 success) but the commit step failed: `git pull --rebase` ran before `git commit` with the file unstaged, and the child had pushed in the meantime, so the push was rejected.
3. Fix: commit first, then `git pull --rebase origin main`, then push.
4. Actions run 2 https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47656025031 → **success**. Child run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47656034398 → success. Parent committed `data: build-chain result` and pushed (`c9443a4..b3ce909 main -> main`).

## data/chain-last.md as committed by the passing run

```
# Last workflow chain

- Finished: 2026-12-06 05:37:30 PST
- Parent run: https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47656025031
- Child workflow: `github-status.yml`
- Child run: https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47656034398
- Child status: completed
- Child conclusion: success
- Child head SHA: 1c4c2c1e37183bc6b3d8483191e909c9c2dc0509
```

Tested: local run and a full Actions parent→child chain. Untested: the 3-hourly schedule (fires on its own).

Learned: `GITHUB_TOKEN` with `actions: write` can dispatch other workflows, and any workflow that commits after another workflow commits must commit then rebase then push.
