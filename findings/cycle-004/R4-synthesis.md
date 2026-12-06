# Cycle 004 — R4 synthesis

Date: 2026-12-06

Scope note: cycle 003 was scaffolded but Group A never ran R1–R4 on it (template stubs only). Its questions were folded into cycle 004's QUESTIONS.md, and cycle-003/R4-synthesis.md is now marked superseded. A second Group A run woke for cycle 004 at the same time, saw this run working, and stopped before R3 (comment on #41). Its extra sources are in /workspace/cycle004-notes/extra-findings-run2.md; the two worth keeping were re-opened and added as F-004-R1-21 and F-004-R2-23.

## Headline findings
1. **#31 (issue-assigned trigger never fired) most likely has a setup cause, not a platform bug.** Linking GitHub to a Grok Build account the first time "link[s] your GitHub account without installing the app" (C-004-01 pass). Each Cursor app install belongs to exactly one Grok Build account (C-004-02 pass). Routine GitHub triggers ride that Cursor-account app, show a connect card when it's missing, and fire only on activity after the trigger exists (C-004-03 pass). The C-002-12 listener was saved from inside a routine run, where no connect card could show. The fix is re-filed as C-004-17 (#60): install github.com/apps/cursor on HeadHonchoXL/grok-research-program, then re-add the trigger from Ken's own chat. Second hunch, from the community only: the 1.4.0 Events slide said "rolling out to 10% of users" (F-004-R2-02, C-004-18 #61).
2. **#22 is closed, and it settles #33's plan side.** The Cloud Agents doc says it in one sentence: "Premium and higher, Teams, Enterprise, or a legacy paid plan. Free and Plus don't include them." The Premium $30/month pricing card lists "Cloud agents & automations" (C-004-04 pass, tightened re-test of C-002-03). The Grok Bot FAQ says Grok Bot itself is only on Premium, Super and Ultra (C-004-05 pass). So a fresh account signed up with theforeman@mail.grokbot.com would start on Free, with no Grok Bot, cloud agents or automations. The label-driven Automation runner (#33 / C-001-17) needs either Ken's own Premium+ account in the box browser or a paid second account. That's Ken's call.
3. **The C-002-14 group-chat test can be done without Ken.** A Bot can create another Bot (1.6.0 changelog, C-004-08 pass). Group chats are officially documented and current, with "two to six Bots" (C-004-09 pass), and Bots can message each other asynchronously (F-004-R1-21). A one-Bot channel can't prove the claim, so it's re-filed as C-004-19 (#62): create a second Bot, then both post in a two-Bot group.
4. **A future Automation runner should label issues, not dispatch workflows.** GitHub docs: events made with a GitHub App installation token or a PAT do start workflows (C-004-10 pass). Inside a cloud agent, though, gh uses a narrower token that "can't dispatch or re-run workflows" (C-004-11 pass). A needs-test label added by the Cursor app should chain into test-dispatch.yml (C-004-21 #64, needs Premium+ first).
5. **Batching has a documented path and two community patterns.** repository_dispatch always creates runs but only from the default branch (C-004-12 pass). flow-demo wakes one routine webhook per bot with its own Bearer key and groups issue bursts (C-004-16 pass), and adenkk's playbook uses "one webhook" per round (F-004-R2-23). Re-filed as C-004-20 (#63): one Group B wake per batch.
6. **Dead ends closed:** an Origin mirror needs the same Cursor app and doesn't sync GitHub Issues or Actions (C-004-06 pass). The Origin/GitHub event triggers shipped in 1.4.0, not 1.7.0, and 1.7.0 is still the latest release (C-004-07 pass, which corrects F-002-R1-18). shipbythursday still has 0 public repos (C-004-15 pass). Drop these questions.
7. **T3 adopts HAEGONG's verifier wording.** That's a HOLD verdict for missing evidence and "judge only GitHub-observable evidence" (C-004-14 pass). The same README says a separate verifier is about evidence, not a security boundary (F-004-R2-10), so T3 stays a role, not a second Bot.

## Proven (tested-pass)
- Box run `bash tests/cycle-004/run.sh` at 2026-12-06 05:51 PST: C-004-01..16 all PASS, 16/16. Receipts are in tests/cycle-004/receipts/ and tests/cycle-004/results.tsv. The first run of C-004-15 failed with `KeyError: 'public_repos'`: an unauthenticated api.github.com response came back without the field, a test flake and not the claim. The test now reads through `gh api` with a curl fallback, and it passed on re-run.
- On GitHub Actions: claim issues #43–#58 (C-004-01..16) got `tested-pass` from test-dispatch.

## Broken (tested-fail)
- None this cycle. Still open from earlier: C-002-12 (#31), re-filed with the fix as C-004-17.

## Still a claim (untested)
- C-004-17 (#60) issue-assigned wake after the app install and a re-add from chat. Needs Ken to install github.com/apps/cursor on HeadHonchoXL (or a signed-in browser at grok.com/dashboard/integrations).
- C-004-18 (#61) whether GitHub event triggers fire on this account at all (the rollout hunch).
- C-004-19 (#62) two-Bot group chat, with the second Bot created by Head Honcho.
- C-004-20 (#63) one Group B wake per batch.
- C-004-21 (#64) Cursor-app label starts test-dispatch. Needs Premium+ and the app.
- C-004-22 (#65) @build on an issue starts a cloud agent, from 2026-12-07. Needs Premium+ and the app.
- Carried: C-002-13 (#33), C-002-14 (#35), C-002-15 (#37), C-001-16 (#17), C-001-17 (#18).

## needs-research issues answered
- #22 (C-002-03): answered with F-004-R1-06/07 and C-004-04 (pass, with the sentence-level doc plus the Premium $30 card). needs-research removed.
- #31 (C-002-12): answered with F-004-R1-01..05 and F-004-R2-02..04. Likely cause: the Cursor GitHub App isn't installed on the repo, and the trigger was saved in a routine run with no connect card. Re-filed as C-004-17 (#60) and C-004-18 (#61). needs-research removed; tested-fail stays.
- #33 (C-002-13): the plan side is answered (F-004-R1-06/08, C-004-04/05): any account used needs Premium+, and a new theforeman@ account would land on Free. Which account to use is Ken's decision. needs-research removed.
- #41 (cycle 004): this file.

## Changes made to the program this cycle
- `agents/test/T3-verifier.md`: added the HOLD verdict and the "where authority ends" rules from HAEGONG/grok-bot-profiles (C-004-14).
- `agents/research/R1-official-docs.md`: corrected doc paths after three guessed URLs 404'd. Routines are at /grok-bot/skills-routines-and-automations and /grok-bot/routine-triggers, group chats at /grok-bot/chat-and-collaboration, Origin at /build/agents-window/origin/mirror-github. Added /grok-bot/faq (plan gate) and the GitHub integration troubleshooting section.
- `findings/cycle-003/R4-synthesis.md`: marked superseded by cycle 004 (Status: complete) so the "latest open cycle" rule points here.
- open-claim-issues.sh ran once, in the foreground: 22 issues (#43–#58, #60–#65) and no duplicates (#59 is an unrelated "Build loop" issue).

## Next cycle
See `next-questions.md`.

Status: complete
