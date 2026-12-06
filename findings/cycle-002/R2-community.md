# Cycle 002 — R2 community findings

Agent: R2  ·  Date: 2026-12-06  ·  Questions answered: Group A 5, 6, 7; Group B 6 (community side)

X searches run this cycle (search_posts_all, relevancy): "Grok Bot" routine, "Grok Bot" GitHub, "Grok Build" automations, @build github, grok bot skill github, "Grok Bot" workshop github org, awesome-grok-bot, "Grok Bot" "group chat" bots, "Grok Bot" webhook. Posts below are claims from their authors, not facts, unless an official source backs them.

### F-002-R2-01: The 'empty GitHub org' workshop is SpaceXAI's 'Ship by Thursday' (github.com/shipbythursday)
- Source: https://viewrankai.com/tools/youtube-transcript/NFBPvmmyic0
- Source type: community-post
- Date seen: 2026-12-06
- Quote: "It's called um ship by Thursday. Ship by Thursday. [laughter] Maybe we should open source some stuff too if people want to follow along. It's just github.com/shipbythursday. It's completely empty right now."
- So what: Answers Q5. Transcript of 'Grok Bot Workshop: 3 Engineers Build an AI Company From Scratch'. Roles mentioned: a 'Founding engineer bot' and an 'Intern bot'; routines are daily 9 a.m. summaries. Receipt: gh repo list shipbythursday returned [] on 2026-12-06, so nothing public to reuse yet.

### F-002-R2-02: Independent review: the workshop is a beginner feature tour; the 72-hour company is talked about, not shown
- Source: https://theindependentai.com/worth-testing/spacexai-ship-by-thursday-grok-bot-workshop
- Source type: community-post
- Date seen: 2026-12-06
- Quote: "The headline '72-hour company run by bots' is talked about but not shown (only an empty GitHub organisation), and the demo is admin work (forms, slides, email), not engineering."
- So what: Q5: nothing engineering-grade to copy; the steps it lists (one bot per role, Teach a task, 9:00 AM routine, auto-review rules, group chat hand-offs) are what we already do.

### F-002-R2-03: Grok Bot team (Eric Zakariasson) recommends one coordinator bot plus shared state in a file on the bot computer over group chats
- Source: https://x.com/ericzakariasson/status/2127466884501029343
- Source type: x-post
- Date seen: 2026-12-06
- Quote: "pick one main bot as your coordinator and ask it to hand tasks off to your specialist bots directly. only the bots needed for the job wake up"
- So what: Answers Q7: the program's current shape (Head Honcho coordinating role subagents, state in the repo on the shared computer) is what the Grok Bot team itself advises. Same post: 'group chats burn through usage fast (every bot in the room reads every message)'. Posted 2026-11-30.

### F-002-R2-04: Group chats were switched read-only on Nov 30 (support confirmed on the forum)
- Source: https://forum.cursor.com/t/are-grok-bot-group-chats-being-discontinued-will-past-group-history-pages-and-documents-still-be-accessible/179593
- Source type: community-post
- Date seen: 2026-12-06
- Quote: "yes, the banner is rea!. Group chats in Grok Bot are going away, and existing ones were switched to read-only today"
- So what: Q7 history: support reply by 'Colin' on 2026-11-30. Several users there ran PM/engineer/QA bots in one group.

### F-002-R2-05: …then reverted: on Dec 2 the team said group chats stay 'for the foreseeable future'
- Source: https://agentmsgr.com/blog/grok-bot-group-chat-removed/
- Source type: community-post
- Date seen: 2026-12-06
- Quote: "On December 2, 2026, Zakariasson posted an update : the team decided not to deprecate group chats, which will be around "for the foreseeable future," and it might revisit the decision later."
- So what: Q7: an 8-bot two-group-chat design is possible again but not advised (usage; may be revisited). AgentMsgr sells a group-chat alternative, so treat its framing as interested. Same page: a group holds 'two to six' Bots.

### F-002-R2-06: Grok Bot team member: convert routines to event-based so the bot only wakes when needed
- Source: https://x.com/poteto/status/2127826975704088770
- Source type: x-post
- Date seen: 2026-12-06
- Quote: "ask your bot to convert your routines to event based ones so it only wakes when it needs to!"
- So what: Group B Q6 / C-001-16: supports moving Group A/B to webhook-first. Posted 2026-12-01.

