# Receipt: would-close-handler

Date: 2026-12-06 (Pacific)
Commit: f21ecf4 ("build: would-close-handler (code + test)")
Woken by: build-chain webhook (parent run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47687065388, conclusion push-race)

## What shipped
- `scripts/would-close-handler.sh <payload.json | ->`: reads a build-ci webhook body (raw, or wrapped as the routine wake's `.body` JSON string), pulls `would_close: [N..]` and runs `scripts/close-built-look-at.sh <N..>` for exactly those issues (no GitHub search). Empty or missing list prints `would-close: none` and does nothing. `CLOSE_DRY=1` and `BACKLOG=` pass through.
- `tests/would-close-handler-test.sh` (picked up by run-all.sh, no workflow edit): plants a checked `(from issue #110` line in a temp backlog, feeds `{"would_close":[110]}` (raw and wrapped), expects exactly #110 passed and `#110: dry run, would close as completed`; then an empty list must be a no-op.

## Commands run
Local:
```
$ bash tests/would-close-handler-test.sh
== non-empty would_close [110] (dry, temp backlog) ==
would-close: event=build-ci would_close=[110]
open Look at: issues: 110
#110: backlog line 'look-at-planted-110' is checked off (receipt: .../build/receipts/2026-12-06-would-close-handler.md)
#110: receipt already commented: 0
#110: dry run, would close as completed
built-look-at-closes: closed 0
== wrapped routine-wake shape ==
wrapped: ok
== empty would_close ==
would-close: none
would-close-handler-test: PASS
```
On this wake's real payload (build-chain, no would_close):
```
would-close: event=build-chain would_close=[]
would-close: none
```
On Actions (push of f21ecf4): https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47687312319 (conclusion success)
```
PASS tests/would-close-handler-test.sh (exit 0, 1s)
webhook body would_close: []
webhook HTTP status: 200
```
That run's `checks result: fail` came from other rows, not this test: `hn-109-forced` fixture / `run-fixtures-negative-test.sh` (from the concurrent notify-force-unbuilt-single-block push b94de55) and the known cycle-003 claims C-001-11, C-002-06, C-006-06, C-006-12 (ci-red-since-keywords).

## What happened
#110 is open and has no backlog line on main, so nothing was closed for real; the close path was proven dry on a temp backlog. Live would_close on main is currently `[]`.
