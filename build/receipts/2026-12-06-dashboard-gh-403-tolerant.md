# Receipt: dashboard-gh-403-tolerant

- Date: 2026-12-06 (PT)
- Builder: HH builder routine, woken by build-ci webhook for 8c0d0ef (salvage-checkoff-proof, result pass)
- Worktree: /workspace/hh-builds/dashboard-gh-403-tolerant

## What changed

- `scripts/build-dashboard.sh`: the Last 10 Actions runs section now captures `gh run list` stderr; on failure it prints `- gh run list failed: <first line>` and carries on instead of letting `set -e` abort the whole dashboard.
- Found while testing: the Last worktree sweep section ran `grep -E '^sweep: (DROP-CANDIDATE|...)' | sed`, which exits 1 under `pipefail` whenever the newest sweep had no DROP/SHIPPED lines, so the dashboard also died there. Both greps now end in `|| true`.
- New `tests/dashboard-gh-fail-test.sh` (picked up by run-all.sh): copies scripts/, build/, data/ into a scratch tree, puts a `gh` stub that prints `HTTP 403: API rate limit exceeded` and exits 1 first on PATH, runs the dashboard, and checks for the failure line plus the GitHub status, Pulse and Last worktree sweep sections.
- Also checked off the duplicate backlog item dashboard-survives-gh-403.

## Commands and output

```
$ bash tests/dashboard-gh-fail-test.sh
ok: - gh run list failed: HTTP 403: API rate limit exceeded
ok: ## GitHub status
ok: ## Pulse
ok: ## Last worktree sweep
PASS dashboard-gh-fail-test (224 lines)
exit=0
```

Before the fix the same test printed `FAIL: build-dashboard.sh exited non-zero with failing gh`.

Local `bash tests/run-all.sh` on the box: `tests/dashboard-gh-fail-test.sh | PASS`. run-fixtures / negative / regex / push-race rows FAIL on the box only. The box's HeadHonchoXL token was at 0/5000 core API calls at the time (`gh api rate_limit`: remaining 0, resets 11:26 PST), which is the likely cause; queued as gh-stub-for-box-tests.

## Actions

- Shipped as cff61f7 via `bash scripts/ship-build.sh dashboard-gh-403-tolerant` (validate-test PASS, workflow-dup-keys-test PASS).
- build-ci run: https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47689735360 — conclusion **failure** (build-ci job "Process completed with exit code 1"). The step log needs sign-in and the box token was rate-limited, so the failing check was not read here. The public Actions page shows the build-ci runs right before it (47689650199, 47689626518, 47689615280, 47689606230) red too, so the red likely isn't from this change, but that is unconfirmed. build-ci's own fail POST (with its `checks` object) will name the failing check on the next builder wake.
