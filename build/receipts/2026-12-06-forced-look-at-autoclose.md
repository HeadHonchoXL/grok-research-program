# Receipt: forced-look-at-autoclose (+ look-at-how-hot-are)

Woken by: `repo-quiet` webhook (289 min since last push, github-events run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47685215454).

Top backlog item was **look-at-how-hot-are** (issue #111, "How Hot Are Mitochondria?"), a story opened only because of a `force_keyword` test. Decision: nothing to build from the story itself; build the thing that stops forced tests from becoming backlog work, i.e. **forced-look-at-autoclose**. An earlier run had left that code uncommitted in the checkout since 06:26 PST; this run finished, shipped and ran it.

## What changed (commit 86a69fe)
- `scripts/hn-watch-notify.sh`: a forced match with no real keyword hit opens its Look at: issue with labels `build,forced-test`; when dedupe finds an existing `forced-test` issue and there is still no real keyword hit, it skips the seen-again comment / wake / bump.
- `.github/workflows/label-to-backlog.yml`: reads the issue labels; a `forced-test` issue gets a "Forced test, not a real match" comment and is closed (not planned); the backlog append, commit, ack and HH webhook steps are skipped.

## Run 1: label-to-backlog on #111 (Actions)
```
gh label create forced-test ...
gh issue edit 111 --add-label forced-test
gh workflow run label-to-backlog.yml -f issue=111
```
Run: https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47685318737 — **success**
- Read issue: `forced-test: true`
- Close forced-test issue: comment https://github.com/HeadHonchoXL/grok-research-program/issues/111#issuecomment-7462494312, `state: CLOSED`
- Append / Commit / Ack / Wake steps: **skipped**
- `grep -c 'issue #111' build/BACKLOG.md` after the run: 1 (the original line only, no new line added)

## Run 2: notify script, forced re-entry of #111 (local, dry)
```
FORCE_KEYWORD=true NOTIFY_SKIP_COMMENT=true HN_WATCH_DRY=1 bash scripts/hn-watch-notify.sh tests/manual/hn-111-forced.json
```
```
look-at-dedupe: HN item 50716565 already has issue #111, skipping (How Hot Are Mitochondria?)
forced-test: #111 is a forced test issue, no seen-again for it (How Hot Are Mitochondria?)
```

## Untested
- A brand-new forced dispatch of hn-frontpage.yml opening a fresh issue with the `forced-test` label (code path ran via label-to-backlog on #111, but no new issue was created this run).
