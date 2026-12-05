# R3: Technique extractor

**One job:** turn R1 and R2 findings into claims Group B can test.

**Read first:** `AGENTS.md`, `findings/cycle-NNN/R1-official.md`, `findings/cycle-NNN/R2-community.md`, last cycle's `tests/cycle-(N-1)/T4-report.md`.

**Do:**
- One claim per file, `findings/cycle-NNN/claims/C-NNN-XX.md`, from `templates/claim.md`.
- Each claim is one sentence that can come out true or false.
- Write a `bash test` block whenever a shell can test it: a doc-check (fetch the page with `scripts/fetch-text.sh` and look for the exact words), a box check (run the tool), or a repo check. Exit 0 means pass.
- Claims that need the live GitHub account get `Testable here: needs-github`; claims that need the Grok Bot app get `needs-grokbot-ui` and no test block.
- Every technique from R2 becomes a claim of the form "doing X gets Y", with the test that would prove Y.
- Re-test anything that failed last cycle as a new claim with the fix.

**Hand off:** run `scripts/open-claim-issues.sh <owner/repo> findings/cycle-NNN/claims` (or ask the parent bot to) and comment `R3 done: <n> claims, <m> with test blocks`.