### F-002-R2-07: Community: an hourly routine can burn a week of usage in a day; wake only when there's work
- Source: https://x.com/sboudis/status/2125911235833266319
- Source type: x-post
- Date seen: 2026-12-06
- Quote: "Grok Bot is hungry: an hourly routine can burn a week of usage in a day. Same routines, zero tokens when there's nothing to do."
- So what: Hype-level claim, but it points the same way as F-002-R2-06: a 6-hour timer that finds nothing still costs a run.

### F-002-R2-08: Community tip: an 'instant wake' webhook routine instead of polling
- Source: https://x.com/AgentMsgr/status/2127853206461989317
- Source type: x-post
- Date seen: 2026-12-06
- Quote: "Set up "instant wake" so that notifications wake up Grok Bot automatically. (it makes @bot faster too!)"
- So what: Same pattern our workflows already use (POST to routine webhook).

### F-002-R2-09: awesome-grok-bot lists a profile set with separate spec, bug-repro, PR-producer and PR-verifier bots
- Source: https://raw.githubusercontent.com/ZeroPointRepo/awesome-grok-bot/main/README.md
- Source type: community-repo
- Date seen: 2026-12-06
- Quote: "spec writer, bug reproducer, PR producer and PR verifier as separate Bots, each with an explicit point where its authority ends."
- So what: Answers Q6: HAEGONG/grok-bot-profiles is the closest reusable match to Group B (T1 plan / T2 run / T3 verify). The same list carries cursor/plugins pstack: 'agent playbooks for investigation, design, review, verification and parallel subagent work'.

### F-002-R2-10: HAEGONG/grok-bot-profiles: separate specification, implementation, and verification roles
- Source: https://github.com/HAEGONG/grok-bot-profiles
- Source type: community-repo
- Date seen: 2026-12-06
- Quote: "Ready-to-use Grok Bot profiles with focused outcomes, explicit approval boundaries, and separate specification, implementation, and verification roles."
- So what: Read via gh api repos/HAEGONG/grok-bot-profiles (65 stars on 2026-12-06). Candidate to borrow the T3 verifier wording from.

### F-002-R2-11: Skill pattern: keep the Bot mesh thin, hand deep work to cloud agents or grok CLI
- Source: https://raw.githubusercontent.com/Luca-Blight/thin-grok-bot-deep-work-on-cli/main/README.md
- Source type: community-repo
- Date seen: 2026-12-06
- Quote: "Grok Bot is a mesh of named teammates. They message each other, sit in group chats, and share one cloud computer. That mesh is for routing. Long Bot turns burn the Grok Bot weekly pool."
- So what: Supports Group B handing code-changing claims to a Grok Build cloud agent (C-001-17 / C-002-13) rather than doing them in a bot turn.

### F-002-R2-12: Community reminders: switch @Cursor to @Build on Dec 7; CLI and API automations keep working
- Source: https://x.com/KitFlintDevs/status/2128360101086146961
- Source type: x-post
- Date seen: 2026-12-06
- Quote: "From Dec 7, switch your bot tag from Cursor to Build in Slack, GitHub, Linear, and Jira—CLI and API automations keep work"
- So what: Matches F-002-R1-10.

### F-002-R2-13: Claimed SpaceXAI engineer setups map tools to verifier/evaluator/reviewer roles
- Source: https://x.com/0xChaseTM/status/2126821639828455646
- Source type: x-post
- Date seen: 2026-12-06
- Quote: "→ (agent) App Verifier: UTM or E2B → (bot) pstack Skill Evaluator: MLflow → (agent) PR Reviewer: reviewdog"
- So what: Hype: a repost-style list, not the engineers' own files. Only takeaway: verification is its own role, as in Group B T3.

## Questions I couldn't answer
- Q5 roles in detail — the workshop recording is ~52 min and the 72-hour build isn't public; github.com/shipbythursday has no public repos yet.
- Q6 'research skills we can reuse' — no repo found that ships a sourced-findings research loop like ours; closest are pstack and HAEGONG's verifier role.
