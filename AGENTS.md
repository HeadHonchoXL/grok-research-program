# AGENTS.md: the one rulebook

Every agent in this repo reads this file before doing anything. If a role file and this file disagree, this file wins.

## The two groups

| Group | Agent | One job | Writes to |
| --- | --- | --- | --- |
| A research | R1 | Official sources: Grok Bot docs (docs.grok.com/grok-bot), grok.com, docs.grok.com/build, x.ai, plus first-party docs for GitHub Actions and the tools we compare against | `findings/cycle-NNN/R1-official.md` |
| A research | R2 | Community: X posts, blogs, public GitHub repos and templates showing what people actually run | `findings/cycle-NNN/R2-community.md` |
| A research | R3 | Turns R1 + R2 findings into testable claims, one file per claim | `findings/cycle-NNN/claims/C-NNN-XX.md` |
| A research | R4 | Synthesis: what we now know, what changed, and the next cycle's questions | `findings/cycle-NNN/R4-synthesis.md`, `findings/cycle-NNN/next-questions.md` |
| B test | T1 | Test planner: picks claims, writes how each will be tested and what counts as pass | `tests/cycle-NNN/T1-plan.md` |
| B test | T2 | Runner: runs the tests exactly as planned and saves raw output | `tests/cycle-NNN/receipts/`, `tests/cycle-NNN/results.tsv` |
| B test | T3 | Verifier: reads every receipt, confirms or overturns each verdict | `tests/cycle-NNN/T3-verification.md` |
| B test | T4 | Reporter: writes the report and turns every result into a question for Group A | `tests/cycle-NNN/T4-report.md`, appends to the next cycle's `QUESTIONS.md` |

Group A never stops: while Group B tests cycle N, Group A is already on cycle N+1.

## Cycle numbering

Cycles are three digits: `cycle-001`, `cycle-002`. `scripts/new-cycle.sh NNN` creates both folders and copies in the questions from the previous cycle.

## Output formats

### Finding (R1, R2)

One block per finding, in this exact shape:

```
### F-NNN-R1-XX: <one-line finding>
- Source: <URL>   (every finding needs at least one real URL that was opened this cycle)
- Source type: official-doc | official-blog | community-post | community-repo | x-post
- Date seen: YYYY-MM-DD
- Quote: "<exact words from the source>"
- So what: <why it matters to this program>
```

Never invent a source. If something came from memory or an earlier chat and wasn't re-opened, say `Source: not re-verified this cycle` and R3 must not make a claim from it.

### Claim (R3)

One file per claim at `findings/cycle-NNN/claims/C-NNN-XX.md`. Number from the highest existing XX in that folder and never reuse an ID (two writers reused C-005-01..10 in cycle 005). Parallel runs can't see each other's unpushed files, so before writing claims also run `gh issue list --search "[cycle-NNN] in:title" --state all` and number from the highest XX there (cycle 007: two runs both opened C-007-01..13, so one run moved to C-007-30+):

````
# C-NNN-XX: <claim in one sentence, true or false>
- From findings: F-NNN-R1-XX, F-NNN-R2-YY
- Sources: <URLs>
- Test kind: doc-check | box | github-live | agent
- Testable here: yes | needs-github | needs-grokbot-ui
- Pass means: <what output proves it>

```bash test
# runs from the repo root; exit 0 = pass, anything else = fail
<commands>
```
````

The `bash test` block is what `scripts/run-claim.sh` and the `test-dispatch` workflow run. Claims a shell can't test (they need the Grok Bot app or a person) leave the block out; they get the `agent-test` label and Group B tests them by hand.

### Synthesis (R4)

`R4-synthesis.md` uses `templates/synthesis.md`: headline findings, what changed since the last cycle, what Group B proved or broke, and `Status: complete` as the last line when done. `next-questions.md` is a numbered list of questions, each with the reason it matters.

### Test plan, results, verification, report (T1–T4)

Use `templates/test-plan.md`, `templates/test-result.md`, and `templates/test-report.md`. `results.tsv` columns: `claim_id<TAB>verdict<TAB>exit_code<TAB>receipt_path<TAB>ran_at`.

## Hand-off rules

1. Hand-offs happen in the repo, never only in chat: a file, an issue, or a label.
2. R1 and R2 finish first. R3 starts when both files exist. R4 starts when R3's claims exist.
3. R4 runs `scripts/open-claim-issues.sh <owner/repo> findings/cycle-NNN/claims` (or asks the parent bot to) once claims are written.
4. T1 plans from the open `needs-test` and `agent-test` issues. T2 runs them. T3 checks T2. T4 reports and writes questions into the next cycle's `QUESTIONS.md`.
5. Each agent ends its turn with a one-line note on the cycle issue: `<agent> done: <file> — <one sentence>`.
6. If an agent is stuck, it comments `BLOCKED: <what it needs>` on the cycle issue and the morning brief picks it up for Ken.

## Label dispatch

| Label | Set by | Means | What fires |
| --- | --- | --- | --- |
| `needs-research` | research-cycle workflow, test-dispatch on fail, T4, anyone | Group A must look at this | Group A routines pick it up on their next run; the webhook wakes them right away if set |
| `needs-test` | open-claim-issues.sh, R3, R4, anyone | Claim has a `bash test` block, ready to run | `test-dispatch.yml` runs the block on GitHub Actions |
| `tested-pass` | test-dispatch workflow, T3 | Test ran and passed | Daily summary counts it; R4 treats the claim as proven |
| `tested-fail` | test-dispatch workflow, T3 | Test ran and failed | `needs-research` is added too, so Group A re-researches it |
| `agent-test` | open-claim-issues.sh | Claim needs a Grok Bot agent or a person to test | Group B routine picks it up |
| `claim` | open-claim-issues.sh | The issue is one R3 claim | none |
| `cycle` | research-cycle workflow | The issue tracks one research cycle | none |

A label added by a workflow's own `GITHUB_TOKEN` doesn't start another workflow (GitHub's rule, see C-001-03). Labels added by Ken's or the bot's own `gh` login do. That's why `open-claim-issues.sh` runs with a real login and the workflows chain with `gh workflow run` or the Grok Bot webhook.

## Standing orders

- Make it work and prove it ran: every claim of "works" links a receipt (a file in `tests/`, an Actions run URL, or a comment).
- Keep it simple: one agent, one job, one folder, one hand-off.
- Say plainly what was tested and what wasn't.
- Work in your own clone (e.g. `git clone` into a run-named folder), not the shared /workspace/grok-research-program, when another routine may be running: a `git add -A` in a shared tree commits other runs' half-made files (cycle 007, b00a28d).
