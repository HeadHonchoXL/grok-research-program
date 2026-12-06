# Receipt: ship-runs-validate-first

Date: 2026-12-06 (Pacific)
Item: ship-runs-validate-first
Why: build-ci 47687730281 and 47687894775 (sha 2b5ab35) went red on `tests/validate-test.sh` with SC2016 in issue-ops-build.yml; a local gate before push would have caught it.

## What shipped
`scripts/ship-build.sh <slug>` (or `.` for the current checkout). From the builder worktree it runs `tests/validate-test.sh` and `tests/workflow-dup-keys-test.sh`. On any FAIL it prints the problem lines and exits 1 without pushing. On green it does `git pull --rebase origin main` and `git push origin HEAD:main`. `SHIP_DRY=1` runs the gate only. The BACKLOG header now tells builders to ship with it.

## Run 1 — planted SC2016 is refused (local)
Command: throwaway detached worktree /tmp/ship-plant with `.github/workflows/zz-planted-sc2016.yml` containing `echo 'home is $HOME'`, committed, then `bash scripts/ship-build.sh .`
```
ship-build: tests/validate-test.sh FAIL (exit 1)
  .github/workflows/zz-planted-sc2016.yml:7:9: shellcheck reported issue in this script: SC2016:info:1:6: Expressions don't expand in single quotes, use double quotes for that [shellcheck]
ship-build: tests/workflow-dup-keys-test.sh PASS
ship-build: REFUSED to push (fix the lines above, then rerun)
exit=1
```
Nothing was pushed; the worktree was removed.

## Run 2 — clean tree ships (this commit)
Command: `SHIP_DRY=1 bash scripts/ship-build.sh ship-runs-validate-first` → both tests PASS, exit 0; then `bash scripts/ship-build.sh ship-runs-validate-first` pushed this commit to main.

## Actions
build-ci run for this push: see the line appended below after the push.
- build-ci run: https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47688138221 (sha c50c9f6, conclusion: success; `tests/run-all.sh: 12 passed, 0 failed`, `checks result: pass`, `webhook HTTP status: 200`)
