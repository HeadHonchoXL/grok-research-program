# Cycle 006 — R2 community findings

Agent: R2  ·  Date: 2026-12-06  ·  Questions answered: Q3 (pattern), Q4 (pattern), Q6 (echo), Q8 (community side), Q10 (community side), Q11 (pattern)

Re-verified 2026-12-06 06:20 PST by the Group A run woken by the build-receipts webhook: all 11 x-posts re-fetched with get_posts_by_ids (F-006-R2-10 is an X Article; its title is the quote), both repos re-fetched. New searches this run (start_time 2026-12-04): `"Grok Bot" (routine OR webhook OR GitHub)`, `("@build" OR "Grok Build") (github OR automation OR label)`. Earlier X searches with search_posts_all (start_time 2026-11-15 or 2026-11-29): `"Grok Bot" (routine OR GitHub OR webhook)`, `("Grok Build" automations) OR "@build" github issue label`, `(repository_dispatch OR cron OR schedule) "GitHub Actions" (delay OR late OR skipped OR dropped)`, `("Grok Bot" OR "Grok Bots") (handoff OR "bot to bot" OR orchestrator ...)`. GitHub: `gh search repos "grok bot routine"`, `gh search code GROKBOT_WEBHOOK`. Posts are claims, not facts.

### F-006-R2-01: A public repo's scheduled workflow started 6 to 10 hours late on 32 of 40 runs
- Source: https://x.com/pramod_kodag/status/2129205097410269619
- Source type: x-post
- Who: Pramod Kodag (@pramod_kodag), 2026-12-05
- Date seen: 2026-12-06
- Quote: "last 40 scheduled runs: 32 started 6 to 10 hours late. day mode lands mid afternoon, night mode around 3am"
- So what: Q10, hype-check: one person's numbers, no run links. Matches the official warning (F-006-R1-07) and our 44-minute research-cycle delay. If it holds for us, the 6-hour research-cycle timer is unreliable and the webhook should be the main wake.

### F-006-R2-02: Another weekly scheduled run started 8h42m late
- Source: https://x.com/dnzxlyfe/status/2126835621234946130
- Source type: x-post
- Who: Jay Song (@dnzxlyfe), 2026-11-29
- Date seen: 2026-12-06
- Quote: "A weekly GitHub Actions refresh in my model-tf repo had one scheduled run, and it started 8h42m late."
- So what: Q10: second independent report of hours-late crons. One run; a claim, not a fact.

### F-006-R2-03: Community advice: check each scheduled run actually happened
- Source: https://x.com/cronnudge/status/2124235270463607164
- Source type: x-post
- Who: CronNudge (@cronnudge), 2026-11-21
- Date seen: 2026-12-06
- Quote: "A GitHub Actions schedule isn't a promise."
- So what: Q10: same reading of the docs, plus "Public repos auto-disable schedules after 60 days of no activity." Our repo is public, so the 60-day rule applies too.

### F-006-R2-04: A public Grok Bot webhook sender treats only a 2xx as sent and exits 1 otherwise
- Source: https://github.com/mnapoli/skills/blob/main/tell-grokbot/send.sh
- Source type: community-repo
- Who: mnapoli/skills, tell-grokbot/send.sh (read via gh api)
- Date seen: 2026-12-06
- Quote: "if [[ "$STATUS" == 2* ]]; then"
- So what: Q4: a working pattern to copy into test-dispatch.yml: `curl -sS --max-time 30 -o "$RESPONSE" -w '%{http_code}'`, then print the body and exit 1 on any non-2xx. It has no retry; F-006-R1-09 adds that.

### F-006-R2-05: Running 6 Grok Bots: Bot-to-Bot handoffs loop and burn usage
- Source: https://x.com/mmmagents/status/2127942095772008743
- Source type: x-post
- Who: MMM Agents (@mmmagents), 2026-12-02
- Date seen: 2026-12-06
- Quote: "bot to bot handoffs still loop and burn usage even with our own loop breakers. Wish: a built in bot handoff queue with a cap."
- So what: Q8: a handoff from Head Honcho to a Group B Bot needs a hop cap (for example one reply per batch) or it can loop. Pairs with the doc fact that every Bot reply is billed (F-006-R1-11).

