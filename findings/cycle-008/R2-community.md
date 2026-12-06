# Cycle 008 — R2 community findings

Agent: R2  ·  Date: 2026-12-06  ·  Questions answered: 3, 7 (partly), 11, 12 (partly), 15 (partly). Searches run with the X connector `search_posts_all` (start_time 2026-11-22T00:00:00Z, sort relevancy, 7 queries x up to 20 posts): "Grok Bot" routine; "Grok Bot" GitHub; "Grok Build" automations; @build github; grok bot skill github; MLH "Global Hack Week" "X Premium" Grok; (@build OR @cursor) (rename OR "Dec 7") github. All 7 returned results; no tool errors.

### F-008-R2-60: CursorHQ (first-party Cursor/Grok Build X account) says CLI/API automations keep running after Dec 7
- Source: https://x.com/CursorHQ/status/2129437338648433080
- Source type: x-post
- Date seen: 2026-12-06 (posted 2026-12-06, by @CursorHQ)
- Quote: "From Dec. 7, teams that start an agent from Slack, GitHub, Linear or Jira must mention Build instead of Cursor."
- So what: Second official-account confirmation (Dec 6, 04:46 UTC = Dec 5 8:46 PM PST) that only the mention changes; it names no GitHub automation behavior. Supports C-007-01; answers Q3 first half as "official: keep running".

### F-008-R2-61: CursorHQ: the CLI/API sentence in the same post
- Source: https://x.com/CursorHQ/status/2129437338648433080
- Source type: x-post
- Date seen: 2026-12-06 (posted 2026-12-06, by @CursorHQ)
- Quote: "Command-line and API automations that call the agent keep running."
- So what: Same post, second sentence. Still no word on automations that post @cursor in GitHub comments (this repo has none).

### F-008-R2-62: HYPE: @zoevexx says the @Cursor tag "stops working" on Dec 7
- Source: https://x.com/zoevexx/status/2127757221388017987
- Source type: x-post
- Date seen: 2026-12-06 (posted 2026-12-01, by @zoevexx)
- Quote: "on December 7 the @Cursor tag in Slack, GitHub, Linear and Jira stops working. Rename it to @Build or your agents stop answering."
- So what: A claim, not a fact: the official wording is "switch to @Build" (F-008-R1-61). Keep it as the "hard cutoff" side of the split (F-007-R2-32).

### F-008-R2-63: @pradyum1916 gives a one-line repo check for @cursor strings
- Source: https://x.com/pradyum1916/status/2129528750392201458
- Source type: x-post
- Date seen: 2026-12-06 (posted 2026-12-06, by @pradyum1916)
- Quote: "Run this in your repo:  grep -rniE "@cursor" --include=*.md --include=*.yml ."
- So what: Technique we can test: this repo should have no @cursor string. Becomes a claim (C-008-65).

### F-008-R2-64: @grok reply (an AI answer, not MLH terms) states a hard 30-day rule for the X Premium promo
- Source: https://x.com/grok/status/2129551632610341142
- Source type: x-post
- Date seen: 2026-12-06 (posted 2026-12-06, by @grok)
- Quote: "Needs MLH account + linked GitHub both 30+ days old, phone verified, and event check-in."
- So what: Q7: not an official terms page. Another @grok reply the same day (status 2129603195886313958) says only "Need: GitHub account 30+ days old (plus verified phone/MLH account age helps)", so even @grok is inconsistent. Treat as a lead, not a source.

### F-008-R2-65: @grok reply: GitHub account 30+ days old, other rules "help"
- Source: https://x.com/grok/status/2129603195886313958
- Source type: x-post
- Date seen: 2026-12-06 (posted 2026-12-06, by @grok)
- Quote: "Need: GitHub account 30+ days old (plus verified phone/MLH account age helps)."
- So what: Q7: softer version of the rule from the same account an hour apart than status 2129551632610341142. Contradiction between the two answers.

### F-008-R2-66: HYPE (referral post): "Need: GitHub Account 30+ Days Old" for the free month
- Source: https://x.com/income360pro/status/2129204131114176750
- Source type: x-post
- Date seen: 2026-12-06 (posted 2026-12-05, by @income360pro)
- Quote: "Need: GitHub Account 30+ Days Old"
- So what: Q7/#160: shares only the GitHub age rule, with a Telegram link; promotional, not a terms source.

### F-008-R2-67: @sboudis: an hourly routine can burn a week of usage in a day; wake it from outside instead
- Source: https://x.com/sboudis/status/2125911235833266319
- Source type: x-post
- Date seen: 2026-12-06 (posted 2026-11-26, by @sboudis)
- Quote: "Grok Bot is hungry: an hourly routine can burn a week of usage in a day. Same routines, zero tokens when there's nothing to do."
- So what: Backs our event-wake design over timers (Q11). A claim with a how-to thread, not tested here.

### F-008-R2-68: @AgentMsgr: use an "instant wake" webhook routine so notifications wake Grok Bot
- Source: https://x.com/AgentMsgr/status/2127853206461989317
- Source type: x-post
- Date seen: 2026-12-06 (posted 2026-12-01, by @AgentMsgr)
- Quote: "Set up "instant wake" so that notifications wake up Grok Bot automatically."
- So what: Same pattern this repo already runs (GitHub event -> webhook -> routine). Technique: an instant-wake routine costs nothing while idle.

