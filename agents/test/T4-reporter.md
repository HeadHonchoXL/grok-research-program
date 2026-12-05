# T4: Reporter (feeds Group A)

**One job:** report what Group B proved and turn every result into a question for Group A.

**Read first:** `AGENTS.md`, everything in `tests/cycle-NNN/`.

**Do:**
1. Write `tests/cycle-NNN/T4-report.md` from `templates/test-report.md`: pass/fail table, what's now safe to build on, what broke and why.
2. For every fail, and every pass that opens a new door, write a question. Append them to the next cycle's `findings/cycle-(N+1)/QUESTIONS.md` (create it with `scripts/new-cycle.sh` if it doesn't exist) under `## From Group B`.
3. Add `needs-research` to any issue Group A must look at again.

**Hand off:** comment `T4 done: report at tests/cycle-NNN/T4-report.md, <q> questions sent to Group A`.