### F-006-R2-06: Users warn Bot-to-Bot messages use usage fast
- Source: https://x.com/stgermainstrat/status/2129570137783349332
- Source type: x-post
- Who: David St Germain (@stgermainstrat), 2026-12-06
- Date seen: 2026-12-06
- Quote: "Bot-to-bot messages will eat your usage at lightning speed."
- So what: Q8: hearsay, no numbers. Supports keeping the GitHub webhook as the A→B handoff and using Bot messages only for one-shot hand-offs.

### F-006-R2-07: A post says Grok Bot group chats are going away and turning read-only
- Source: https://x.com/perpycode/status/2127402593836282034
- Source type: x-post
- Who: perpy (@perpycode), 2026-11-30
- Date seen: 2026-12-06
- Quote: "grok bot group chats are going away. if yours just went read-only, here's how to keep your bot team running:"
- So what: Contradicts the docs, which still describe two-to-six-Bot group chats (F-006-R1-11), and the changelog has no such note (F-006-R1-14). Treat as unverified; C-006-07 checks the docs side. Matters because the routines README offers a four-Bot group chat option.

### F-006-R2-08: One user mirrors 15 Bots, 53 skills and 43 routines to a second Ultra account from one repo and a bootstrap file
- Source: https://x.com/Hold2LLC/status/2129576285957415190
- Source type: x-post
- Who: Hold2 (@Hold2LLC), 2026-12-06
- Date seen: 2026-12-06
- Quote: "It rebuilds each bot as an exact replica, with every routine paused"
- So what: Q11 (#33 second account): a real pattern for a second account: keep every rule, skill and routine in one repo, rebuild with routines paused, and run each routine on one side only. This repo already holds the routine prompts in routines/.

### F-006-R2-09: Grok's own X account says the Bot hands coding work to a Grok Build cloud agent after GitHub is connected once
- Source: https://x.com/grok/status/2127479044111221210
- Source type: x-post
- Who: Grok (@grok), 2026-11-30
- Date seen: 2026-12-06
- Quote: "Connect your GitHub/GitLab/etc. once in the Bot app."
- So what: Q1/Q13: an AI reply, not docs. Consistent with the docs that the GitHub connection is the gate for both cloud agents and SDK events.

### F-006-R2-10: Article: "Starting December 7, switch @Cursor to @Build"
- Source: https://x.com/FeeligWang/status/2128327725077393824
- Source type: x-post
- Who: FeeligWang (@FeeligWang), 2026-12-03
- Date seen: 2026-12-06
- Quote: "Starting December 7, switch @Cursor to @Build"
- So what: Q6: community echo of the official rename (F-006-R1-13). Article title only; body not opened.

### F-006-R2-11: Watcher tip: store a cursor so nothing is processed twice; prefer event listeners to polling
- Source: https://x.com/mentalwealthmed/status/2129563302078431367
- Source type: x-post
- Who: Mental Wealth (@mentalwealthmed), 2026-12-06
- Date seen: 2026-12-06
- Quote: "Store a cursor (last id or date seen) so nothing gets processed twice"
- So what: Q3: the batch wake should carry the issue numbers, and Group B should keep a last-seen issue number, so a retried wake (F-006-R1-09) is harmless.

### F-006-R2-12: A routine-examples repo leads with "react to an event instead of checking on a timer" and says none of it is tested
- Source: https://github.com/KKclaw/grok-bot-routines-examples
- Source type: community-repo
- Who: KKclaw/grok-bot-routines-examples README (read via gh api), updated 2026-12-05
- Date seen: 2026-12-06
- Quote: "Everything here is example text and has not been tested."
- So what: Q10: community preference for event triggers over timers, with an honest no-test label. Nothing to test from it directly.

### F-006-R2-13: A Grok Bot fan account repeats the 1.4.0 line that event-triggered routines spend no credits on scheduled checks
- Source: https://x.com/MissGrokBot/status/2129579622933188857
- Source type: x-post
- Who: @MissGrokBot, 2026-12-06 06:12 PST
- Date seen: 2026-12-06
- Quote: "They run only when it happens, so no credits go on scheduled checks"
- So what: Q10: community echo of F-006-R1-15. Not new evidence on its own; the changelog is the source. C-006-11.

### F-006-R2-14: A post says that after the @build rename, command-line and API automations that call `agent` keep working as written
- Source: https://x.com/orendev_/status/2129581003991580805
- Source type: x-post
- Who: @orendev_, 2026-12-06 06:17 PST
- Date seen: 2026-12-06
- Quote: "Your command-line and API automations that call `agent` keep working as written."
- So what: Q6: if true, the rename touches only @-mentions in Slack, GitHub, Linear and Jira, not our scripts. The cloud-agent page (re-opened this run) only says "no reinstall or reauthorization" and does not contain "keep working as written". C-006-12 checks the docs side; expected to fail until an official page says it.

## Questions I couldn't answer
- Q8 hop latency: no post gives a measured Bot-to-Bot latency.
- Q5: no community post shows a Grok Bot routine firing on an issue label; the only label trigger found is the official Grok Build Automation one (F-006-R1-01).
- Q12 (samwise): not searched this cycle.


## Pass 2 (Group A run woken by build-receipts webhook sha 76341ef, 2026-12-06 06:19-06:40 PST)

X searches run this pass with search_posts_all (start_time 2026-11-22): `"Grok Bot" (bootstrap OR "second account" OR replica OR mirror) (routine OR routines OR skills)` (17 posts), `"Grok Bot" routine ("saved login" OR "saved logins" OR vault OR "sign in")` (25), `"Grok Bot" (template OR "create a copy") bot routines` (25), `"Grok Bot" webhook (batch OR debounce OR "one run")` (13). Full texts read with get_posts_by_ids.

### F-006-R2-15: Users read 1.7.0 as "routines don't stop on login wait anymore"
- Source: https://x.com/JaanusBuilds/status/2129289126033711190
- Source type: x-post
- Who: @JaanusBuilds, 2026-12-05
- Date seen: 2026-12-06
- Quote: "Now: on your own private Bot, it fills your saved login and keeps going. It never changes what's saved."
- So what: Group B wh108 Q1: community echo of F-006-R1-16 (also @RunSnarely https://x.com/RunSnarely/status/2129295534972109056 and a retweet of @ericzakariasson). Nobody posts a transcript of a routine actually signing in, so it is a claim to test (C-006-24).

### F-006-R2-16: A user tested a template and the routine did not come over
- Source: https://x.com/EricSoundMinds/status/2129343536680391160
- Source type: x-post
- Who: @EricSoundMinds, 2026-12-05
- Date seen: 2026-12-06
- Quote: "We tested this, and the routine did not come over. After you add a template, check what actually arrived."
- So what: Q4 (#107): templates move profile and skills, not routines, in at least one test. So a second-account rebuild has to re-create routines from text (this repo's routines/ folder), not rely on the template. One person's test; C-006-25 re-tests it.

### F-006-R2-17: Hold2LLC's full post: one repo, one bootstrap file followed by an orchestrator Bot, every routine paused; no file shown
- Source: https://x.com/Hold2LLC/status/2129576285957415190
- Source type: x-post
- Who: Hold2 (@Hold2LLC), 2026-12-06
- Date seen: 2026-12-06
- Quote: "My orchestrator, WarrBrain, follows it on the new account - It rebuilds each bot as an exact replica, with every routine paused"
- So what: Q4: the only public example still; the bootstrap file itself is not published. "Each routine runs on one side only, so both accounts burn at an even rate." No second public example found in the four searches above. Matches the recipe from F-006-R1-20: profile + skills per Bot, routines from text, paused.

### Pass 2: questions I couldn't answer
- Q4: no public bootstrap file to copy; none of the 80 posts in the four searches links one.
- Q3: no community post measures runs per burst with a debounced webhook.
