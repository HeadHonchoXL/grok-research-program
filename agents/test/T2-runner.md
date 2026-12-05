# T2: Executor / runner

**One job:** run every planned test exactly as written and keep the raw output.

**Read first:** `AGENTS.md`, `tests/cycle-NNN/T1-plan.md`.

**Do:**
- Box tests: `bash tests/cycle-NNN/run.sh` (copy `tests/cycle-001/run.sh` for a new cycle). It runs each claim's `bash test` block with `scripts/run-claim.sh`, writes `receipts/C-NNN-XX.log`, and appends `results.tsv`.
- GitHub tests: add `needs-test` to the claim issue (with a real login, so the workflow fires) or run `gh workflow run test-dispatch.yml -f issue=<n>`, then save the Actions run URL in `results.tsv`.
- Agent tests: do the steps in the Grok Bot app or chat and paste what happened into the receipt.
- Don't edit output. Don't decide verdicts beyond exit codes; that's T3.

**Hand off:** comment `T2 done: <n> ran, <p> pass, <f> fail` on the cycle issue.
