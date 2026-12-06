# Receipt: chain-fanout

- Date: 2026-12-06 (Pacific)
- Woken by: build-ci webhook, sha 88aed7e (result fail: research claim tests C-001-04, C-001-11, C-002-06 red; already on the backlog as claim-tests-red-list), run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47657928435
- Status: **tested**

## What changed
- `scripts/build-chain.sh` now takes any number of child workflows (default: `github-status.yml hn-frontpage.yml repo-pulse.yml`), dispatches them all at once, finds each child run, waits for every child, and writes `data/chain-last.md` with one row per child: workflow, run URL, status, conclusion, duration. Exits non-zero if any child is not `success`.
- `.github/workflows/build-chain.yml` now calls the script with all three children.

## Local run
Command: `bash scripts/build-chain.sh github-status.yml hn-frontpage.yml repo-pulse.yml`

| Workflow | Run | Conclusion | Duration |
|---|---|---|---|
| github-status.yml | https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47658145190 | success | 10s |
| hn-frontpage.yml | https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47658148171 | success | 10s |
| repo-pulse.yml | https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47658150813 | success | 13s |

## Actions run
Command: `gh workflow run build-chain.yml --ref main`
Parent run: https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47658284644 (conclusion: success)

| Workflow | Child run | Conclusion | Duration |
|---|---|---|---|
| github-status.yml | https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47658297601 | success | 9s |
| hn-frontpage.yml | https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47658300640 | success | 11s |
| repo-pulse.yml | https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47658303517 | success | 15s |

One dispatch fanned out to three children, all finished green, and the parent committed `data/chain-last.md`.
