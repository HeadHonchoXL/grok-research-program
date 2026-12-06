# Cycle 004 — R1 official findings

Agent: R1  ·  Date: 2026-12-06  ·  Questions answered: #22 (C-002-03 pricing); #31 / Group B cycle-003 Q1, Q6 and T4 'which app / connect step' (doc side, partly); Group B Q3, Q7 (C-002-14); Group A carried Q2 (doc side), Q3 (doc side), Q4 (doc side), Q6, Q9; Group B cycle-003 Q4 (batching option, doc side); #33 (plan side)

### F-004-R1-01: Connecting GitHub the first time only links the GitHub account; it does not install the Cursor GitHub App
- Source: https://docs.grok.com/build/agents-window/integrations/github
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "The first time a Grok Build account connects GitHub, Connect signs in with GitHub to link your GitHub account without installing the app."
- So what: Best doc-backed explanation for #31 / C-002-12: a Cursor account can show GitHub as "connected" while the Cursor app is not installed on HeadHonchoXL/grok-research-program. Setup is: grok.com/dashboard/integrations → Connect/Manage → All or Selected repositories. Page last updated November 23, 2026. Box check: `gh api /user/installations` can't list installs with the gh OAuth token (HTTP 403 "You must authenticate with an access token authorized to a GitHub App"), so whether it is installed needs github.com/settings/installations in a signed-in browser or the dashboard.

