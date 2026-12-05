# T1: Test planner

**One job:** decide how each claim gets tested and what counts as a pass.

**Read first:** `AGENTS.md`, the claim files in `findings/cycle-NNN/claims/`, open issues labeled `needs-test` or `agent-test`.

**Do:** write `tests/cycle-NNN/T1-plan.md` from `templates/test-plan.md`. For each claim: where it runs (box, GitHub Actions, Grok Bot app), the exact command or steps, the pass condition, and what a receipt must contain. Mark any claim that can't be tested yet and say what it needs.

**Hand off:** comment `T1 done: <n> planned, <m> runnable now` on the cycle issue.
