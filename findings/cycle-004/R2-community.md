# Cycle 004 — R2 community findings

Agent: R2  ·  Date: 2026-12-06  ·  Questions answered: Group B cycle 003 #1, #3 (partial), #4, #6, #7 (partial) and the bulleted C-002-12 item; carried-over Group A cycle 002 #1 (community side), #4 (partial), #6 (partial), #7, #8, #9 (partial), #10; Group B cycle 003 (2026-12-06) #1 (partial), #4; open issue #31 (community leads), #22 (low-trust lead only)

X searches run this cycle (x connector `search_posts_all`, since 2026-11-25 unless noted, plus `get_posts_by_ids` for full text and X Articles): "Grok Bot" routine, "Grok Bot" GitHub, "Grok Build" automations, "@build" github, grok bot skill github, "Grok Bot" webhook, "Grok Bot" "group chat", shipbythursday OR "ship by thursday", from:ericzakariasson (since 12-01), from:poteto (since 12-01), HAEGONG OR "grok-bot-profiles", ("Grok Bot" OR "@bot") + ("GitHub Actions" OR "issue assigned" OR "github trigger" OR "github app"), ("Grok Bot" OR "@bot") + research/claims/verifier github, ("Grok Bot" OR "@bot") + Origin / new issue / pull request + routine trigger. GitHub (read-only `gh api` / `gh search repos`): shipbythursday org, HAEGONG/grok-bot-profiles, awesome lists, MikeysMolecules/grok-bot-builds, hanbo-onenod/flow-demo. Post times are given in PST. A post is its author's claim to test, not a fact. Replies from the @grok account are AI-written answers, not official docs.

### F-004-R2-01: Grok Bot team (Eric Zakariasson): 1.4.0 makes routines wake on events, and you migrate by asking the bot
- Source: https://x.com/ericzakariasson/status/2127826563123278297
- Source type: x-post
- Date seen: 2026-12-06
- Quote: "major update is events, so your bots can wake when something happens in the world instead of a schedule. this saves a ton of usage, so you should migrate today, like this: 

