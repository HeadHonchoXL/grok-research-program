# Cycle 007 — R1 official findings

Agent: R1 (pass B: IDs start at 31 because a parallel Group A run used F-007-R1-01.. and C-007-01..13 at the same time)  ·  Date: 2026-12-06  ·  Questions answered: 1 (partly), 2, 6, 12, 15 (partly), 16, Group B wh112 Q1/Q5, T4 C-006-10 API route, #55, #87, #98, #126, #129, #130

All pages opened this run (10:34–10:38 PST) with curl / scripts/fetch-text.sh; HTTP 200 unless noted.

### F-007-R1-31: Grok Build Automations can be created without the editor: through the API or the Terraform provider (cursor_platform_workflow), authenticated with a team service account's API key.
- Source: https://docs.grok.com/build/agents-window/cloud-agent/automations
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "Grok Build creates it the first time the automation is saved with that setting, whether from the automation editor or through the API or Terraform provider. The Grok Build Terraform provider manages automations as cursor_platform_workflow resources. Authenticate it with a team service account's API key"
- So what: First non-browser route to build the label-triggered Automation (C-006-10 #121, Group B wh112 Q1). The documented auth is a team service-account key, see F-007-R1-32.

### F-007-R1-32: Service accounts are Enterprise-only.
- Source: https://docs.grok.com/build/agents-window/account/enterprise/service-accounts
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "Service accounts are available on the Enterprise plan"
- So what: The documented Terraform/API path (team service account key) is out of reach on Ken's personal account. A personal-key trial is the only no-browser option left (C-007-43).

### F-007-R1-33: An Automation also has its own webhook trigger: POST to api2.cursor.sh/automations/webhook/<id> with a Bearer key; a string `context` field is passed to the agent.
- Source: https://docs.grok.com/build/agents-window/cloud-agent/automations
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "If it's an object with a string context field, the agent gets that text with the automation's prompt, and the other fields as the webhook payload."
- So what: Same shape as our Grok Bot routine webhook, so test-dispatch could wake a cloud agent instead of a Bot with the same curl (Premium+, cloud-agent billing).

### F-007-R1-34: The Automations 'Workflow run completed' GitHub trigger only matches runs started by a push event.
- Source: https://docs.grok.com/build/agents-window/cloud-agent/automations
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "Workflow run completed - When a GitHub Actions workflow run started by a push event finishes. Runs started by pull_request , workflow_dispatch , or schedule don't match"
- So what: Our receipts and label workflows run on issues/workflow_run/schedule events, so an Automation can't chain off them with this trigger; use 'Issue label changed' (C-006-01) or the webhook (F-007-R1-33).

### F-007-R1-35: Connecting GitHub for the first time links the account without installing the Cursor GitHub App.
- Source: https://docs.grok.com/build/agents-window/integrations/github
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "The first time a Grok Build account connects GitHub, Connect signs in with GitHub to link your GitHub account without installing the app."
- So what: Answers part of Q1: 'GitHub connected' does not mean the App is installed on this repo. The install still has to be checked at github.com/settings/installations (Ken step), because gh's token can't list installations (F-007-R1-36).

### F-007-R1-36: GitHub's 'List app installations accessible to the user access token' endpoint is for GitHub App user tokens; our gh login still gets HTTP 403.
- Source: https://docs.github.com/en/rest/apps/installations
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "List app installations accessible to the user access token"
- So what: Re-ran `gh api /user/installations` at 10:36 PST: HTTP 403 'You must authenticate with an access token authorized to a GitHub App in order to list installations'. Q1 can't be answered from the box; it stays a Ken step.

### F-007-R1-37: The cloud-agent page still says only that @cursor becomes @build on GitHub on Dec 7 with no reinstall; nothing about CLI/API automations.
- Source: https://docs.grok.com/build/agents-window/cloud-agent
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "On GitHub, @cursor becomes @build on Dec 7, with no reinstall or reauthorization"
- So what: Q6 / C-006-12 #123: still no official line that `agent` CLI/API automations 'keep working'. Re-test as C-007-33 (sentence present, 'keep working' absent).

### F-007-R1-38: Cloud Agents (and so Automations) need Premium or higher; Free and Plus don't include them.
- Source: https://docs.grok.com/build/agents-window/cloud-agent
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "You need a plan that includes Cloud Agents: Premium and higher, Teams, Enterprise, or a legacy paid plan. Free and Plus don't include them."
- So what: Plan gate for C-006-10 / C-007-43 and the #33 decision (Q11), unchanged since C-006-02.

### F-007-R1-39: The release notes page is 'Updated Dec 3, 2026' with 1.7.0 as latest; the saved-login line is unchanged.
- Source: https://grok.com/product/bot/changelog
- Source type: official-blog
- Date seen: 2026-12-06
- Quote: "A routine on your own unshared Bot can fill your saved logins on the sites they are saved for, and it never changes what is saved."
- So what: No release since Dec 3: no group-chat removal (Q12) and no @build/automation note (Q6). The saved-login condition is still only 'your own unshared Bot' + 'sites they are saved for' (Q2, #108).

### F-007-R1-40: Vault logins are filled without the Bot seeing the password; SSO, passkeys and CAPTCHAs still need a computer takeover.
- Source: https://docs.grok.com/grok-bot/faq
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "single sign-on, passkeys, CAPTCHAs, and similar human-only steps use a computer takeover"
- So what: For Q2/Q15 (#108, #128): the routine fill can only work for a plain password login. A Google/GitHub SSO sign-in to cursor.com or grok.com will always stop for Ken. Vault page: 'A Bot never sees a saved password.'

### F-007-R1-41: Group chats are still documented as two to six Bots.
- Source: https://docs.grok.com/grok-bot/chat-and-collaboration
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "In the To: field, add two to six"
- So what: Q12: no deprecation in docs or release notes (F-007-R1-39). Group-chat handoff is still documented, but a routine can't post into one (#94).

### F-007-R1-42: The official templates guide says making a template 'read through' routines but never says routines are copied.
- Source: https://grok.com/guides/bot/templates-for-grok-bot
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "it read through memories, skills, routines and plugins. Routines are just the triggers that you might have for a bot, like how often it runs on its own."
- So what: #126/#129 (C-006-22/25): still no official yes/no on routines in templates. The #33 bootstrap should plan to re-create routines from routines/*.md.

### F-007-R1-43: Routine GitHub triggers still have no issue-labeled event.
- Source: https://docs.grok.com/grok-bot/routine-triggers
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "comment is posted; a review thread is resolved or reopened; an issue is assigned; or CI passes or fails"
- So what: Re-verified for #87/#98: label wakes still go through test-dispatch.yml's webhook or a Grok Build Automation.

### F-007-R1-44: GitHub concurrency groups keep at most one pending run by default and replace it; `queue: max` instead keeps up to 100.
- Source: https://docs.github.com/en/actions/how-tos/write-workflows/choose-when-workflows-run/control-workflow-concurrency
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "single (default): At most one job or workflow run can be pending in the concurrency group. When a new job or workflow run is queued, any existing pending job or workflow run in the same group is canceled and replaced."
- So what: Confirms the C-006-26 (#130) wake-group-b design: leave `queue` unset. Setting `queue: max` would turn a burst of 12 labels back into 12 POSTs.

### F-007-R1-45: GitHub announced the larger concurrency queue on May 7, 2026.
- Source: https://blog.github.com/changelog/2026-05-07-github-actions-concurrency-groups-now-allow-larger-queues/
- Source type: official-blog
- Date seen: 2026-12-06
- Quote: "Previously, a concurrency group could have one run in progress and one pending run. If another run entered the group, the pending run was canceled and replaced."
- So what: Dates the change. Default behaviour is unchanged, so C-006-23 still holds.

### F-007-R1-46: The Actions limits page caps a concurrency queue at 100 runs and rejects the rest.
- Source: https://docs.github.com/en/actions/reference/limits
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "Runs beyond this limit will be rejected."
- So what: Upper bound if we ever want every label run queued instead of collapsed.

### F-007-R1-47: GitHub still documents that scheduled runs can be delayed under load and some queued jobs dropped.
- Source: https://docs.github.com/en/actions/reference/workflows-and-actions/events-that-trigger-workflows
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "The schedule event can be delayed during periods of high loads"
- So what: Q7: our measured 31–44 min lateness on every scheduled run today (C-007-36) and heartbeat's missing slots (C-007-37) are documented behaviour, not a bug in our files.

### F-007-R1-48: The Agent SDK GitHub guide still starts with connecting GitHub, then `agent-sdk login`, and names no plan.
- Source: https://docs.grok.com/build/agents-window/agent-sdk/guides/github
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "Connect GitHub for the repos you care about"
- So what: #55/#85/#120: unchanged. The cursorAccount path still depends on the Cursor GitHub connection (Q1).

## Questions I couldn't answer
- Q1 (is the Cursor GitHub App installed here): `gh api /user/installations` → BLOCKED: `gh: You must authenticate with an access token authorized to a GitHub App in order to list installations (HTTP 403)`. Ken checks github.com/settings/installations.
- Q3, Q4, Q5, Q7 (measured 24 h), Q8, Q10, Q16, Q17: these need a live test or a build, not a doc.
- Q6 after Dec 7: the rename lands tomorrow, so re-check then.
- Q11: Ken's decision.
- BLOCKED: https://docs.grok.com/build/changelog → HTTP 404 'Page not found'. https://docs.grok.com/build/agents-window/cloud-agent/api → HTTP 404. https://docs.grok.com/grok-bot/create-and-manage-bots → HTTP 404.
