# hn-snapshot-commit-conflict

Date: 2026-12-06 (PST, ~10:51 AM). Builder: HH builder (woken by issue-ops-help webhook on issue #59, run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47687663339).

## What shipped
- Code (already on main, 9d9118f): `scripts/hn-commit-snapshot.sh` called from the hn-frontpage "Commit snapshot" step. On a rebase conflict in data/hn-frontpage.json it aborts, resets to the fetched origin/main, re-runs `scripts/hn-frontpage-snapshot.sh` on top and commits again (up to 5 attempts). `force_conflict` dispatch input pushes a decoy edit first so the conflict path happens for real.
- This run: proof on Actions plus this receipt.

## Command
```
gh workflow run hn-frontpage.yml -f force_conflict=true
gh run watch 47687737662 --exit-status
```

## Actions run
https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47687737662 — conclusion **success**, every step green.

Commit snapshot log:
```
18:50:55Z hn snapshot: pushed forced-conflict decoy 1eddf71
18:50:56Z hn snapshot: rebase conflict in data/hn-frontpage.json (attempt 1), taking fetched copy and re-running snapshot on top
18:50:58Z hn snapshot: pushed 54c6d81 (attempt 2)
```

## Result
Tested: the conflict path fired and the job stayed green (decoy 1eddf71, rewritten snapshot 54c6d81 on main).
