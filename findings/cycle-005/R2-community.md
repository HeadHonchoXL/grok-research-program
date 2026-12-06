# Cycle 005 — R2 community findings

Agent: R2  ·  Date: 2026-12-06  ·  Questions answered: Q3 (community side), Q6 (patterns), Q10 (hearsay), Q11 (partly), Q12 (community side), Q8 (anecdote); Group B cycle-004 Q4 (no coalescing found anywhere community-side either)

Searches run with the x connector (search_posts_all, since search_posts_recent isn't available on this shared X access; all start_time 2026-11-15 or later): `"Grok Bot" routine GitHub`, `"Grok Build" automations`, `grok bot webhook routine`, `("Grok Bot" OR "@bot") ("GitHub Actions" OR repository_dispatch OR "gh workflow")`, `samwise (poteto OR "Grok Bot")`; plus `gh search repos "grok bot routine webhook"`. Every X post below came back in those results this run.

### F-005-R2-01: A user runs a Grok Bot webhook routine to clean up disks when space runs low, and calls it hard to set up by hand
- Source: https://x.com/teknofil_dk/status/2129552485085860074
- Source type: x-post
- Date seen: 2026-12-06
- Quote: "My Grok Bot has a webhook routine to clean up old backups, prune logs, prune docker images etc when disk runs low."
- So what: @teknofil_dk, 2026-12-06. Same wake pattern as ours (external event -> webhook routine). The poster adds 'you actually have to ask your bot to set it up for you', which matches how our routines get made. One-line description, no files: a claim, not proof.

### F-005-R2-02: Unraid -> bash -> n8n -> Grok Bot webhook with a 10-second POST timeout so a dead receiver can't hang the sender
- Source: https://x.com/Jyabs7/status/2128952112704897161
- Source type: x-post
- Date seen: 2026-12-06
- Quote: "3. it POSTs that to a webhook on n8n and gives up after 10 seconds, so a dead n8n can't hang Unraid."
- So what: @Jyabs7, 2026-12-04. Shows the push-not-poll pattern with a timeout on the POST, plus a filter hop before the bot's webhook ('the n8n flow filters out the routine normal notices'). A filter hop is another way to cut wake bursts (Q6, #63). Card with the script, URL removed, which I did not see.

### F-005-R2-03: Cloudflare Worker + KV remembers seen headlines and POSTs only new ones to a Grok Bot webhook routine, with a silent first run
- Source: https://x.com/kyleautomates/status/2128821087815299400
- Source type: x-post
- Date seen: 2026-12-06
- Quote: "In your bot, create a routine that triggers on a webhook. It gives you a URL and a key."
- So what: @kyleautomates, 2026-12-04. Dedup-before-wake: the sender keeps state ('It remembers which headlines it has already seen') and the first run is a baseline 'so you don't get flooded'. A batching pattern for #63 done outside Grok Bot. Description only; no repo shown.

### F-005-R2-04: Hype/second-hand: Grok Bot 1.4.0 event triggers are 'about 10% of users first'
- Source: https://x.com/oondjh/status/2129240441220464992
- Source type: x-post
- Date seen: 2026-12-06
- Quote: "Grok Bot 1.4.0 (changelog dated Nov 30, rolling out from Dec 1, about 10% of users first)"
- So what: @oondjh, 2026-12-05. Still the only source for the 10% figure; the official changelog and routine-triggers page I opened this cycle don't say it (F-005-R1-06). Treat as unconfirmed for Q3. Other posters (e.g. @RUTURAJ_ROCks, @mkdbuilds on 2026-12-05/06) describe event triggers as generally live without a rollout caveat.

### F-005-R2-05: A Grok Bot noticed failing GitHub Actions on its own and offered to call Grok Build to fix them
- Source: https://x.com/Saturnych/status/2129169183799951656
- Source type: x-post
- Date seen: 2026-12-06
- Quote: "Grok Bot сам отследил, что у меня GitHub Actions падают, и предложил позвать Grok Build, чтобы тот исправил всё."
- So what: @Saturnych, 2026-12-05 (Russian: 'Grok Bot itself noticed my GitHub Actions failing and offered to bring in Grok Build to fix everything'). One-line report, no transcript. Relevant to the Group A->Build handoff idea; claim to test, not fact.

### F-005-R2-06: A builder uses Grok Bot coding agents on private repos with GitHub Actions CI on self-hosted runners and merges when green
- Source: https://x.com/vBizChain/status/2129074816728572394
- Source type: x-post
- Date seen: 2026-12-06
- Quote: "How I build this: Grok Bot coding agents implement and test in private repos. I review. CI is GitHub Actions on self-hosted runners. I merge when checks are green."
- So what: @vBizChain, 2026-12-05. A human-gated version of our loop (agents write, Actions checks, a person merges). Gives dates (first commit 30 Oct 2026, v0.13.1 3 Dec 2026) but no files here.

### F-005-R2-07: Real-world report: the GitHub Actions workflow token gets roughly 1,000 API requests per hour per repo, and a gate hitting a rate limit should fail red with the reset time
- Source: https://x.com/pyginapithon/status/2128963206203003085
- Source type: x-post
- Date seen: 2026-12-06
- Quote: "The workflow token gets roughly 1,000 API requests per hour per repo—a budget that polling gates burn through fast."
- So what: @pyginapithon, 2026-12-04, a long pipeline post-mortem. Same post: 'hitting a rate limit must fail red with the reset timestamp—because red is how you notice.' Supports failing loudly on a non-200 wake (Q12). The 1,000/hour number is the poster's, not re-checked against GitHub docs this cycle.

### F-005-R2-08: Official Cursor account confirms the Dec 7 @Cursor -> @Build rename for Slack, GitHub, Linear and Jira; CLI/API automations keep running
- Source: https://x.com/CursorHQ/status/2129437338648433080
- Source type: x-post
- Date seen: 2026-12-06
- Quote: "From Dec. 7, teams that start an agent from Slack, GitHub, Linear or Jira must mention Build instead of Cursor."
- So what: @CursorHQ, 2026-12-06. Second source for F-005-R1-10 and the Q7 test tomorrow. It adds 'Command-line and API automations that call the agent keep running.'

### F-005-R2-09: Second-hand: waking a Bot from Claude Code needs a publicly reachable MCP + webhook routine; Bot-to-Bot handoff reportedly takes 'a dozen or so seconds'
- Source: https://x.com/mumu_ai_notes/status/2129444193819042026
- Source type: x-post
- Date seen: 2026-12-06
- Quote: "反过来要 Claude 主动喊醒 Bot，需要公网可达的 MCP + webhook routine（有人用 Tailscale Funnel）。打通后幕僚长 Bot 可以把活分给其他 Bot，回传大约十几秒。"
- So what: @mumu_ai_notes, 2026-12-06, a roundup crediting @its_brill_ (original post not opened). English: 'to make Claude wake the Bot you need a publicly reachable MCP + webhook routine ... the chief-of-staff Bot can hand work to other Bots, the reply comes back in about ten-odd seconds.' Hearsay for Q10's latency; not a measurement.

### F-005-R2-10: A public repo forwards GitHub webhooks to Grok Bot routine webhooks and returns Grok's 200/502 to GitHub so failures show in Recent Deliveries
- Source: https://raw.githubusercontent.com/doitian/github-grok-bot-webhook-forwarder/main/README.md
- Source type: community-repo
- Date seen: 2026-12-06
- Quote: "The worker responds `200` when the Grok webhook accepted the call (Grok Bot returns `200` when it starts a run), `502` on forward failure — so failures are visible in GitHub's "Recent Deliveries" for redelivery."
- So what: doitian/github-grok-bot-webhook-forwarder (Cloudflare Worker, updated 2026-10-17 per gh search; README opened). It surfaces non-200 wakes instead of dropping them, the Q12 fix in another form, and forwards `Authorization: Bearer <grok webhook key>` plus `X-GitHub-Event` / `X-GitHub-Delivery`. It also answers 'is a public webhook URL needed': yes, a Worker, which is what the SDK cursorAccount path avoids (F-005-R1-07). Found with `gh search repos "grok bot routine webhook"`, which also listed lwclark/whoop-webhook-relay, hunvreus/grokbot-discord, DonTranQuiL/grok-bot-ha and deluminor/telegram-routine-bridge (descriptions only; not opened).

### F-005-R2-11: Community clock: GitHub Actions cron ran about 107 times in a month for a '*/5' schedule, so timers are 'a wish more than a promise'
- Source: https://x.com/Ivan_Agustiin/status/2129244409372008467
- Source type: x-post
- Date seen: 2026-12-06
- Quote: "el horario de un cron en github actions es más un deseo que una promesa."
- So what: @Ivan_Agustiin, 2026-12-05 (Spanish; his numbers: '*/5' = 8,640 runs a month, Actions ran it 107 times). Single anecdote, but it supports Q8: don't rely on our 6-hour GitHub timers as a safety net; compare runs/day on timer vs webhook after 2026-12-13 before dropping them.

### F-005-R2-12: poteto's 'samwise' is described as a code-gardener Bot that sets up a cleanup routine and turns recurring mistakes into rules
- Source: https://x.com/SUOHA_AI/status/2129509712144072865
- Source type: x-post
- Date seen: 2026-12-06
- Quote: "帮你建立定期清理 routine，让代码更确定性、可验证，也更省 token。"
- So what: @SUOHA_AI, 2026-12-06 (Chinese: 'helps you set up a regular cleanup routine, making code more deterministic, verifiable and cheaper in tokens'), quoting Lauren Tan's (@poteto) post. @grok replied the same day that samwise works through the GitHub connector on repos that have a remote. Q11: nothing here shows its output on this repo; a trial is needed (no box-testable claim). Note @grok's reply is an AI answer, not a source for how samwise works.

## Questions I couldn't answer
- Q5 (can Head Honcho create a second Bot / a routine create a Bot) — no community post found showing a routine run creating a Bot.
- Group A Q1, Q2, Q4, Q9 (does SDK cursorAccount work from a box) — no community report found; Q9 needs a live try.
- Does any user batch several GitHub events into one Grok Bot wake? Only F-005-R2-02/03 show sender-side filtering/dedup; no shared files for a batch POST.
- Group B cycle-005 Q1/Q2 — not community questions; answered in R4.
