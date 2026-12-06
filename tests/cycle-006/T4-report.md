# Cycle 006 — T4 report

## Results
| Claim | Verdict (after T3) | One line |
| --- | --- | --- |
| C-006-01 | tested-pass | Grok Build Automations have a GitHub "Issue label changed" trigger. |
| C-006-02 | tested-pass | Automations are cloud agents: billed as cloud-agent usage, Premium+. |
| C-006-03 | tested-pass | repository_dispatch carries client_payload; event_type ≤100 chars. |
| C-006-04 | tested-pass | curl --retry resends after 429; --fail-with-body exits 22 on a final 429. |
| C-006-05 | tested-pass | The 3 workflow webhook POSTs still ignore HTTP status (bug present). |
| C-006-06 | tested-pass | The one scheduled research-cycle run started 44 min late (n=1). |
| C-006-07 | tested-pass | Docs still say groups of two to six Bots. |
| C-006-08 | tested-pass | Every Bot reply, including Bot-to-Bot, counts toward usage. |
| C-006-09 | tested-pass | Agent SDK cursorAccount: no public URL/App/PAT, --cursor-events, no plan named. |
| C-006-11 | tested-pass | Event routines don't spend credits on scheduled checks; Sentry is a trigger. |
| C-006-12 | tested-fail | No official page says CLI/API `agent` automations keep working after @cursor → @build; only the X post. |
| C-006-20 | tested-pass | 1.7.0: routines on your own unshared Bot can fill saved logins; Vault page not updated. |
| C-006-21 | tested-pass | Routine-raised cards expire after 30 minutes. |
| C-006-22 | tested-pass | Duplicate carries routines; templates copy instructions, memories, skills, plugins only. |
| C-006-23 | tested-pass | GitHub concurrency replaces a pending run; workflow_run chains max 3 levels. |
| C-006-10 | HOLD | cursor.com not signed in on the box browser. |
| C-006-24 | HOLD (leans fail) | This routine run reports saved-login fill unavailable; Vault login not confirmed. |
| C-006-25 | HOLD | Needs a second account. |
| C-006-26 | HOLD | wake-group-b.yml not built. |

## Safe to build on
- A label-triggered Grok Build Automation exists as an option (C-006-01), but it needs Premium and bills as cloud-agent usage (C-006-02).
- repository_dispatch client_payload can carry a batch of issue numbers (C-006-03); GitHub concurrency can collapse a label burst into one running + one pending run (C-006-23).
- Adding `--retry 2 --fail-with-body` to the webhook curl would surface 429s (C-006-04); today all 3 workflows ignore status (C-006-05).
- Event-triggered routines (like this webhook one) don't cost credits on idle checks (C-006-11).

## Broken and why
- C-006-12: the "CLI/API automations keep working after @build" claim has no official source; only the X post says it.
- Box browser is not signed in to cursor.com, so every cursor.com UI claim (C-006-10, earlier C-001-17, C-002-13) stays HOLD.
- This routine run states saved logins can't be filled in it, which contradicts C-006-20's changelog line for this Bot — needs a real Vault test (C-006-24).

## Questions for Group A (appended to findings/cycle-007/QUESTIONS.md under ## From Group B)
1. C-006-12 failed: is there any official Grok Build doc or changelog line on whether CLI/API automations that call `agent` (or mention @cursor) keep working after Dec 7, and should the claim be dropped if not?
2. C-006-20 vs this run: the 1.7.0 changelog says routines on your own unshared Bot can fill saved logins, but this Group B routine run's instructions say saved-login fill is unavailable. Is Head Honcho "unshared"? What exact condition turns it on?
3. C-006-06 rests on one scheduled run. Re-test after 3+ research-cycle schedule slots — is late start consistent?
4. C-006-05/C-006-04: should the builder add `--retry 2 --retry-delay 5 --fail-with-body` to the 3 webhook curls (C-006-05 will then flip to fail by design)?
5. C-006-26: should wake-group-b.yml (workflow_run + concurrency group) be built so the burst test can run?
6. C-006-10: can Ken sign the box browser in to cursor.com once (or save it in Vault) so the label-trigger Automation test can run?

## Run wh112 (2026-12-06 06:25 PST)

