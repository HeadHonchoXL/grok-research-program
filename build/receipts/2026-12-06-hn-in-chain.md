# Receipt: hn-in-chain

- Date: 2026-12-06 06:15 PST
- Item: hn-frontpage.yml as a child of build-chain.yml next to github-status

## Command
```
gh workflow run build-chain.yml
gh run watch 47659557966 --exit-status
```

## Actions run
- Parent: https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47659557966 (conclusion: success)
- Jobs: `chain` success, `dashboard / dashboard` (workflow_call to build-dashboard.yml, needs: chain) success
- Children dispatched by the chain job:
  - github-status.yml — https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47659569398 — success, 13s
  - hn-frontpage.yml — https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47659572501 — success, 16s
  - repo-pulse.yml — https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47659574985 — success, 12s
- HH webhook POST from the chain: `webhook HTTP status: 200`

## What happened
hn-frontpage.yml already sits in the chain's fan-out list (`scripts/build-chain.sh github-status.yml hn-frontpage.yml repo-pulse.yml`, from chain-fanout) and declares `workflow_call`. The chain dispatches children with `gh workflow run` and waits on them rather than `uses:`, because that is what records each child's own run URL and duration in `data/chain-last.md`. The previous chain run (47659036954) was red only because repo-pulse lost a push race to main (`! [rejected] main -> main (fetch first)`). The re-run above shows both snapshots (status + HN) refreshed in one chain run with every child green. `data/chain-last.md` on main shows `Overall: success`.
