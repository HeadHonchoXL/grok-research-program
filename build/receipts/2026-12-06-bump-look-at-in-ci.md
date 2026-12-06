# Receipt: bump-look-at-in-ci

Date: 2026-12-06 (Pacific)
Woken by: build-ci webhook (pass) for 4c6d990 "Cycle 006: R1-R4", run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47660602790
Built in: /workspace/hh-builds/bump-look-at-in-ci (own worktree; another builder run was writing the top item, look-at-the-bitter-lesson / event-log, in the shared checkout at the same minute)

## What changed
- New `tests/bump-look-at-test.sh`: tests `scripts/bump-look-at.py` on every push.
  1. Fixture `tests/fixtures/backlog-bump.md`: the `(from issue #109` line must move to the first `- [ ]` slot, appear exactly once, and a second run must say "already at top".
  2. Unknown issue (#999999) must exit 2.
  3. Copy of the live `build/BACKLOG.md`: issue #109 (override with `BUMP_ISSUE`) must move to the top (exit 0) or report no unchecked line (exit 2).
- `build-ci.yml`: new step "bump-look-at test (backlog mover on #109)" (`id: bumptest`); the Run checks step sets `result=fail` when it fails, so a broken mover reaches the HH webhook as a red wake.

## Local run (on the box)
```
$ bash tests/bump-look-at-test.sh
exit=0 first open: - [ ] **look-at-fixture** — Look at: fixture story. (from issue #109: https://example.invalid/issues/109, label build)
PASS fixture move
PASS fixture line count 1
PASS fixture idempotent
PASS unknown issue exit 2
exit=0 first open: - [ ] **look-at-the-bitter-lesson** — Look at: The bitter lesson for agent memory. HN story that matched the build keywords (GitHub Actions / webhook / agent). 
PASS live move
bump-look-at test: PASS
$ python3 scripts/workflow-dup-keys.py .
duplicates: 0
```

## Actions run
The push of this commit starts build-ci; its run URL and the step log are added below.
