# C-006-26 (#130) github-live test — run wh112, 2026-12-06 06:25 PST

Plan: after the builder adds .github/workflows/wake-group-b.yml (workflow_run on test-dispatch completed, concurrency group wake-group-b, 120 s sleep, one POST listing all issue numbers), the next 10+ needs-test burst shows ≤2 completed wake-group-b runs.
Check: `ls .github/workflows | grep -i wake` → receipts-wake-group-a.yml, wake-research-cycle.yml. No wake-group-b.yml exists yet; test-dispatch.yml still POSTs the webhook per issue (C-006-05 PASS, tests/cycle-006/receipts/t2-run-112/C-006-05.log).
Result: BLOCKED — precondition not built: wake-group-b.yml does not exist. Building it is the builder's job (AGENTS.md: T-roles don't re-write tests/workflows); test once it lands.
