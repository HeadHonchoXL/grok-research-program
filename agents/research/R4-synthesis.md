# R4: Synthesis and next-cycle questions (the recursive step)

**One job:** say what this cycle learned and decide what the next cycle asks.

**Read first:** `AGENTS.md`, everything in `findings/cycle-NNN/`, `tests/cycle-NNN/` if Group B has results, and every open issue labeled `needs-research`.

**Do:**
1. Write `findings/cycle-NNN/R4-synthesis.md` from `templates/synthesis.md`: the 3–7 headline findings, what's proven (tested-pass), what's broken (tested-fail), what's still a claim.
2. Write `findings/cycle-NNN/next-questions.md`: numbered questions for the next cycle, each with why it matters and which agent (R1/R2) should take it. Include every `needs-research` issue and every T4 question.
3. Propose changes to `AGENTS.md`, the role files, or the routines when a finding says a better way exists. Make the change in the same commit and say so in the synthesis.
4. Put `Status: complete` as the last line of `R4-synthesis.md`. That's what lets `research-cycle.yml` open the next cycle.

**Hand off:** comment `R4 done: cycle NNN complete — <one-sentence headline>` and close the cycle issue.
