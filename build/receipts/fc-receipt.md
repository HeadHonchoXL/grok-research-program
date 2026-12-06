# Receipt: force-conflict-in-fixture-dispatch

Date: 2026-12-06 (Pacific)
Woken by: build-ci webhook for 28d0fee (result fail, run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47687963068). That red was already superseded: 20baba5 (issue-ops-help-lint-fix) went green in run 47687974009, so this wake took the next open, unclaimed backlog item.

## What changed
- `.github/workflows/build-ci.yml` fixture-dispatch job: the gate step now also sets `conflict=true` when the push touches `scripts/hn-commit-snapshot.sh` (or on `workflow_dispatch` with `fixture_dispatch=true`).
- New step "Dispatch hn-frontpage with force_conflict (rebase-conflict path) and check log": runs `FIXTURE_INPUTS="-f force_conflict=true" bash scripts/fixture-dispatch-check.sh tests/fixtures/hn-109.json "rebase conflict in data/hn-frontpage.json"`.
- Code commit: c5e517a.

## Local run (tested)
```
FIXTURE_REF=main FIXTURE_INPUTS="-f force_conflict=true" bash scripts/fixture-dispatch-check.sh tests/fixtures/hn-109.json "rebase conflict in data/hn-frontpage.json"
child run: https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47688165137
child conclusion: success (watch exit 0)
log line: hn snapshot: rebase conflict in data/hn-frontpage.json (attempt 1), taking fetched copy and re-running snapshot on top
fixture-dispatch: PASS
```

## Actions run (tested)
`gh workflow run build-ci.yml --ref main -f fixture_dispatch=true` -> https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47688222547 (success, checks result: pass)
- skip branch child https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47688242662 — "seen-again wake: skipped, #109 already built" PASS
- wake branch child https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47688311413 — "seen-again webhook HTTP status: 200" PASS
- conflict child https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47688377636 — "hn snapshot: rebase conflict in data/hn-frontpage.json (attempt 1), taking fetched copy and re-running snapshot on top" PASS

Validate + dup-key tests passed locally before push.

## Untested
The push-gated path (a real push touching scripts/hn-commit-snapshot.sh) has not fired yet; it uses the same step as the dispatch path.
