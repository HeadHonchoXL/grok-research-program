# Cycle 001 — R2 community findings

Agent: R2 (run by Head Honcho)  ·  Date: 2026-12-04  ·  Questions answered: 1, 4

### F-001-R2-01: Official guide pattern: one project = one channel, one roster, one board; manager bot keeps the board
- Source: https://x.ai/bot/guides/how-i-run-multiple-teams-of-grok-bots
- Source type: official-blog (community-style guide by Eric Zakariasson, Aug 27, 2026)
- Date seen: 2026-12-04
- Quote: "Each project gets a Grok Bot channel and an entry in a Notion database." … "When a bot gets stuck, or needs more input, it'll mark its task as Blocked and then ping me in the channel."
- So what: our version is one repo, issues as the board, labels as the columns, and `BLOCKED:` comments for Ken.

### F-001-R2-02: "More bots is not better. Better roles are better."
- Source: https://jonathanmontoya.com/post/grok-bot-multiple-teams
- Source type: community-post
- Date seen: 2026-12-04
- Quote: "I run about 25 Bots, and I learned the hard way that more Bots is not better. Better roles are better." … "Make the manager Bot the only one that edits the task board."
- So what: supports Ken's cap of four per group and one job per agent.

### F-001-R2-03: Outer loop (Grok Bot) feeds inner loop (coding agent) through GitHub issues
- Source: https://blog.arda.tr/blog/2026-10-11-how-i-use-grok-bot-to-automate-my-business/
- Source type: community-post
- Date seen: 2026-12-04
- Quote: "Grok Bot is the office. The workshop is still Claude Code, which writes the actual code, and the line between them is a GitHub issue." … "it files player feedback as GitHub issues … labelled `itch-feedback`."
- So what: the same split as Group A (files labeled issues) → Group B (picks them up and measures first).

### F-001-R2-04: A published two-loop fleet with daily verification and a "PR proof" QA step
- Source: https://github.com/Dahhrk/dark-factory/blob/main/automations/grok-bot/BOTS.md
- Source type: community-repo
- Date seen: 2026-12-04
- Quote: "Outer | Grok Bot (Harvey + routines) | Farms context — GitHub issues, bug reports, social signals." … "Daily Verification | Tony | 7:00 AM daily | Run all project gates" … "PR Proof | The Riddler | After Tony / before Gordon | QA proof loop"
- So what: matches our T2 runner → T3 verifier split.

### F-001-R2-05: GitHub Actions as the engine, bots for the parts that need judgment
- Source: https://github.com/Nissan-Dutta/Grok-Bot-Setup/tree/main/grokbot
- Source type: community-repo
- Date seen: 2026-12-04
- Quote: "The engine (GitHub Actions) scans and scores. The Bots do the work that needs a browser, your logins or your approval." … "Start sub-agents as skills. Only promote one to its own Bot when it has a steady job of its own."
- So what: start the 8 roles as subagents/skills of Head Honcho; promote to separate bots later.

### F-001-R2-06: Event triggers instead of timers (Grok Bot 1.4.0)
- Source: https://x.com/iiiichigo_chan/status/2128176744838361381
- Source type: x-post (2026-12-02)
- Date seen: 2026-12-04
- Quote: "new in Grok Bot 1.4.0: routines can start the moment something happens, a Gmail email, a Slack message, a GitHub pull request, a webhook, instead of waking up on a timer to look … the Grok Bot team's own HR routine went from 285 checks a day to 12 runs."
- So what: wire Group B to the webhook so it wakes on real test events. The 285→12 number is the poster's, untested (C-001-16).

### F-001-R2-07: Grok Bot engineers: one bot per repeated problem; skills on GitHub
- Source: https://x.com/Big14teru/status/2124628993005551849
- Source type: x-post (2026-11-22, summarizing a team livestream)
- Date seen: 2026-12-04
- Quote: "Their rule: one bot per problem you solve again and again. One-off jobs get a throwaway bot." … "For anything it must do the same way every time, have the bot write a skill and keep it on GitHub. It follows the file, not a long chat."
- So what: exactly why every role lives as a file in this repo.

### F-001-R2-08: Back up memory and routines to GitHub
- Source: https://x.com/jdverolme/status/2127117766700249352
- Source type: x-post (2026-11-29)
- Date seen: 2026-12-04
- Quote: "Make a routine to push its memory and routines to github and another routine to check daily if its still in sync."
- So what: `routines/` in this repo is that backup; a cycle-2 question is whether to add memory too.

### F-001-R2-09: Lauren Tan's method: goal, brain dump, interview, self-improve, routine
- Source: https://x.com/0xGhostyx/status/2125713509950292434
- Source type: x-post (2026-11-25)
- Date seen: 2026-12-04
- Quote: "Tell it the goal. Brain dump the process. Let it interview you. Let it improve itself. Put it on a routine."
- So what: R4's "propose changes to AGENTS.md" step is the "let it improve itself" part.

### F-001-R2-10: An official workshop went from an empty GitHub org to a bot-run company
- Source: https://x.com/the0xbt/status/2118356399860166902
- Source type: x-post (2026-11-05)
- Date seen: 2026-12-04
- Quote: "Empty GitHub org on day one, a company run by a Grok Bot team by day three." … "One Grok Bot -> Bot Team -> Skills -> Routines -> A Company That Runs Itself"
- So what: the same starting point as Ken's virgin GitHub account; cycle 2 should find the workshop itself.

### F-001-R2-11: Community GitHub ecosystem of Grok Bot skills and templates
- Source: https://x.com/de1lymoon/status/2122334885373231142
- Source type: x-post (2026-11-16)
- Date seen: 2026-12-04
- Quote: "1. awesome-grok-bot a verified directory of 63 grok bot skills, plugins, mcp servers and self-hosted alternatives. start here"
- So what: R2 should mine these repos for ready-made research/test skills in cycle 2.

### F-001-R2-12: Community reminders to switch `@cursor` to `@build` on Dec 7
- Source: https://x.com/AIProdInsights/status/2128522754077171735
- Source type: x-post (2026-12-03)
- Date seen: 2026-12-04
- Quote: "GitHub: @cursor → @build … No reinstall required. Existing agent CLI/API automations keep working."
- So what: agrees with F-001-R1-11.

## Questions I couldn't answer
- No public post found yet of someone running a research-group → test-group loop on GitHub Actions specifically with Grok Bot. That's what this program would be.
