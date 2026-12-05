# Grok Research Program

Two groups of Grok Bot agents, four each, working one loop on one GitHub repo.

- **Group A (research):** R1–R4 keep researching what Grok Bot (Head Honcho) can do, what the community has proven works, and how Grok's automations work with GitHub and GitHub Actions. Every cycle ends with new questions, so the research feeds itself (recursive).
- **Group B (test):** T1–T4 take Group A's claims, test them for real, and send the results back to Group A as new questions.

Every agent reads [`AGENTS.md`](AGENTS.md) first. It is the only rulebook.

## The loop

```
 R1 official docs ─┐
 R2 community  ────┼─> R3 claims (findings/cycle-N/claims/*.md) ──> issue + label needs-test
                   │                                                     │
 R4 synthesis <────┘                                                     v
   │  writes cycle-(N+1) questions                    test-dispatch.yml runs the claim's test block
   │                                                  T1 plan → T2 run → T3 verify → T4 report
   │                                                     │
   │          tested-pass / tested-fail (+ needs-research on fail)
   v                                                     │
 research-cycle.yml opens cycle N+1  <───────────────────┘  T4 adds new questions for Group A
```

1. A research cycle lives in `findings/cycle-NNN/`. R1 and R2 write sourced findings, R3 turns them into claims (one file per claim, each with a runnable `bash test` block when it can be tested by a shell), R4 writes the synthesis and `next-questions.md`, then sets `Status: complete`.
2. `scripts/open-claim-issues.sh` opens one GitHub issue per claim and adds the `needs-test` label (or `agent-test` when a Grok Bot agent must test it by hand).
3. Adding `needs-test` fires `.github/workflows/test-dispatch.yml`. It runs the claim's test block with `scripts/run-claim.sh`, comments the output, and swaps the label to `tested-pass` or `tested-fail`. A fail also gets `needs-research`, which goes back to Group A.
4. Group B (T1–T4) writes `tests/cycle-NNN/`: the plan, the raw receipts, the verdicts, and the report. T4's report adds questions to the next research cycle.
5. `.github/workflows/research-cycle.yml` runs every 6 hours. When the latest cycle's R4 file says `Status: complete`, it scaffolds the next cycle (carrying over the questions), commits it, and opens a `needs-research` issue. Otherwise it reminds Group A on the open cycle.
6. `.github/workflows/daily-summary.yml` writes `summaries/YYYY-MM-DD.md` each morning and comments it on the "Daily summary" issue, which feeds the morning brief.

Optional: put a Grok Bot routine webhook URL and key in the repo secrets `GROKBOT_WEBHOOK_URL` and `GROKBOT_WEBHOOK_KEY`. All three workflows then POST to it, so the Grok Bot routines wake the moment something happens. Grok Bot's own GitHub routine trigger doesn't fire on issue labels (see cycle 1, claim C-001-01), so the webhook is the bridge.

## Layout

| Path | What's in it |
| --- | --- |
| `AGENTS.md` | Roles, output formats, hand-off rules, label dispatch |
| `agents/research/R1..R4.md` | Group A role files |
| `agents/test/T1..T4.md` | Group B role files |
| `templates/` | Finding, claim, synthesis, test-plan, result, and report templates |
| `findings/cycle-NNN/` | Research output per cycle |
| `tests/cycle-NNN/` | Test output per cycle, with raw receipts |
| `routines/` | Ready-to-paste Grok Bot routine prompts and schedules |
| `.github/workflows/` | test-dispatch, research-cycle, daily-summary |
| `scripts/` | bootstrap, labels, claim issues, claim runner, cycle scaffolder, validation |
| `summaries/` | Daily summaries written by the workflow |

## Getting it on GitHub

```bash
gh auth login -h github.com -p https -s workflow -w   # sign in as the new account
bash scripts/bootstrap.sh                             # creates repo, pushes, labels, opens cycle-1 issues, kicks off workflows
```

`DRY_RUN=1 bash scripts/bootstrap.sh` prints every step without running anything.

## Local checks

```bash
bash scripts/validate.sh          # actionlint + YAML parse + bash -n on every script
bash tests/cycle-001/run.sh       # runs every box-testable cycle-1 claim and writes receipts
```