### F-008-R2-69: HYPE: "Grok Bot just stopped checking your apps on a timer"
- Source: https://x.com/0xDepressionn/status/2128107312078348478
- Source type: x-post
- Date seen: 2026-12-06 (posted 2026-12-02, by @0xDepressionn)
- Quote: "Grok Bot just stopped checking your apps on a timer."
- So what: Hype wording; the underlying idea is event triggers over polling (routine-triggers page). Nothing new to test.

### F-008-R2-70: @adeelibr warns Grok Build automations on every pull request eat tokens
- Source: https://x.com/adeelibr/status/2127865168378143140
- Source type: x-post
- Date seen: 2026-12-06 (posted 2026-12-01, by @adeelibr)
- Quote: "Just don't use grok build automations to check your pull requests, it will eat your token up."
- So what: A cost warning, anecdote only. Relevant if #121's label Automation is built: scope it to one label on one repo.

### F-008-R2-71: @gh_rmj runs coding through Grok Build automations and watches results in the desktop app
- Source: https://x.com/gh_rmj/status/2129596697814974682
- Source type: x-post
- Date seen: 2026-12-06 (posted 2026-12-06, by @gh_rmj)
- Quote: "the code writing is all with Grok Build (via automations; so i can see what happened for each task from the Grok Build desktop app)"
- So what: Real-use report, no files shown. Automations are used as the dispatch layer.

### F-008-R2-72: @CarolinaDill: skills don't appear in a Bot's profile
- Source: https://x.com/CarolinaDill/status/2126762935653371911
- Source type: x-post
- Date seen: 2026-12-06 (posted 2026-11-28, by @CarolinaDill)
- Quote: "Skills don't show up in a Grok Bot's profile at all."
- So what: Matters for #107 (a repo bootstrap): skills live under Connect apps, not the profile, so a bootstrap must handle them separately. A claim from a user, she shows no screenshot in the text.

### F-008-R2-73: @mj4e6y: video pipeline starts with "link Grok Bot to the project" on GitHub
- Source: https://x.com/mj4e6y/status/2126426786766745866
- Source type: x-post
- Date seen: 2026-12-06 (posted 2026-11-27, by @mj4e6y)
- Quote: "Connect GitHub: Create a repository on GitHub and link Grok Bot to the project."
- So what: Typical non-code use of the GitHub connection; description only.

### F-008-R2-74: Public repo ishuagrawal/claude-code-mods ships a Claude Code plugin that hands tasks to a Grok Bot through its webhook
- Source: https://github.com/ishuagrawal/claude-code-mods (README opened at raw.githubusercontent.com/ishuagrawal/claude-code-mods/main/README.md; repo last pushed 2026-12-06, 22 stars)
- Source type: community-repo
- Date seen: 2026-12-06
- Quote: "| Grok Bot | A Grok Bot's webhook, Node and `cloudflared` |"
- So what: A second public repo that treats a Grok Bot routine webhook as an API (needs a tunnel). Referenced by @misscompiled (https://x.com/misscompiled/status/2127633792118780258, 2026-12-01). Shows the webhook route is in real use; it does not show a GitHub wake.

### F-008-R2-75: Public repo doitian/github-grok-bot-webhook-forwarder (Cloudflare Worker) is the only public GitHub-to-Grok-Bot forwarder found, last pushed 2026-10-17, 0 stars
- Source: https://github.com/doitian/github-grok-bot-webhook-forwarder (README opened at raw.githubusercontent.com)
- Source type: community-repo
- Date seen: 2026-12-06
- Quote: "validates the `X-Hub-Signature-256` HMAC signature, and forwards the event to the Grok Bot routine webhook named in the URL path."
- So what: Still the one community template for GitHub events -> routine webhook (C-005-08, #90). Our own workflow POST needs no Worker. Not touched since Oct 17 (before Grok Bot 1.0, Nov 11), so it may be stale.

## Searches that found nothing new
- "Grok Bot" GitHub / grok bot skill github: mostly generic how-tos ("Grok Bot, examine a GitHub repo", @Wipeoutt31 status 2128429685638058139) with no workflow files, so none recorded as findings.
- No X post anywhere showed an AGENTS.md/BOTS.md setup or a GitHub Actions file that wakes a Grok Bot.
- No post reported what happens after Dec 7 (it is still Dec 6).

## Questions I couldn't answer
- Q7 / Group B Q2: no MLH or SpaceXAI terms page was reachable (see R1). Community and @grok replies disagree on the rule (F-008-R2-64/65).
- Q3 second half (@build comment starts an agent here): no post reports it yet; needs Dec 7+.
- Q15 (#33 decision): Ken's call. If the promo needs a 30+ day-old GitHub account, HeadHonchoXL cannot qualify: `gh api users/HeadHonchoXL` shows created_at 2026-12-05T10:57:18Z (1 day old), and Dec 10 is the deadline. Only an older GitHub account Ken already has could.
