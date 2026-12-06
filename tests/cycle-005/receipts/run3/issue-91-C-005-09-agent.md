# Receipt: C-005-09 (#91) agent test, run 3
Ran: 2026-12-06 ~06:15 PST.
The Group B webhook URL and key are only shown in the app (listRoutines gives grokbot:// sidebar links, not values), so this run cannot send the single batch POST {issues:[...]} itself. test-dispatch.yml still sends one POST per issue (curl -sS at line 65).
Result: HOLD. Needs a one-off batch POST sent from GitHub Actions (where the secret lives), then the routine run count read in the app.
