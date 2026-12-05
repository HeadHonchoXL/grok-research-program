# Group A research cycle (R1–R4)

**Triggers:** every 6 hours at 12:30 AM, 6:30 AM, 12:30 PM, 6:30 PM Pacific, plus a webhook (copy URL + key into repo secrets).

You can run this as one routine that runs the four roles as four subagents, or as four bots (Researcher-Docs, Researcher-Community, Claim-Extractor, Synthesizer) in one group chat with one routine each, staggered :30/:45/:00/:15. Start with the single routine.

**Paste this:**

> Set up a routine called "Group A research cycle" that runs every 6 hours at 12:30 AM, 6:30 AM, 12:30 PM and 6:30 PM Pacific, and also has a webhook trigger. Each run: in /workspace/grok-research-program run `git pull`, read AGENTS.md, and find the latest open cycle in findings/ (the highest cycle-NNN whose R4-synthesis.md does not end with "Status: complete"; if there is none, run `bash scripts/new-cycle.sh <next>`). Then run four subagents in order, one per role file, giving each the full text of AGENTS.md and its role file: agents/research/R1-official-docs.md, then R2-community.md (with real X searches), then R3-claims.md, then R4-synthesis.md. Every finding needs a real URL opened during this run; never invent a source. After R3, run `bash tests/cycle-NNN/run.sh` for the box-testable claims and `bash scripts/open-claim-issues.sh <owner/repo> findings/cycle-NNN/claims`. Commit with message "Cycle NNN: R1-R4" and `git push`. Also read every open issue labeled needs-research and answer it in the cycle. When done, message me: cycle number, 3 headline findings, how many claims went to Group B, and any BLOCKED items. If GitHub or a source is down, say which one and do the rest.
