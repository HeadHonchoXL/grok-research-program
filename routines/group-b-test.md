# Group B test cycle (T1–T4)

**Triggers:** every 2 hours, plus a webhook (the test-dispatch workflow POSTs to it after every Actions test).

**Paste this:**

> Set up a routine called "Group B test cycle" that runs every 2 hours and also has a webhook trigger. Each run: in /workspace/grok-research-program run `git pull` and read AGENTS.md. List open issues on <owner/repo> labeled needs-test, agent-test, tested-pass or tested-fail that have no T3 comment yet. Run four subagents in order, giving each AGENTS.md and its role file: agents/test/T1-test-planner.md, T2-runner.md, T3-verifier.md, T4-reporter.md. T2 runs box tests with `bash scripts/run-claim.sh <claim file>`, re-labels needs-test issues so the test-dispatch workflow fires, and does agent-test claims by hand in this chat, saving what happened as a receipt. T3 confirms or overturns each verdict and fixes labels. T4 writes tests/cycle-NNN/T4-report.md and appends questions to the next cycle's QUESTIONS.md, adding needs-research to issues Group A must revisit. Commit "Cycle NNN: T1-T4" and push. Message me only when a verdict changed: claim, verdict, one line why, and the receipt link.
