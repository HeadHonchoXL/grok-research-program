# Cycle 007 — R2 community findings

Agent: R2 (pass B: IDs start at 31, see R1)  ·  Date: 2026-12-06  ·  Questions answered: 6, 7, 9 (no new example), 11 (input), 13 (not found), 16, Group B Q3/Q5

X: three `search_posts_all` searches (x connector, start_time 2026-11-22, sort recency, 40 results each) for Grok Bot routine/GitHub, Grok Build automations, @build/@cursor, templates/saved logins/group chats. Web: WebSearch for concurrency queue, the Terraform provider and cron delays. Every page below was opened with curl this run. X post times are UTC; 18:00Z is 10:00 PST.

### F-007-R2-31: A builder says that from Dec 7 teams tag @Build instead of @Cursor in Slack, GitHub and Linear.
- Source: https://x.com/r0dth/status/2129637218893307914
- Source type: x-post
- Date seen: 2026-12-06
- Quote: "from tomorrow teams tag @Build instead of @Cursor in slack/github/linear"
- So what: Community agrees with F-007-R1-37 on the date. It says nothing about CLI/API automations.

### F-007-R2-32: A reply warns that automations with @Cursor hard-coded must be changed today or the messages are lost.
- Source: https://x.com/0x110119/status/2129637095123956007
- Source type: x-post
- Date seen: 2026-12-06
- Quote: "自动化里硬编码了 @Cursor 的今天就得改，不然消息直接发丢。"
- So what: Means: 'automations that hard-code @Cursor have to change today, or the messages just get dropped.' This contradicts F-006-R2-14 ('keep working as written'). Both are claims, and no official page backs either one. Our workflows contain no @cursor/@Cursor string (grep of .github, routines, agents, AGENTS.md: none). Hype level: unverified reply.

### F-007-R2-33: A Grok Bot fan account repeats the 1.7.0 saved-login line and gives a routine example.
- Source: https://x.com/MissGrokBot/status/2129641533049647408
- Source type: x-post
- Date seen: 2026-12-06
- Quote: "A routine on your own unshared Bot can fill your saved logins on the sites they're saved for"
- So what: Same condition as the changelog. Example prompt: 'Every Monday, log in to my energy account and send me the latest bill'. It doesn't show a working run, so it's not evidence for #128.

### F-007-R2-34: A feature-roundup post lists webhook event routines and saved logins in routines as shipped.
- Source: https://x.com/AgentRadar_/status/2129643033285075295
- Source type: x-post
- Date seen: 2026-12-06
- Quote: "Event-triggered routines that runs on a webhook."
- So what: Echoes 1.4.0/1.7.0. Hype, but it agrees with the official changelog.

### F-007-R2-35: The official @grok reply account says an MLH + SpaceXSI promo gives one free month of X Premium (with Cursor Pro + Grok Bot) until Dec 10.
- Source: https://x.com/grok/status/2129645342387802158
- Source type: x-post
- Date seen: 2026-12-06
- Quote: "Official MLH + SpaceXSI partnership offers 1 free month of X Premium (includes Cursor Pro + Grok Bot) during Global Hack Week: Open Source Week (ends Dec 10)."
- So what: Could make the #33 second-account option (and a Premium Automation test) free for a month. This is an auto-reply bot account, so it's a claim to check (C-007-44), not a fact.

### F-007-R2-36: A blogger's 13:00 UTC GitHub cron started 3 to 12 hours late for 45 runs in a row; a 6-hourly :23 job ran 110 of 144 times.
- Source: https://coreydaley.dev/posts/2026/12/github-actions-cron-late-cloudflare-worker/
- Source type: community-post
- Date seen: 2026-12-06
- Quote: "That’s 45 runs in a row, and not one started within three hours of its schedule."
- So what: GitHub support told him scheduled triggers 'can be delayed during high load, and some may be dropped entirely'. Supports making the webhook the main wake (Q7) and matches heartbeat's missing slots (C-007-37).

### F-007-R2-37: An open actions/runner issue reports scheduled-run drift reaching 4h30.
- Source: https://github.com/actions/runner/issues/4468
- Source type: community-repo
- Date seen: 2026-12-06
- Quote: "Since early 2026, the delay is regularly increasing, reaching 4h 30mn now."
- So what: Second independent report of hours-late crons in 2026.

### F-007-R2-38: A measured test of five quick pushes: a plain concurrency group ran only the first and last run; `queue: max` ran all five.
- Source: https://www.runners.io/blog/github-actions-concurrency
- Source type: community-post
- Date seen: 2026-12-06
- Quote: "With a group, runs 2, 3 and 4 were cancelled while they waited and only runs 1 and 5 ran."
- So what: This is the technique behind C-006-26: a default group turns a burst into at most 2 runs. C-007-42 checks the page.

### F-007-R2-39: Cursor's public Terraform provider takes a CURSOR_TOKEN and swaps raw key_, crsr_ and grok_ API keys for a session.
- Source: https://raw.githubusercontent.com/cursor/terraform-provider-cursor/main/README.md
- Source type: community-repo
- Date seen: 2026-12-06
- Quote: "Raw `key_`, `crsr_`, and `grok_` API keys are exchanged for a session token automatically."
- So what: Repo: https://github.com/cursor/terraform-provider-cursor. A personal grok_ user key may work with the default scope 'user' (the registry docs list scope 'user' as the default; we didn't open them this run). That would let a box script create the label Automation with no browser (C-007-43, Ken provides the key).

## Questions I couldn't answer
- Q9 (#107): no public Bot-bootstrap file found beyond Hold2LLC. No X result this run showed one.
- Q13 (samwise #93): not in any of this run's X or web results. Still open.
- A Reddit r/github thread on hours-late crons (https://www.reddit.com/r/github/comments/1wtqo56/github_actions_scheduled_workflows_delayed_by/) came up in WebSearch, but curl got back only a JS shell page (HTTP 200, no post text), so it is not used as a finding.
