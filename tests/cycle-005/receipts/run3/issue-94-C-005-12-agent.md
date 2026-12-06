# Receipt: C-005-12 (#94) agent test, run 3
Ran: 2026-12-06 ~06:15 PST, inside the "Group B test cycle" routine run (woken by test-dispatch webhook for #89).

Claim: A Grok Bot routine run can post a message into an existing group chat with two or more Bots, or the docs say it can't.
Pass means: a throwaway routine run is told to post into a named group chat; the group shows the message (pass) or the run reports it has no such tool (fail, with its exact words).

What was done: this routine run (a real Grok Bot routine run) searched its own full toolset for a way to post into a group chat:
- find("send message"), find("post message channel"), find("group chat"), find("message bot") over every SDK module.
- members("bot/admin"): the only group-chat tools are createChannel ("Create a channel, a named group chat of one or more of your user's agents, and get its id back."), updateChannel ("Add and/or remove member agents of an existing channel (a group chat) by its id.") and disconnectChannel.
- No function posts or sends a message into a channel/group chat. Message-sending tools found are Gmail sendEmail/sendDraft/forward, subagents.resume/messageSubagent (own subagents only) and run.wakeParent (wakes only this bot's own parent chat; the routine prompt says "This routine delivers only to the user in this chat (a send with no channel); a send anywhere else is refused.").

Exact words (the routine's own delivery rule): "This routine delivers only to the user in this chat (a send with no channel); a send anywhere else is refused."

Result: FAIL. A routine run on this account can create or edit a group chat's membership but has no tool to post a message into one; its only outbound route is its own chat.
Not tried: a throwaway routine created with an existing group chat as its home (that is a UI choice; may behave differently).
