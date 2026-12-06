# Cycle 008 — R1 official findings

Agent: R1  ·  Date: 2026-12-06  ·  Questions answered: 1, 2 (partly), 3, 6, 7 (partly), 11, 12 and Group B Q2, Q3 (partly). Every page below was opened this run with scripts/fetch-text.sh or curl.

### F-008-R1-60: Cloud-agent page: @cursor becomes @build on Dec 7 with no reinstall, still silent on automations
- Source: https://docs.grok.com/build/agents-window/cloud-agent
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "On GitHub, @cursor becomes @build on Dec 7, with no reinstall or reauthorization"
- So what: The cloud-agent page (Last updated Nov 27, 2026) still says no reinstall for the Dec 7 rename, and still says nothing about automations. Q3: no new official page; the rename itself is tomorrow. If the GitHub App is installed (Q2) @build should work from Dec 7 without Ken doing anything.

### F-008-R1-61: grok.com post: CLI and API automations calling agent keep working as written
- Source: https://grok.com/news/cursor-is-now-grok-build
- Source type: official-blog
- Date seen: 2026-12-06
- Quote: "Command-line and API automations calling agent will keep working as written."
- So what: Re-read the grok.com post this cycle: it is the only official line on CLI/API automations after the rename (C-007-01 / #133 PASS). The docs pages still lack it (C-007-33 / #142). Q3.

### F-008-R1-62: Automations page names only a team service-account key for the Terraform/API route
- Source: https://docs.grok.com/build/agents-window/cloud-agent/automations
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "Authenticate it with a team service account's API key (the provider's token , or the CURSOR_TOKEN environment variable) and leave team_id unset."
- So what: The Automations page (Last updated Nov 24, 2026) names only a team service account key for Terraform. Service accounts are Enterprise-only (F-008-R1-71), so this page alone says the route is Enterprise. Q1.

### F-008-R1-63: API-keys page: a service-account key has no automations permission (contradicts the Automations page)
- Source: https://docs.grok.com/build/agents-window/security/api-keys
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "Service account Team permission areas, except automations."
- So what: NEW and contradicts the Automations page: the API-keys page (Last updated Dec 2, 2026) says a service-account key has every team permission area except automations, so a service-account key cannot manage automations. Q1: the Terraform route probably needs a team or personal key, not a service-account key.

### F-008-R1-64: API-keys page: a team key can carry an automations permission, no Enterprise stated
- Source: https://docs.grok.com/build/agents-window/security/api-keys
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "Members, member sign-ins, usage and spend, groups, analytics, audit logs, settings, repositories, Bugbot, security findings, automations, Cloud Agents, and Grok Bot."
- So what: A TEAM key (team admins create it, no Enterprise needed on this page) can carry an automations permission. So team-admin key + `scope = "team"` is a non-Enterprise candidate, if Ken is a team admin. Q1.

### F-008-R1-65: API-keys page: a personal key lists only Run agents and CLI/SDK sign-in
- Source: https://docs.grok.com/build/agents-window/security/api-keys
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "Run agents. Sign in to the Cursor CLI and SDK."
- So what: A PERSONAL key lists only these two permission areas, no automations. Whether a personal grok_ key can still create a `scope = "user"` automation through the provider is not stated anywhere official, so C-007-43 (#159) stays a live test. Q1.

### F-008-R1-66: Terraform provider README: raw grok_ keys are exchanged for a session token
- Source: https://raw.githubusercontent.com/cursor/terraform-provider-cursor/main/README.md
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "Raw `key_`, `crsr_`, and `grok_` API keys are exchanged for a session token automatically."
- So what: Provider README (main branch): the provider takes a raw grok_ key through CURSOR_TOKEN. Q1.

### F-008-R1-67: Provider release v0.9.1 (25 Nov) added the grok_ key exchange
- Source: https://github.com/cursor/terraform-provider-cursor/releases
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "Exchange grok_ API keys for session tokens by @vasuman in #24"
- So what: The grok_ key exchange shipped in provider v0.9.1 (GitHub release 25 Nov 2026).

### F-008-R1-68: Terraform Registry lists 0.8.0 as latest, older than the v0.9.1 grok_ exchange
- Source: https://registry.terraform.io/v1/providers/cursor/cursor
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: ""version":"0.8.0""
- So what: Terraform Registry API (the registry web page is JavaScript-only and shows no text to curl) lists 0.8.0, published 2026-10-08, as latest, with no 0.9.x. So `terraform init` from the registry may install a provider that predates the grok_ exchange (v0.9.1). Q1: pin and check the version, or use a team/`key_` token.

### F-008-R1-69: Provider has a git_label trigger covering issue labels, so the label Automation is expressible in Terraform
- Source: https://raw.githubusercontent.com/cursor/terraform-provider-cursor/main/docs/resources/platform_workflow.md
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "Trigger when a label is added to or removed from a GitHub pull request or issue."
- So what: The provider docs (docs/resources/platform_workflow.md) have a `git_label` trigger with `issues`, `label_name` and `on_added`, so the C-006-10 "needs-test label added" automation can be written as Terraform. Q1.

### F-008-R1-70: Provider scope defaults to "user" (private to the owner)
- Source: https://raw.githubusercontent.com/cursor/terraform-provider-cursor/main/docs/resources/platform_workflow.md
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "Defaults to "user" when unset"
- So what: `scope` defaults to "user" (private to owner). A personal-key apply therefore needs no team. Q1.

### F-008-R1-71: Service accounts are still Enterprise-only
- Source: https://docs.grok.com/build/agents-window/account/enterprise/service-accounts
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "Service accounts are available on the Enterprise plan"
- So what: Re-read (Last updated Nov 27, 2026): service accounts are still Enterprise-only (C-007-31 / #138 still holds). Q1.

### F-008-R1-72: Connecting GitHub links the account without installing the Cursor App
- Source: https://docs.grok.com/build/agents-window/integrations/github
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "Connect signs in with GitHub to link your GitHub account without installing the app."
- So what: Connecting GitHub does not install the Cursor App. No official page can say whether the App is installed on this repo; only github.com/settings/installations can. Q2 (also Group B Q3).

### F-008-R1-73: Bots page: Duplicate carries routines
- Source: https://docs.grok.com/grok-bot/bots
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "The copy carries the profile, settings, enabled skills, routines, and avatar, but not conversation history, learned memory, or attachments"
- So what: The Bots page (Last updated Nov 23, 2026) says Duplicate carries routines. Q12 / #126.

### F-008-R1-74: Bots page: a public template link exposes routines
- Source: https://docs.grok.com/grok-bot/bots
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "exposes the Bot's shared configuration: its identity, description, skills, and routines."
- So what: The same page says a public template link exposes the Bot's routines, so a template link likely brings routines. Q12 / #126, #129.

### F-008-R1-75: Templates guide lists no routines (disagrees with the Bots page)
- Source: https://grok.com/guides/bot/templates-for-grok-bot
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "When you create a template, you create a copy of the bot’s instructions, relevant memories and skills, and specific plugins."
- So what: The older templates guide lists no routines, so the two official pages disagree (the Bots page is newer). Only a live import answers #129. Q12.

### F-008-R1-76: Routine GitHub triggers still lack an issue-labeled event
- Source: https://docs.grok.com/grok-bot/routine-triggers
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "an issue is assigned; or CI passes or fails"
- So what: Routine GitHub triggers (Last updated Dec 1, 2026) still have no "issue labeled" event and no issue-comment event for plain issues (#87, #98).

### F-008-R1-77: Automations have an Issue label changed trigger and an Issue comment trigger
- Source: https://docs.grok.com/build/agents-window/cloud-agent/automations
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "Issue label changed - When a label is added to or removed from a non-PR issue."
- So what: Grok Build Automations do have the issue-label trigger (and "Issue comment - When a comment is made on a non-PR issue."), which Grok Bot routines lack. This is the route C-006-10 (#121) wants.

### F-008-R1-78: GitHub docs: schedule events can be delayed and queued jobs dropped
- Source: https://docs.github.com/en/actions/reference/workflows-and-actions/events-that-trigger-workflows
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "The schedule event can be delayed during periods of high loads of GitHub Actions workflow runs."
- So what: GitHub documents the lateness and that queued jobs "may be dropped" (C-007-36/37, #117). Timers are a backstop only (Q11).

### F-008-R1-79: Changelog 1.7.0 (Dec 3): routines can fill saved logins on an unshared Bot
- Source: https://grok.com/product/bot/changelog
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "A routine on your own unshared Bot can fill your saved logins on the sites they are saved for, and it never changes what is saved."
- So what: Changelog (Updated Dec 3, 2026, latest 1.7.0): no release since, so Q6/#108/#128 is unchanged: needs a password login saved in Vault.

### F-008-R1-80: MLH event page confirms Open Source Week dates but carries no X Premium terms
- Source: https://events.mlh.com/events/15199-global-hack-week-open-source-week
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "Friday December 4, 2026 10:00AM to Dec 10, 1:00PM EST"
- So what: MLH's own event page confirms Global Hack Week: Open Source Week and the Dec 10 1 PM ET end. It shows no X Premium terms and no 30-day account rule (the "Who can attend?" block lists only age and role groups). Q7 / #160: MLH's own claim terms could not be reached (see Questions I couldn't answer).

### F-008-R1-81: Pricing page: Grok Bot and Automations start at the $30 Premium tier
- Source: https://grok.com/pricing
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "Premium $ 30 /month Get Premium Everything in Plus, and: 4x more usage compared to Plus AI features Grok Bot"
- So what: Pricing page: Grok Bot starts at the $30 Premium tier, and Premium lists "Cloud agents & automations", so the promo month (X Premium) is what unlocks Grok Bot and Automations on a second account. Q7, Q15.

## Questions I couldn't answer
- Q2 / Group B Q3 (is the Cursor GitHub App installed on this repo?): no official page can say; `gh api /user/installations` is HTTP 403. Ken: github.com/settings/installations.
- Q7 / Group B Q2 (MLH or SpaceXAI's own X Premium eligibility terms): the MLH event page (F-008-R1-80) has no terms, and the swag-challenge page https://www.mlh.com/events/global-hack-week-open-source-week-1e/challenges/01a2184c-e4d5-5197-d438-9b1dc93704ef returned "Page Not Found / This page does not exist" to curl, and https://mlh.link/spacexsi returned no text. The 30-day GitHub/MLH rule appears only on third-party pages and in @grok replies (see R2). No X/SpaceXAI terms page for the promo was found.
- Q3 second half (does an @build comment start a cloud agent here?): it is Dec 7 tomorrow; no release note exists yet. Needs a live test on or after Dec 7.
- Q6 (does a saved password login clear the sign-in stall): live test only.
- Q1 (does the personal-key `terraform apply` work): live test only; the docs conflict (F-008-R1-62/63).
- Q8, Q9, Q10, Q13, Q15 are program/builder/Ken items, not answerable from official pages.
- Not opened: docs.grok.com/build/changelog (404 on Dec 6 per role file, not retried), https://registry.terraform.io/providers/cursor/cursor/latest/docs (JavaScript-only shell, 79 chars of text; I used the provider repo's raw docs and the registry's v1 API instead), x.ai/bot/guides content was fetched but not cited.
