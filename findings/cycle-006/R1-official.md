# Cycle 006 — R1 official findings

Agent: R1  ·  Date: 2026-12-06  ·  Re-verified 2026-12-06 06:20-06:21 PST by the Group A run woken by the build-receipts webhook: every R1 quote re-found with scripts/fetch-text.sh. Questions answered: Q2 (plan, doc side), Q3 (doc side), Q4 (doc side), Q5 (doc side: label trigger exists on Grok Build, not Grok Bot), Q6 (doc side), Q7 (no doc answer), Q8 (cost side), Q10 (doc side + measurement); Q1 re-checked (still BLOCKED)

All sources opened this run with scripts/fetch-text.sh on 2026-12-06 between 06:10 and 06:20 PST.

### F-006-R1-01: Grok Build Automations have a native GitHub "Issue label changed" trigger, unlike Grok Bot routines
- Source: https://docs.grok.com/build/agents-window/cloud-agent/automations
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "Issue label changed - When a label is added to or removed from a non-PR issue."
- So what: The first documented first-party trigger that fires on an issue label. It is a Grok Build Automation (a cloud agent), not a Grok Bot routine, so it is a candidate replacement for the label → webhook bridge in test-dispatch.yml (Q5, #63). Page last updated November 24, 2026. Needs the GitHub connection (Q1) and a plan with cloud agents (F-006-R1-04). Claims C-006-01, C-006-10.

### F-006-R1-02: Automations are billed as cloud-agent usage
- Source: https://docs.grok.com/build/agents-window/cloud-agent/automations
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "Automations create cloud agents and are billed based on cloud agent usage."
- So what: A label-triggered automation costs cloud-agent usage per label event, so a burst of 11 labels is 11 cloud-agent runs unless batched (same problem as #63). C-006-02.

### F-006-R1-03: Automations also have a private webhook trigger
- Source: https://docs.grok.com/build/agents-window/cloud-agent/automations
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "Webhook triggers create a private HTTP endpoint for your automation. POST to the endpoint to start a run."
- So what: A second webhook target besides the Grok Bot routine webhook. Group B could be a Build automation woken by the same curl, if Ken has the plan (Q11, Q13).

### F-006-R1-04: Cloud agents need Premium or higher; the Premium plan lists "Cloud agents & automations"
- Source: https://docs.grok.com/build/agents-window/cloud-agent
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "You need a plan that includes Cloud Agents: Premium and higher, Teams, Enterprise, or a legacy paid plan. Free and Plus don't include them."
- So what: Pricing page (https://grok.com/pricing, opened this run) shows Premium $30/month with "Cloud agents & automations". So C-006-10 and the @build test (Q6) both need Premium on the account that owns the GitHub connection. Answers the plan half of Q2 for cloud agents; the SDK page itself still names no plan (F-006-R1-05).

### F-006-R1-05: The Agent SDK GitHub channel needs no public URL, GitHub App or PAT, and the guide still names no plan
- Source: https://docs.grok.com/build/agents-window/agent-sdk/guides/github
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "cursorAccount reuses that connection for events and API calls, so you don't need a public webhook URL, a GitHub App, or a personal access token."
- So what: Q2 / #55: the CLI shape is `agent-sdk serve --dir . --cursor-events --repo <owner/repo>`, and every repo in one channel must share one owner. Searched the page for "Premium" and "plan": not present. Still starts with the dashboard GitHub connection, so Q1 blocks it. C-006-09.

### F-006-R1-06: Grok Bot routine GitHub triggers still have no issue-label event
- Source: https://docs.grok.com/grok-bot/routine-triggers
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "an issue is assigned; or CI passes or fails"
- So what: Unchanged since cycle 005 (page last updated December 1, 2026). Together with F-006-R1-01 this says: label events are a Grok Build Automation feature, not a Grok Bot routine feature (Q5).

### F-006-R1-07: GitHub cron schedules can run late and queued jobs can be dropped under load
- Source: https://docs.github.com/en/actions/reference/workflows-and-actions/events-that-trigger-workflows
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "The schedule event can be delayed during periods of high loads of GitHub Actions workflow runs. High load times include the start of every hour. If the load is sufficiently high enough, some queued jobs may be dropped."
- So what: Q10: this repo puts most crons on :00, :15, :30 and :45. Our own measurement (tests/cycle-006/receipts/schedule-delay.txt) found one scheduled run in the repo so far, research-cycle, 44 minutes late; hourly snapshot workflows added at 05:34 and 05:52 PST had not fired a scheduled run by 06:15 PST. C-006-06.

### F-006-R1-08: repository_dispatch carries a client_payload into github.event; event_type is capped at 100 characters
- Source: https://docs.github.com/en/actions/reference/workflows-and-actions/events-that-trigger-workflows
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "Any data that you send through the client_payload parameter will be available in the github.event context in your workflow."
- So what: Q3: a batched wake can send one repository_dispatch whose client_payload lists all issue numbers of a label burst. Also on the page: "The event_type value is limited to 100 characters." C-006-03.

### F-006-R1-09: curl --retry treats 429 and 5xx as transient and backs off from one second
- Source: https://curl.se/docs/manpage.html
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "Transient error means either: a timeout, an FTP 4xx response code or an HTTP 408, 429, 500, 502, 503, 504, 522 or 524 response code. When curl is about to retry a transfer, it first waits one second and then for all forthcoming retries it doubles the waiting time"
- So what: Q4: the silent-drop fix can be one flag set: `curl --fail-with-body --retry 2 --retry-delay 60` retries a 429 and makes the step fail on a final non-2xx. Box-tested in C-006-04.

### F-006-R1-10: --fail-with-body makes curl exit 22 on HTTP 400+ and keep the body
- Source: https://curl.se/docs/manpage.html
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "Return an error on server errors where the HTTP response code is 400 or greater)."
- So what: Q4: lets test-dispatch print the routine's error text (for example the rate-limit message) and still fail the step. C-006-04.

### F-006-R1-11: Bot-to-Bot messages are documented and every reply between Bots counts toward usage
- Source: https://docs.grok.com/grok-bot/chat-and-collaboration
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "Every Bot reply counts toward your usage, including replies in a group and messages between Bots, so fewer Bots in a group means fewer replies."
- So what: Q8: the cost of a hop is at least one billed Bot reply per hop; the page gives no latency figure. Same page still says "add two to six Bots" for group chats (page last updated November 24, 2026), which matters for F-006-R2-07. C-006-07, C-006-08.

### F-006-R1-12: A routine is created by asking the owning Bot in chat; nothing says a routine run can create one
- Source: https://docs.grok.com/grok-bot/skills-routines-and-automations
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "Create a routine Ask the Bot that should own the recurring job"
- So what: Q7: the documented way to make a routine is a chat request to the Bot. I found no sentence on whether a routine run (no person present) can create a Bot, a routine, or post to a group chat. Still a live test.

### F-006-R1-13: On GitHub, @cursor becomes @build on Dec 7, per the cloud-agent page
- Source: https://docs.grok.com/build/agents-window/cloud-agent
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "On GitHub, @cursor becomes @build on Dec 7, with no reinstall or reauthorization"
- So what: Q6: still on the page today; the GitHub integration page (https://docs.grok.com/build/agents-window/integrations/github, last updated November 23, 2026) has no "@build" text. Test from Dec 7 (C-004-22).

### F-006-R1-14: The latest Grok Bot release is still 1.7.0 (Dec 3); its notes are about the routine dialog, not triggers
- Source: https://grok.com/product/bot/changelog
- Source type: official-blog
- Date seen: 2026-12-06
- Quote: "A routine opens in a dialog titled with the routine's name, with Active or Paused under it. Its footer has Delete, then Pause or Resume, then Edit."
- So what: No release since Dec 3 changes routine triggers, so Q5 and Q7 have no new official answer. Searched the changelog for "group chat": no hits, so there is no official note that group chats are going away (F-006-R2-07).

### F-006-R1-15: The 1.4.0 changelog says event-triggered routines use no credits on scheduled checks, and lists Sentry among trigger sources
- Source: https://grok.com/product/bot/changelog
- Source type: official-blog
- Date seen: 2026-12-06
- Quote: "Routines with event-based triggers only run when their event happens, so they don't use credits on scheduled checks."
- So what: Q10: official backing for dropping timer wakes in favour of webhook/event wakes; a timer run that finds nothing still costs a run. The routine-triggers page (https://docs.grok.com/grok-bot/routine-triggers, last updated December 1, 2026, re-opened this run) lists Sentry: "An issue is created, resolved, assigned, archived, unresolved, or changed". Re-verified 2026-12-06 06:21 PST by the routine run woken by the build-receipts webhook. C-006-11.

## Questions I couldn't answer
- Q1 (is the Cursor GitHub App installed here): `gh api /user/installations` still returns HTTP 403 "You must authenticate with an access token authorized to a GitHub App in order to list installations" (re-run 06:16 PST). Ken step.
- Q7 (can a routine run create a Bot/routine or post to a group chat): no official page says. Live test only.
- Q9, Q11, Q13: builder or Ken decisions, not doc questions.
- Q12 (samwise): not researched this cycle.


## Pass 2 (Group A run woken by build-receipts webhook sha 76341ef, 2026-12-06 06:19-06:40 PST): Group B wh108 questions B1, B3, B4

All sources below opened this run with scripts/fetch-text.sh between 06:20 and 06:30 PST.

### F-006-R1-16: 1.7.0 lets a routine on your own unshared Bot fill saved logins, without changing them
- Source: https://grok.com/product/bot/changelog
- Source type: official-blog
- Date seen: 2026-12-06
- Quote: "A routine on your own unshared Bot can fill your saved logins on the sites they are saved for, and it never changes what is saved."
- So what: Group B wh108 Q1: yes on the doc side, with three limits in the sentence: (a) the Bot must be your own and unshared (1.6.0 also says "A routine on a personal Bot that is shared with a team turns off"), (b) the login must already be saved in Vault, (c) only on the site it is saved for. It does not say a routine can take a new secret. C-006-20, C-006-24.

### F-006-R1-17: Vault order is Vault login, then password manager, then a Secure Form; the Vault page predates 1.7.0
- Source: https://docs.grok.com/grok-bot/vault
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "To sign in, a Bot uses a login saved in Vault first, then a connected password manager such as 1Password , then asks you with a Secure Form."
- So what: Q1: the Vault page is "Last updated: November 23, 2026", before 1.7.0 (Dec 3), and has no word on routines or "unshared". So the changelog line is the only official statement of the routine behaviour. For a routine, the Secure Form fallback means a person must answer (F-006-R1-18). C-006-20.

### F-006-R1-18: A card raised by a routine expires after 30 minutes
- Source: https://docs.grok.com/grok-bot/approvals-security-and-privacy
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "When a routine, an incoming message, or other background work raised the card, it expires after 30 minutes."
- So what: Q1: this is why a routine run's own instructions still say secure form filling "needs the user in the chat": a new password or a missing Vault entry goes through a Secure Form/card, which a routine can raise but which dies in 30 minutes with nobody there. Both statements are current; they cover different cases (saved Vault login = fills alone on 1.7.0; anything not saved = needs Ken). Page last updated November 24, 2026. C-006-21.

### F-006-R1-19: Duplicate copies a Bot's routines inside your own account; a public template link "exposes" routines
- Source: https://docs.grok.com/grok-bot/bots
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "The copy carries the profile, settings, enabled skills, routines, and avatar, but not conversation history, learned memory, or attachments"
- So what: Group B wh108 Q4 (#107): Duplicate is same-account only (it is listed under iPhone). The same page says "A public link can be opened by anyone who has it and exposes the Bot's shared configuration: its identity, description, skills, and routines." Exposing is not the same as installing (see F-006-R2-16). Page last updated November 23, 2026. C-006-22.

### F-006-R1-20: The official templates guide lists instructions, relevant memories, skills and plugins; no secrets
- Source: https://grok.com/guides/bot/templates-for-grok-bot
- Source type: official-blog
- Date seen: 2026-12-06
- Quote: "When you create a template, you create a copy of the bot’s instructions, relevant memories and skills, and specific plugins."
- So what: Q4: a template carries the profile text and skills but not the computer, files, logins, MCP servers or scripts ("sensitive information like custom code and scripts are not included in the template"). The guide also says the Bot "read through memories, skills, routines and plugins" while building it, but its list of what is copied leaves routines out. So the smallest second-account bootstrap is: one template link per Bot (profile + skills) plus this repo's routines/ folder pasted into each Bot's chat, paused. C-006-22, C-006-25.

### F-006-R1-21: A GitHub concurrency group keeps one running and one pending run, and a newer run replaces the pending one
- Source: https://docs.github.com/en/actions/how-tos/write-workflows/choose-when-workflows-run/control-workflow-concurrency
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "When a new job or workflow run is queued, any existing pending job or workflow run in the same group is canceled and replaced."
- So what: Group B wh108 Q3: the exact test-dispatch change for a batch wake. Take the webhook curl out of test-dispatch.yml and put it in a new wake-group-b.yml on `workflow_run: workflows: [test-dispatch], types: [completed]` with `concurrency: { group: wake-group-b }`. The job sleeps 120 s, lists every claim issue labeled in the burst (`gh issue list --label claim --search "updated:>=<now-10m>"`), and sends one POST whose body has `"issues":[...]`. A burst of 12 labels then gives one running wake plus at most one pending (the rest are canceled), so 1-2 Group B runs instead of 12. C-006-23, C-006-26.

### F-006-R1-22: workflow_run cannot chain more than three levels
- Source: https://docs.github.com/en/actions/reference/workflows-and-actions/events-that-trigger-workflows
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "You can't use workflow_run to chain together more than three levels of workflows."
- So what: Q3: test-dispatch (level 1) → wake-group-b (level 2) is within the limit. Do not hang a third and fourth workflow off wake-group-b.

### Pass 2 answers
- B1 (saved logins in routines): F-006-R1-16/17/18. Current rule: a saved Vault login on Ken's own unshared Bot fills without him (1.7.0); a missing login or any new secret needs a Secure Form that expires in 30 min. Unknown from docs: whether Head Honcho counts as "unshared" and whether cursor.com/grok.com sign-in is a plain password form (SSO/passkey "use a computer takeover", per the FAQ). Live test C-006-24.
- B2 (build-ci GH_TOKEN): repo check, not a doc question. `grep -n GH_TOKEN .github/workflows/build-ci.yml` returns nothing on 1a0440c; build-ci still runs `bash tests/cycle-003/run.sh` at line 36. Unbuilt, so C-005-21 (#103) still passes.
- B3 (batch wake): F-006-R1-21/22, design above. Whether it gives exactly one run per burst is a measurement (C-006-26).
- B4 (bootstrap): F-006-R1-19/20, F-006-R2-16/17.