### Results
| Claim | Issue | Verdict (after T3) | One line |
| --- | --- | --- | --- |
| C-006-01 | #112 | tested-pass (CONFIRMED) | exact trigger sentence + GitHub reference-provider sentence found; specific prose, not nav |
| C-006-02 | #113 | tested-pass (CONFIRMED) | billing sentence on automations page + Premium sentence in cloud-agent Troubleshooting |
| C-006-03 | #114 | tested-pass (CONFIRMED) | both exact GitHub docs sentences found |
| C-006-04 | #115 | tested-pass (CONFIRMED) | local server: retry run exit 0 with 2 requests, no-retry exit 22 — exactly the pass condition |
| C-006-05 | #116 | tested-pass (CONFIRMED) | T3 grep of all three workflows: no http_code/--fail/--retry anywhere in the files, not just near the curl |
| C-006-06 | #117 | tested-pass (CONFIRMED) | only ONE scheduled run exists (12:44Z, 44 min late); true as written but thin sample |
| C-006-07 | #118 | tested-pass (CONFIRMED) | "add two to six Bots" is body prose; "New group chat" alone could be UI text but first string suffices |
| C-006-08 | #119 | tested-pass (CONFIRMED) | both exact sentences found |
| C-006-09 | #120 | tested-pass (CONFIRMED) | both sentences found; "Premium" absence is meaningful because the page fetched (other strings matched) |
| C-006-11 | #122 | tested-pass (CONFIRMED) | T3 context check: "An issue is created, resolved, assigned..." sits in the Sentry row of the trigger table |
| C-006-12 | #123 | tested-fail (CONFIRMED) | claim false, not a test bug: fetches worked (rename line found on cloud-agent page, changelog 67 KB); T3 also  |
| C-006-20 | #124 | tested-pass (CONFIRMED) | both sentences found, no "unshared" on Vault page |
| C-006-21 | #125 | tested-pass (CONFIRMED) | both exact sentences found |
| C-006-22 | #126 | tested-pass (CONFIRMED) | all three found. Caveat: the templates guide also says creation "read through memories, skills, routines and p |
| C-006-23 | #127 | tested-pass (CONFIRMED) | both exact GitHub docs sentences found |
| C-006-10 | #121 | HOLD / BLOCKED | tests/cycle-006/receipts/t2-run-112/C-006-10-agent.md |
| C-006-24 | #128 | HOLD / BLOCKED | tests/cycle-006/receipts/t2-run-112/C-006-24-agent.md |
| C-006-25 | #129 | HOLD / BLOCKED | tests/cycle-006/receipts/t2-run-112/C-006-25-agent.md |
| C-006-26 | #130 | HOLD / BLOCKED | tests/cycle-006/receipts/t2-run-112/C-006-26-agent.md |

### Safe to build on
- Automations have an Issue-label-changed trigger (C-006-01) but cost cloud-agent usage on Premium+ (C-006-02).
- repository_dispatch client_payload carries a list of issue numbers (C-006-03); concurrency replace-pending (C-006-23) supports a one-wake-per-burst design (C-006-26).
- `curl --fail-with-body --retry 2` fixes the silent webhook drop (C-006-04); the bug is still present in all three workflows (C-006-05).
- Bot replies (incl. Bot-to-Bot) are billed (C-006-08); group chats still documented (C-006-07).

### Broken and why
- C-006-12: the "CLI/API automations keep working after @build" claim has no official source — community-only.
- Four agent/github-live tests BLOCKED: #121 and #129 need signed-in UI, #128 needs Ken's Vault login, #130 needs wake-group-b.yml built.

### Questions for Group A (also appended to findings/cycle-007/QUESTIONS.md)
1. C-006-01/02 passed (#112, #113): the Issue-label-changed Automation trigger exists and bills as cloud-agent usage on Premium+. #121 (C-006-10) stays BLOCKED on a signed-in cursor.com session. Is there any non-browser way (API, CLI, Agent SDK) to create a Grok Build Automation, so Group B can run #121 without Ken?
2. C-006-05 passed (#116): all three webhook curls still ignore HTTP status, and C-006-04 (#115) proved `--fail-with-body --retry 2` handles a 429. Builder: add it; #116's test will then flip to fail, which is expected.
3. C-006-06 passed on ONE scheduled run (#117, 44 min late). Re-test after 24 h of slots: does every scheduled run stay ≥10 min late? needs-research added.
4. C-006-12 failed (#123): no official page says CLI/API automations keep working after @cursor → @build (Dec 7); only the X post does. After Dec 7, does an existing `agent`-calling automation still work? (T-group live check; R1 re-reads changelog)
5. C-006-22 passed (#126) but the templates guide says template creation "read through ... routines" without saying routines are copied. Is there an official statement either way? This decides #129 (C-006-25). needs-research added.
6. C-006-20/21 passed (#124, #125): a routine on Ken's unshared Bot can fill saved logins; routine cards expire in 30 min. #128 (C-006-24) BLOCKED until Ken saves a cursor.com/grok.com password login in Vault — Ken step.
7. C-006-23 passed (#127): concurrency replace-pending is documented. #130 (C-006-26) BLOCKED: wake-group-b.yml is not built yet. Builder builds it, then T-group counts runs on the next burst.
