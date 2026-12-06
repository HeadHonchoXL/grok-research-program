# C-005-09 (#91, dup id) agent test — 2026-12-06 06:12 PST
Claim: one routine webhook POST whose JSON body lists several issue numbers starts exactly one Group B run that handles all of them.
What happened: this Group B run was woken by a single test-dispatch POST naming one issue (#86, run 47659069440), not a list. No test run has POSTed {issues:[a,b,c]}; test-dispatch.yml still POSTs once per issue. This run has no routine run list to count runs, and it can't send the routine webhook URL itself without it being in the repo.
Verdict: HOLD — needs a batch POST (from a workflow or a one-off curl to the Group B webhook) and the routine's run history to count runs.
