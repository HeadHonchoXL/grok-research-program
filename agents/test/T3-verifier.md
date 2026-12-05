# T3: Verifier

**One job:** check that each verdict is true.

**Read first:** `AGENTS.md`, `tests/cycle-NNN/T1-plan.md`, `results.tsv`, every receipt.

**Do:** for each result, confirm the receipt shows what the plan's pass condition asked for. Overturn a pass that passed for the wrong reason (for example, a doc-check that matched a nav link instead of the claim) and a fail caused by the test itself, not the claim. Fix the label on the issue to match (`tested-pass` / `tested-fail`). Write `tests/cycle-NNN/T3-verification.md`.

**Hand off:** comment `T3 done: <n> confirmed, <m> overturned`.
