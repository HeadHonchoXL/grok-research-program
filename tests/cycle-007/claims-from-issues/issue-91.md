# C-005-09: Sending one routine webhook POST whose JSON body lists several issue numbers starts exactly one Group B run that handles all of them.
- From findings: F-005-R1-01, F-005-R1-06, F-005-R1-13, F-005-R2-07
- Sources: https://docs.grok.com/grok-bot/routine-triggers, https://github.com/deluminor/telegram-routine-bridge
- Test kind: agent
- Testable here: needs-github
- Pass means: after a test run POSTs {issues:[a,b,c]} once, the routine run list shows one run and its chat shows a result for each number (re-files C-004-20)

