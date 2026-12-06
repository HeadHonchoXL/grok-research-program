# wake-research-cycle — receipt (2026-12-06)

**What shipped:** `.github/workflows/wake-research-cycle.yml` + `scripts/wake-research-cycle.sh`. On every push to main that touches `findings/**` (and on `workflow_dispatch`), it runs `gh workflow run research-cycle.yml`, polls `gh run list` until the dispatched run shows up, appends a row (Pacific time, trigger sha, findings files changed, dispatched run URL, kicker run URL) to `data/research-cycle-kick.md`, and commits it with `[skip ci]`. Needs `actions: write` + `contents: write`.

## Runs

1. Local: `bash scripts/wake-research-cycle.sh` → dispatched https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47657617718
2. Actions: `gh workflow run wake-research-cycle.yml --ref main` → kicker run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47657656833 (**success**), which dispatched research-cycle run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47657667133 (**success**) and committed `5e60dd0 data: research-cycle kick [skip ci]`.

## Resulting data/research-cycle-kick.md rows

| Pacific time | Trigger sha | Findings changed | Dispatched run | Kicker run |
|---|---|---|---|---|
| 2026-12-06 05:53:47 PST | d7e4399 | (none) | https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47657617718 | local |
| 2026-12-06 05:54:18 PST | 2158407 | (none) | https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47657667133 | https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47657656833 |

## Notes

- Pushes made by research-cycle itself use GITHUB_TOKEN, so they don't re-trigger this workflow (no loop). Pushes from Grok Bot (gh as HeadHonchoXL) do trigger it, so every Group A findings push now kicks a research-cycle check.
- Woken by build-ci fail on `d0a21ed build: heartbeat` (run 47657537398): the fail came from pre-existing research claim tests C-001-04, C-001-11, C-002-06 (pass=22 fail=3), not from the build workflows.