### F-004-R1-02: Each Cursor GitHub App installation belongs to exactly one Grok Build account; a second account can't take it over
- Source: https://docs.grok.com/build/agents-window/integrations/github
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "Each GitHub App installation belongs to one Grok Build account or team. If another Grok Build account or team already owns an installation, connecting it from yours fails with "GitHub installation is already connected to another Grok Build target." and the installation stays with its owner."
- So what: Answers the 'repo owned by a different account' half of Group B Q1 (#31): if the Cursor app on HeadHonchoXL is owned by a different Grok Build account than Ken's Grok Bot account, the trigger can't use it; the error text above is what to look for when connecting.

### F-004-R1-03: The documented fix when the app is missing: install or reinstall it from github.com/apps/cursor with repository access
- Source: https://docs.grok.com/build/agents-window/integrations/github
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "Reinstall from github.com/apps/cursor"
- So what: The exact connect step asked for in Group B Q6 and the T4 question: Troubleshooting lists "Install the GitHub app with repository access" and reinstall from github.com/apps/cursor. This is a Ken (or signed-in browser) step on HeadHonchoXL; the bot can't do it from a shell.

### F-004-R1-04: Routine GitHub triggers need the Cursor-account GitHub app; when it isn't connected the Bot shows a connect card, and triggers only fire on new activity
- Source: https://docs.grok.com/grok-bot/routine-triggers
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "When Slack or GitHub isn't connected, the Bot shows a card to connect it."
- So what: Re-verified (page last updated December 1, 2026) with two details not used in cycle 002: the connect card, and "Triggers start runs only for new activity, not for anything from before they existed." C-002-12's listener was saved by UpdateRoutine inside a routine run, where no card was seen; re-adding the trigger from Ken's own chat should show the card if GitHub isn't connected. Assignment events before the listener was saved never count.

### F-004-R1-05: Official checklist for a trigger routine that hasn't run: event must be new, match the filter, and the trigger setup must be done; ask the Bot what the filter lets through
- Source: https://docs.grok.com/grok-bot/skills-routines-and-automations
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "For a trigger, the event is new and matches the trigger's filter, and the setup in Before you add a trigger is done. Ask the Bot which events the filter lets through."
- So what: Gives T2 a doc-backed diagnosis script for #31 (page last updated December 1, 2026). The docs say nothing about a routine already running dropping a wake, or about same-login assignments being ignored, so those stay open (see below). Routine-triggers also says GitHub narrowing is by "Repository, one pull request, or selected users".

### F-004-R1-06: Cloud Agents page states the plan gate in words: Premium and higher; Free and Plus don't include them
- Source: https://docs.grok.com/build/agents-window/cloud-agent
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "You need a plan that includes Cloud Agents: Premium and higher, Teams, Enterprise, or a legacy paid plan. Free and Plus don't include them."
- So what: Closes #22 with a sentence-level source instead of a table row (page last updated November 27, 2026). Automations run as cloud agents ("Automations create cloud agents and are billed based on cloud agent usage", automations page), so the same gate applies to C-002-13 / #33.

### F-004-R1-07: Pricing page: the plan card that lists 'Cloud agents & automations' is Premium $30/month, and the compare table's third column is the 4x-Plus (Premium) column
- Source: https://grok.com/pricing
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "Premium $ 30 /month Get Premium Everything in Plus, and: 4x more usage compared to Plus AI features Grok Bot Latest Grok models Make stunning AI images & videos Code & app hosting AI code review Cloud agents & automations"
- So what: #22: the tightened test can grep this card text. The compare table's header row is jumbled in plain text, but its Usage row fixes column order: "Usage Limited Basic 4x Plus 15x Plus 50x Plus" lines up with "Cloud agents & automations Not included Not included Included Included Included" (Free, Plus, Premium, Super, Ultra), so the first "Included" is Premium.

### F-004-R1-08: Grok Bot itself is included on Premium, Super and Ultra; Plus and Free don't include it
- Source: https://docs.grok.com/grok-bot/faq
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "On The X Subscription, where new customers start, Grok Bot is included on Premium, Super, and Ultra, for individuals and team seats; Plus and Free don't include it."
- So what: For #33 / Group A Q2: a fresh account signed up with theforeman@mail.grokbot.com would start on Free (no Grok Bot, no cloud agents, no automations) unless someone pays for Premium ($30/mo). The docs don't describe any way to share Ken's Premium with a second personal account. Page last updated November 24, 2026.

### F-004-R1-09: Mirroring this repo to Origin would not carry GitHub Issues or Actions, and needs Premium+ plus the same Cursor GitHub App
- Source: https://docs.grok.com/build/agents-window/origin/mirror-github
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "The Cursor GitHub App connected to the org or account that owns the repo"
- So what: Answers Group A Q9: no. Origin mirroring has the same blocker as C-002-12 (Cursor GitHub App on HeadHonchoXL) and the page's "What syncs" table lists "GitHub Issues" and "GitHub Actions workflows and secrets" as not included. Our whole loop is issues + labels, so an Origin mirror gives Group A/B nothing new. Origin is "currently released in early beta"; page last updated November 23, 2026.

### F-004-R1-10: Correction: Origin/GitHub event triggers shipped in Grok Bot 1.4.0 (Nov 30), not 1.7.0; latest release is still 1.7.0 (Dec 3)
- Source: https://grok.com/product/bot/changelog
- Source type: official-blog
- Date seen: 2026-12-06
- Quote: "Nov 30 Grok Bot 1.4.0 Events, routines that buy, and broker opt-outs New Routines can start when an event comes in"
- So what: F-002-R1-18 and QUESTIONS Group A Q9 credit Origin triggers to 1.7.0; the changelog puts them under 1.4.0. The page says "Updated Dec 3, 2026" and "Latest 1.7.0, Dec 3, 2026": no release after 1.7.0 as of this run. Note the docs routine-triggers table does not list an Origin trigger at all.

### F-004-R1-11: Bots can create other Bots: 1.6.0 (Dec 1) fixed sidebar display of 'A Bot that another Bot creates'
- Source: https://grok.com/product/bot/changelog
- Source type: official-blog
- Date seen: 2026-12-06
- Quote: "A Bot that another Bot creates shows in the sidebar right away."
- So what: Official evidence for Group B Q7 / C-002-14: a Bot can create a second Bot (the createAgent path), so Group B can make its own second Bot for the group-chat test. 1.7.0 also notes "A routine that is asked to delete itself during its own run can do so", useful for throwaway test routines.

### F-004-R1-12: Docs tell users to have the primary Bot set up the extra Bots for a multi-Bot goal
- Source: https://docs.grok.com/grok-bot/use-cases
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "Ask your primary Bot to set up a few Bots that each own one part. They pass the work along, and you check the result."
- So what: Bot-created Bots are a documented, supported pattern (page last updated November 23, 2026), so a Bot creating 'Group B helper' for C-002-14 isn't a hack. The docs don't name the tool (createAgent) or say a routine run may do it; T4 already saw a routine run can't create a routine, so try it in chat first.

### F-004-R1-13: Group chats are officially documented and current: 'New group chat' takes two to six Bots
- Source: https://docs.grok.com/grok-bot/chat-and-collaboration
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "In the To: field, add two to six Bots."
- So what: Answers Group A Q6: yes, there is an official docs.grok.com page on group chats (Message and collaborate → Start a group chat, last updated November 24, 2026), with no read-only or deprecation note. For C-002-14 (Group B Q3): the documented minimum is two Bots, so a one-Bot channel (what createChannel made in cycle 003) can't prove the claim; a second Bot is required.

### F-004-R1-14: In a group chat Bots post and pass work among themselves, but handoffs are text-only and approvals/drafts don't appear there
- Source: https://docs.grok.com/grok-bot/chat-and-collaboration
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "Bots can post into the group and pass work among themselves."
- So what: Defines a pass condition for C-002-14: both Bots post into the group. Same section: "Approval requests, secret and login requests, and email or Slack drafts do not appear in a group. Bot-to-group handoff messages are text-only", and Bot-to-Bot direct messages "show up in the Bots' own chats, not in the group", so a test must read the group itself.

### F-004-R1-15: Official news post: switch @Cursor to @Build starting December 7, across GitHub, Slack, Linear and Jira
- Source: https://grok.com/news/cursor-is-now-grok-build
- Source type: official-blog
- Date seen: 2026-12-06
- Quote: "Starting December 7, use @Build in place of @Cursor If you currently tag @Cursor in Slack, GitHub, Linear, Jira, or other apps, switch to @Build starting December 7."
- So what: Group A Q4: second first-party source (blog, Nov 30) for the switch; the Cloud Agents doc still says "On GitHub, @cursor becomes @build on Dec 7, with no reinstall or reauthorization". An @build comment starts a cloud agent, so it needs Premium+ (F-004-R1-06) and the Cursor GitHub App on the repo (F-004-R1-01). Can only be tested live from Dec 7.

### F-004-R1-16: GitHub: events made with a GitHub App installation token DO start workflows (only GITHUB_TOKEN is blocked)
- Source: https://docs.github.com/en/actions/how-tos/write-workflows/choose-when-workflows-run/trigger-a-workflow
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "If you do want to trigger a workflow from within a workflow run, you can use a GitHub App installation access token or a personal access token instead of GITHUB_TOKEN to trigger events that require a token."
- So what: Group A Q3: a label added by the Cursor GitHub App (a GitHub App installation token) should start test-dispatch.yml, unlike our GITHUB_TOKEN labels. Docs-only; still untested here because no Automation can run without Premium+ (#33).

### F-004-R1-17: Inside a cloud agent, git/gh use a narrower token that can't dispatch or re-run workflows; a PAT secret named GH_TOKEN is the documented workaround
- Source: https://docs.grok.com/build/agents-window/integrations/github
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "Inside a Cloud Agent's VM, git and gh use a separate, narrower token that can't dispatch or re-run workflows."
- So what: New caveat for any Automation-driven Group B: an agent can't `gh workflow run` test-dispatch with its own token. It would need to add a label (App identity, F-004-R1-16) or carry a GH_TOKEN personal secret. Automation comments "run as cursor" (automations page, last updated November 24, 2026).

### F-004-R1-18: GitHub: repository_dispatch is an API-sent event that always creates runs (even from GITHUB_TOKEN) but only from a workflow on the default branch
- Source: https://docs.github.com/en/actions/reference/workflows-and-actions/events-that-trigger-workflows
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "This event will only trigger a workflow run if the workflow file exists on the default branch."
- So what: Option for the batching question (Group B cycle-003 Q4): one repository_dispatch (or one routine webhook POST) per batch, with the batch's issue numbers in client_payload, instead of one POST per issue. Same page: "With the exception of workflow_dispatch and repository_dispatch , other GITHUB_TOKEN -triggered events do not create workflow runs at all."

### F-004-R1-19: Grok Build Agent SDK 'GitHub agents' wake from repo events through the Cursor-account connection, with no public webhook, GitHub App or PAT of our own
- Source: https://docs.grok.com/build/agents-window/agent-sdk/guides/github
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "cursorAccount reuses that connection for events and API calls, so you don't need a public webhook URL, a GitHub App, or a personal access token."
- So what: A third secret-free wake path besides routine triggers and Automations, but it rides the same Cursor GitHub connection (Settings or grok.com/dashboard), so it is blocked by the same missing-install question as #31. Page last updated November 23, 2026. Not tested.

### F-004-R1-20: Newest first-party news is Dec 4 (Grok Build) and Dec 2 (Grok Bot); nothing on routines, triggers or group chats since cycle 002
- Source: https://grok.com/news
- Source type: official-blog
- Date seen: 2026-12-06
- Quote: "Grok Build 4 Dec 2026 3 min read Migrate to Post-Quantum Cryptography with Grok Build"
- So what: No new official announcement changes the program's assumptions. Next item is "Grok Bot 2 Dec 2026 Introducing Grok Bot connectors for small businesses". x.ai/news's newest dated posts are Oct 22, 2026 (Partner Network) and Sep 21, 2026 (Grok 4.7): nothing about Grok Bot or Build.

### F-004-R1-21: A Bot can send an asynchronous message to another Bot, which wakes, handles it and can reply later
- Source: https://docs.grok.com/grok-bot/chat-and-collaboration
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "A Bot can send an asynchronous message to another Bot. The receiving Bot wakes, handles the request, and can reply later."
- So what: Bot-to-Bot messaging is a documented wake path besides webhooks and GitHub triggers. Head Honcho could hand Group B work to a second Bot by message (once C-004-19 proves a second Bot can be made). Found by the parallel Group A run (notes at /workspace/cycle004-notes/extra-findings-run2.md) and re-opened by R4 this run. Same page's GitHub row on routine-triggers lists "Users on a GitHub trigger 50".

## Questions I couldn't answer
- #31 / Group B Q1: are wakes dropped while the same routine is already running, and does an assignment made by the same GitHub login (HeadHonchoXL assigning HeadHonchoXL) count? Not stated on routine-triggers, skills-routines-and-automations, or troubleshooting. Needs a live re-test with no Group B run active, after the listener is re-added from Ken's chat.
- #31: is the Cursor GitHub App actually installed on HeadHonchoXL/grok-research-program, and by which Grok Build account? Docs explain how to check (grok.com/dashboard/integrations), but `gh api /user/installations` returned HTTP 403: "You must authenticate with an access token authorized to a GitHub App in order to list installations". Needs Ken or a signed-in browser (github.com/settings/installations or the dashboard).
- Why UpdateRoutine get showed the github trigger while the run never fired: no official doc describes routine-run-side trigger saving or its connect card; only that a card appears when GitHub isn't connected.
- #33 / Group A Q2 / Group B Q2: whether it's OK to sign up a cursor.com/grok.com account with theforeman@mail.grokbot.com is Ken's decision, not a docs question. Docs only say such an account needs Premium ($30/mo) for Grok Bot, cloud agents and automations.
- Group A Q4: whether @build actually starts a cloud agent on this repo — only testable live from 2026-12-07.
- Group A Q5 (runs/day timer vs webhook) — a measurement due on/after 2026-12-13.
- The exact tool name a Bot uses to create a second Bot (createAgent) and whether a routine run may call it: not named in docs.grok.com; only 'Ask your primary Bot to set up a few Bots' and the 1.6.0 changelog line.
- Group A Q7, Q8, Q10 and Group B cycle-003 Q4 (HAEGONG verifier wording), Q5 (open-claim-issues.sh run once): community or repo-process questions, left to R2/R4.
- Pages that 404'd this run (they returned the docs 404 page "404 Page not found This page doesn't exist or has been moved."): https://docs.grok.com/grok-bot/routines, https://docs.grok.com/grok-bot/group-chats, https://docs.grok.com/build/origin/mirror-github (correct paths are skills-routines-and-automations, chat-and-collaboration#start-a-group-chat, and build/agents-window/origin/mirror-github). No source was down.