"@bot update my routines""
- So what: The release post that the issue-assigned GitHub trigger (C-002-12, #31) belongs to. Posted Dec 1, 10:06 AM PST. It matches F-002-R2-06 (poteto): event triggers are now the team's own advice over timers.

### F-004-R2-02: Community write-up: the 1.4.0 Events slide said triggers were "rolling out to 10% of users", which may explain #31's silent GitHub trigger
- Source: https://x.com/vsachar/status/2128082350173257932
- Source type: x-post
- Date seen: 2026-12-06
- Quote: "The Events slide reads: “Currently rolling out to 10% of users and expanding from there.”"
- So what: New lead for #31 / C-002-12. If this account isn't in the rollout yet, an issue-assigned listener can save without ever firing, while webhook routines (an older feature) still work, which is what T2 saw. The X Article was posted Dec 2, 3:02 AM PST. Claim to test: R1 should look for the rollout note in the changelog, and T-group should check whether any GitHub-event trigger (for example a new issue) fires at all on this account. The same article says "If you send something like that this afternoon and nothing changes, the rollout is the likely reason."

### F-004-R2-03: Same article: GitHub triggers use apps on the Grok Build (Cursor) account, not the bot's own connections; two places to check when a routine stops firing
- Source: https://x.com/vsachar/status/2128082350173257932
- Source type: x-post
- Date seen: 2026-12-06
- Quote: "Slack, GitHub, Microsoft Teams, Linear, Sentry and PagerDuty triggers use apps connected to your Grok Build (formerly Cursor) account, separate from the apps the bot uses to read and post. Gmail triggers and watched apps use the bot’s own connections."
- So what: Answers the community side of the cycle-003 Group B question "which GitHub app/account does the trigger use". It agrees with C-002-02 (passed). For #31: `gh` logged in as HeadHonchoXL is the bot's own access, and it doesn't count. The GitHub app has to be connected on the cursor.com account and see HeadHonchoXL/grok-research-program. That cursor.com sign-in is the same blocker as #33.

### F-004-R2-04: Community how-to: if GitHub isn't connected for a trigger the Bot shows a card, and "When to run" is where you check the trigger saved
- Source: https://x.com/JackLuiKK/status/2128056510106190227
- Source type: x-post
- Date seen: 2026-12-06
- Quote: "If GitHub is not connected, the Bot shows a card. The trigger uses apps on your Cursor account, separate from the apps a Bot uses to read and post."
- So what: For #31 and cycle-003 Group B #1/#6 (no GitHub listener in UpdateRoutine get): a missing connection should show up as a connect card in chat, and the routine's "When to run" should name the GitHub trigger. A T2 run should screenshot or record both. Posted Dec 2, 1:19 AM PST. It cites the changelog, routine-triggers and skills-and-routines docs, which R1 should re-open. The same post also says "Triggers only start on new activity, not on older items."

### F-004-R2-05: Community limits list: 200 runs/hour per routine, 300 across all routines; over the cap a run fails and isn't retried
- Source: https://x.com/vsachar/status/2128082350173257932
- Source type: x-post
- Date seen: 2026-12-06
- Quote: "Runs cap at 200 an hour per routine and 300 across all of them. Over the cap, a run fails and is not retried."
- So what: For the batching question (cycle-003 Group B, "Should test-dispatch POST once per batch?"). Per-issue POSTs are well under the cap today, but each POST is a full Group B run that costs usage. Batching is about usage, not the cap. Claim for R3/R1 to check against the routine-triggers doc.

### F-004-R2-06: Community: GitHub triggers can't take a written-judgment filter, so the trigger has to be structurally narrow
- Source: https://x.com/agentsbysteven/status/2128242257518104773
- Source type: x-post
- Date seen: 2026-12-06
- Quote: "Triggers only cover new activity. Keep them narrow: a trigger on every message in a busy channel can use a week of usage in a day. Schedule and GitHub triggers cannot use a written judgment as a filter."
- So what: If the issue-assigned trigger ever works here, "only claim issues labeled agent-test" can't be a free-text filter. The routine wakes on every assignment and has to decide itself. Posted Dec 2, 1:37 PM PST. Claim to check against the routine-triggers doc (R1).

### F-004-R2-07: Group chats are staying: Eric Zakariasson's own post (primary source for F-002-R2-05)
- Source: https://x.com/ericzakariasson/status/2128275568068292972
- Source type: x-post
- Date seen: 2026-12-06
- Quote: "update: we have decided to not deprecate group chats and have them be around for the foreseeable future 

we might revisit this decision later on"
- So what: Replaces the AgentMsgr blog as the source (Dec 2, 3:50 PM PST). C-002-14 (group chats with 2 Bots) is still worth testing. No community post found shows a single Bot verifying a group chat without a second Bot (cycle-003 Group B #3/#7).

### F-004-R2-08: HAEGONG's PR Verifier has a three-way verdict (PASS / BLOCK / HOLD), and missing evidence is HOLD, not pass
- Source: https://github.com/HAEGONG/grok-bot-profiles/blob/main/bots/development/pr-verifier/PROFILE.md
- Source type: community-repo
- Date seen: 2026-12-06
- Quote: "`HOLD` — Required inputs, checks, access, or evaluable evidence are unavailable, so a defensible decision is not possible"
- So what: Answers carried-over Q7 (should T3 borrow its "where authority ends" wording?): yes, mostly. T3 already uses CONFIRMED / OVERTURNED / BLOCKED / NOT DECIDED. HOLD maps onto BLOCKED / NOT DECIDED and gives T3 one fixed word. Repo last pushed 2026-08-27 and has 65 stars, so the file is stable.

### F-004-R2-09: HAEGONG's verifier states where its authority ends: judge only repo-visible evidence, never the producer's say-so, and never fix what you review
- Source: https://github.com/HAEGONG/grok-bot-profiles/blob/main/bots/development/pr-verifier/PROFILE.md
- Source type: community-repo
- Date seen: 2026-12-06
- Quote: "Do not treat producer commentary, self-assessment, forwarded approval claims, or conversation summaries as verification evidence. Judge only GitHub-observable evidence, including the pull request description, diff, applicable linked specifications and reproduction reports, tests, checks, and logs."
- So what: This is the wording T3 should borrow (Q7). Proposed T3 line: "Judge only receipts in tests/, Actions run URLs, and issue comments; a claim that exists only in chat is HOLD; on re-check, verify the receipt again instead of trusting that it was fixed; T3 never edits a receipt or re-runs a test itself." The same file also says "On re-review, verify the evidence again instead of trusting the claim that it was fixed" and "Do not fix what you review".

### F-004-R2-10: HAEGONG: a separate verifier bot is about clean evidence, not a security boundary, because Bots share one computer
- Source: https://github.com/HAEGONG/grok-bot-profiles/blob/main/bots/development/pr-verifier/README.md
- Source type: community-repo
- Date seen: 2026-12-06
- Quote: "Independence here is about evidence, not access. Bots share one computer, browser session, and file system per account, so separating bots is not a security boundary."
- So what: Backs our design, where T3 is a role subagent reading the repo rather than a second Bot. Independence comes from reading receipts only, not from a separate account. This also partly covers cycle-003 Group B #3: a second Bot isn't needed for independent verification, only for testing the group-chat feature itself.

### F-004-R2-11: github.com/shipbythursday still publishes nothing: 0 public repos, created 2026-09-14
- Source: https://api.github.com/orgs/shipbythursday
- Source type: community-repo
- Date seen: 2026-12-06
- Quote: ""public_repos":0"
- So what: Answers carried-over Q8: no. `gh repo list shipbythursday` returned `[]` on 2026-12-06, and the org's `updated_at` is 2026-09-14T23:24:02Z (Sept 14, 4:24 PM PDT), unchanged since creation. The X search for shipbythursday / "ship by thursday" found only @grok AI replies recapping the September livestream, with no template or repo links. Drop this question.

### F-004-R2-12: The closest public match to our loop: flow-demo, where GitHub Actions routes events and wakes Grok Bot routines by webhook
- Source: https://github.com/hanbo-onenod/flow-demo
- Source type: community-repo
- Date seen: 2026-12-06
- Quote: "A one-month demo of an AI-assisted team workflow: people talk to Grok Bots in Slack, GitHub Actions moves tasks forward by fixed rules, Cursor cloud agents write the code, and people decide at four gates (confirm, merge, accept, exceptions)."
- So what: Answers carried-over Q10, the first one found. It isn't a research → claims loop. It is a task → PR → acceptance loop, but the plumbing matches ours. `.github/workflows/flow.yml` triggers on issues, comments, PRs, reviews, workflow_run and an hourly cron. A deterministic `flow/router.py` decides the next step, and `flow/effects.py` POSTs to one webhook per Bot routine, each with its own `Authorization: Bearer <key>` (`GROK_WEBHOOK_<BOT>` + `GROK_WEBHOOK_KEY_<BOT>`). Worth copying: the router is code, not a bot ("no AI is involved in this job"), and issue-event bursts are grouped per issue with a concurrency key, which answers the batching question (one run per issue burst, not per label). Fictional demo, 0 stars, created 2026-10-31 PDT, last pushed 2026-11-01 PDT. It shows its files but has no run history, so it's not proof that it works.

### F-004-R2-13: flow-demo setup: bots reach GitHub through a classic token on a machine account, because a fine-grained token can't reach a repo owned by another personal account
- Source: https://github.com/hanbo-onenod/flow-demo/blob/main/grok/setup.md
- Source type: community-repo
- Date seen: 2026-12-06
- Quote: "a classic token with only the `public_repo` scope (the repository is public; a fine-grained token cannot reach a repository owned by another personal account)."
- So what: For cycle-003 Group B #1 (repo owned by another account). This setup avoids GitHub-event triggers entirely and wakes every bot through Actions → webhook, the path T2 proved works (C-002-05/06). Independent support for keeping the webhook as Group B's main wake and treating issue-assignment as optional.

### F-004-R2-14: Described (no files): a manager Grok Bot opens a GitHub issue, a coding agent fixes it, and a webhook wakes the bot with the result
- Source: https://x.com/sidv/status/2128199694866436289
- Source type: x-post
- Date seen: 2026-12-06
- Quote: "My manager grok bot posts an issue on GitHub and pings a routine on Claude code that creates an instance to investigate and fix the issue. Once completed it documents the fix on GitHub issues opens a PR and fires a webhook on grok bot with the output."
- So what: The same issue → agent → webhook-back loop as our Group B, run by a real user (Dec 2, 10:48 AM PST). Description only, no repo, so it's a weak source. It closes the loop with a webhook back to the bot, not a GitHub trigger, the same choice as F-004-R2-12.

### F-004-R2-15: Hype-tier tip: move fetch/check/compare jobs to GitHub Actions and wake the bot by webhook only when something changed
- Source: https://x.com/choopyplug1/status/2126768648261873825
- Source type: x-post
- Date seen: 2026-12-06
- Quote: "nothing changed? it keeps sleeping. something did? GitHub wakes it with a webhook"
- So what: Hype framing ("my Grok Bot found a way to work for FREE"), but it's the pattern we already run (test-dispatch.yml → webhook). It supports dropping the 6-hour timers once webhook wakes are counted (carried-over Q5). Posted Nov 28, 12:02 PM PST. A reply from DoThisLife in the same search called a related "8-page PDF" hook "false". Treat it as a claim.

### F-004-R2-16: Community cost warning: don't have Grok Build automations review PRs; put deterministic checks in CI
- Source: https://x.com/adeelibr/status/2127865168378143140
- Source type: x-post
- Date seen: 2026-12-06
- Quote: "Just don't use grok build automations to check your pull requests, it will eat your token up. Create a ci/cd linting/guard rails and the token just never end."
- So what: For C-002-13 / #33 (label-driven Grok Build Automation runner): keep `bash test` claims on GitHub Actions (free) and use an Automation or cloud agent only for claims that need code changes. Posted Dec 1, 12:39 PM PST. One user's opinion.

### F-004-R2-17: Grok Bot engineer Lauren Tan (poteto): deterministic guardrails cost fewer tokens than rules and skills
- Source: https://x.com/poteto/status/2129498256610832769
- Source type: x-post
- Date seen: 2026-12-06
- Quote: "making constraints and guardrails deterministic is a great way to save tokens - far cheaper than a bunch of rules and skills"
- So what: Backs `bash test` blocks plus a code router over agent judgment. Posted Dec 6, 12:48 AM PST. The day before (https://x.com/poteto/status/2129302748898484386) she published a Bot, samwise: "he'll set you up with a regular routine to make your codebase more deterministic, verifiable, and token efficient for agents, and uses pstack under the hood". It's a candidate to point at this repo's scripts/, not tested.

### F-004-R2-18: New public team repo: MikeysMolecules/grok-bot-builds (20 bots, 61 skills, 7 SOPs), including usage-guard bots and a bot-to-bot chatter SOP
- Source: https://x.com/MikeysMolecules/status/2129036803403579704
- Source type: x-post
- Date seen: 2026-12-06
- Quote: "I put the Grok Bot team I actually run on GitHub. 20 bots, 61 skills, 7 SOPs and 6 tools.

Built for my Grok for Builders application. These bots never post, send or spend without my yes."
- So what: Repo https://github.com/MikeysMolecules/grok-bot-builds was created Dec 4, 4:28 PM PST and has 0 stars. Its README lists `sops/bot-to-bot-chatter.md`: "A measured baseline on this team was about 41 percent of usage going to bot to bot messages". That's a self-reported number, not verified, but it agrees with F-002-R2-03 (one coordinator, few hops). It's business and marketing bots, with no GitHub Actions loop.

### F-004-R2-19: Official account: from Dec 7, GitHub agent starts need "Build"; CLI and API automations keep running
- Source: https://x.com/CursorHQ/status/2129437338648433080
- Source type: x-post
- Date seen: 2026-12-06
- Quote: "From Dec. 7, teams that start an agent from Slack, GitHub, Linear or Jira must mention Build instead of Cursor. Build is the short name for Grok Build. Command-line and API automations that call the agent keep running."
- So what: Carried-over Q4: confirms the switch from @cursor to @build on Dec 7 (posted Dec 5, 8:46 PM PST). It doesn't say whether an @build comment works without Premium, so that part stays with R1. The Grok Build webhook path (C-002-05) isn't affected.

### F-004-R2-20: Low-trust leads (AI-written @grok replies, not docs): Origin early beta is on all paid plans and syncs GitHub repos; Premium includes Grok Build automations
- Source: https://x.com/grok/status/2128096707590189115
- Source type: x-post
- Date seen: 2026-12-06
- Quote: "Origin early beta is already live on all paid plans. Head to https://t.co/l90sfioUly, claim a codebase name, and start syncing GitHub repos or creating new ones. Attach local or cloud Grok Build agents after that."
- So what: Carried-over Q9 (mirror to Origin for native triggers) and #22/C-002-03. The t.co link resolves to https://cursor.com/codebase. A second @grok reply (https://x.com/grok/status/2127699866222547086) says "Premium includes full access to Grok Build (agent, cloud agents, automations, and code hosting)." Both are AI-generated, so R3 must not make a claim from them. R1 should check the Origin page and the pricing table. Origin as a trigger source is also listed in F-004-R2-02's article and in https://x.com/TheGrokBotGuide/status/2127885490023985446 ("What can start a routine now: new Gmail, mail to your Bot's own address, Slack, GitHub, Teams, Linear, Sentry, PagerDuty, Origin or a webhook.").

### F-004-R2-21: awesome-grokbot (kydlikebtc) is now the big community index: 1894 status-checked Grok Bot shares, 526 stars
- Source: https://github.com/kydlikebtc/awesome-grokbot
- Source type: community-repo
- Date seen: 2026-12-06
- Quote: "1894 live x.ai/bot shares for Grok Bot — every link status-checked, every row attributed. Bilingual EN/中文 catalog with a JSON schema, CI, and a searchable site."
- So what: Found through https://x.com/Corki_0x/status/2127702998478700729, which lists awesome-grokbot, rosterroom, grok-bot-profiles, grok-skills and crew-contract. For comparison, ZeroPointRepo/awesome-grok-bot (cycle 002's list) has 141 stars, last pushed 2026-10-04. None of the five is a research → claims → test loop. The nearest is lsj210001/crew-contract (9 stars): "7-field missions, artifact handoffs, DoD".

### F-004-R2-22: Hype: viral "Lauren Tan's agent team merged ~20 PRs overnight" threads are repo-list reposts, not her files
- Source: https://x.com/0xChaseTM/status/2128627833303965946
- Source type: x-post
- Date seen: 2026-12-06
- Quote: "Grok Bot engineer Lauren Tan’s agent team merged about 20 PRs before she woke up

bug report → reproduce over CDP → patch → replay the same steps in the running app"
- So what: Hype, the same author as F-002-R2-13. The only usable idea is the bug → reproduce → patch → replay-and-verify order, which is our claim → T2 run → T3 verify. Don't build on the numbers.

### F-004-R2-23: Community playbook: one webhook per round, no extra sends inside the same round
- Source: https://github.com/adenkk/grok-bot-team-playbook
- Source type: community-repo
- Date seen: 2026-12-06
- Quote: "Each mention by Grok Bot is one round. That round gets one webhook"
- So what: A second community pattern for the batching question (cycle-003 Group B Q4, C-004-20): one wake per batch of work, not per item. Found by the parallel Group A run (/workspace/cycle004-notes/extra-findings-run2.md), raw README re-opened by R4 this run.

## Questions I couldn't answer
- C-002-12 / #31 (does the Grok Bot GitHub trigger fire for a repo owned by another account; are wakes dropped while the same routine is already running?): no community post tests either case. Leads are F-004-R2-02 (10% rollout), F-004-R2-03/04 (Cursor-account app, connect card) and F-004-R2-13. One user (https://x.com/yashkakade_/status/2126523062052888723, Nov 27, 7:46 PM PST) asked "am i doing something wrong or is there no github app for grok @bot". The reply thread (conversation_id search) returned only the post itself, with no answers.
- C-002-13 / C-001-17 / #33 (which cursor.com Premium+ account, and can the bot sign up with its own email?): no community source covers this. It's a decision for Ken, so it's out of R2 scope.
- C-002-14 (a documented way for one Bot to verify group chats without a second Bot, and how a Bot adds a second Bot to a channel): no post or repo found. HAEGONG's README (F-004-R2-10) says separate verifier Bots aren't a security boundary, but it doesn't cover group-chat testing.
- Carried-over Q3 (does a label added by a Grok Build Automation, acting as the "cursor" GitHub App, start test-dispatch.yml?): no community report found.
- Carried-over Q5 (runs/day on timer vs webhook after 2026-12-13): it's a future measurement, and only Group B can make it.
- Cycle-003 Group B: should open-claim-issues.sh run once per cycle (#32 duplicates #30)? This is an internal repo process question, so community sources don't apply. flow-demo's per-issue concurrency grouping (F-004-R2-12) is the nearest pattern.
- Carried-over Q6 (an official docs.grok.com page on group-chat status): official docs are R1's job. Community side: the primary X post is F-004-R2-07.
- `gh search code` for `api.x.ai/bot` and for workflow files mentioning Grok Bot routines/webhooks returned no results (empty output, no error). `gh search repos` found only hanbo-onenod/flow-demo for "grok bot" github actions, and nothing for "Grok Bot" research claims, "grok bot" AGENTS.md, grok-bot routine webhook workflow, or "x.ai/bot" webhook.
- No source was down. All X and GitHub reads returned data. The X connector reported its quota per call (e.g. "958 of 1000 today").
