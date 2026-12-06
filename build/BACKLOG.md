# Build backlog

Unchecked items are up for grabs. The HH builder takes the top unchecked item that is not marked `[claimed by New Bot]`, builds it, runs it, writes `build/receipts/<date>-<slug>.md`, checks it off, adds 1-2 new items, commits `build: <item>`, and pushes. First on every wake, run `bash scripts/unshipped-builds.sh` and ship or drop (`scripts/builder-worktree.sh --remove <slug>`) every folder it lists before taking a new item.

- [x] **github-status-snapshot** — Script and workflow that fetch the public GitHub Status API (`https://www.githubstatus.com/api/v2/summary.json`) and write `data/github-status.json`. The workflow runs hourly, on `workflow_dispatch`, and as `workflow_call`, then commits the file. Shipped in `build/receipts/2026-12-06-github-status-snapshot.md`.

- [x] **workflow-chain** — Add `.github/workflows/build-chain.yml` (`workflow_dispatch` and a schedule). It calls `github-status` via `workflow_call` (or `gh workflow run`), waits until that run finishes, writes `data/chain-last.md` with the child run URL and conclusion, and commits the file. Prove the chain finished by running it once and attaching the child run URL in a receipt. Shipped in `build/receipts/2026-12-06-workflow-chain.md`.

- [x] **hn-frontpage-snapshot** — Script and workflow that fetch the public Hacker News API (`https://hacker-news.firebaseio.com/v0/topstories.json` plus the top 10 item URLs), write `data/hn-frontpage.json` with id, title, url, and score, and commit it on a schedule plus `workflow_dispatch`. Run the script once and keep the output file. Shipped in `build/receipts/2026-12-06-hn-frontpage-snapshot.md`.

- [x] **build-dashboard** — A workflow that writes `build/DASHBOARD.md` with: open backlog count, the last 10 receipts, the last 10 Actions runs (`gh run list`), and the current GitHub status indicator from `data/github-status.json`. Commit the dashboard on a schedule and whenever `build/` or `data/` changes. Shipped in `build/receipts/2026-12-06-build-dashboard.md`.

- [x] **issue-ops-build-comment** — A workflow on `issue_comment` (and `workflow_dispatch` for a dry run). When a comment body starts with `/build `, append a new unchecked item to `build/BACKLOG.md`, commit, and POST to `BUILD_HH_WEBHOOK_URL` with `{event:'issue-ops', idea, issue, comment_url}`. Prove it by leaving one `/build` comment and showing the new backlog line. Shipped in `build/receipts/2026-12-06-issue-ops-build-comment.md`.

- [x] **receipts-wake-group-a** — A workflow that triggers on pushes that touch `build/receipts/**`. It POSTs to `GROKBOT_WEBHOOK_URL` with `{event:'build-receipts', sha, files, run_url}` so the Group A research routine wakes when a new receipt lands. Prove it with the HTTP status from a real push. Shipped in `build/receipts/2026-12-06-receipts-wake-group-a.md`.

- [x] **daily-green-check** — A scheduled workflow that lists every workflow in the repo, checks each had a successful run in the last 24 hours, and opens (or comments on) a "Build self-check" issue when one did not. Also write `data/green-check.md` with the table and commit it. Run it once on `workflow_dispatch` and keep the table. Shipped in `build/receipts/2026-12-06-daily-green-check.md`.

- [x] **build-ci-fail-wakes-group-b** — Extend `build-ci.yml` so that when the checks `result` is `fail`, it also POSTs to `GROKBOT_B_WEBHOOK_URL` with `{event:'build-ci', sha, result, run_url}` to wake the Group B test routine. Leave the existing HH builder POST as-is. Prove the new step is in the file and that a dispatch still returns HTTP 200 for the HH webhook. Shipped in `build/receipts/2026-12-06-build-ci-fail-wakes-group-b.md`.

- [x] **repo-pulse** — Script and workflow that write `data/repo-pulse.json` from the public GitHub API and `gh`: open issue count, latest commit SHA and message, latest tag, and the last 10 workflow run conclusions. Commit it on a schedule plus `workflow_dispatch`. Run the script once and keep the file. Shipped in `build/receipts/2026-12-06-repo-pulse.md`.

- [x] **heartbeat** — A workflow on a schedule (twice an hour, at :00 and :30) that appends one line to `data/heartbeat.log` (Pacific time, run URL) and POSTs to `BUILD_HH_WEBHOOK_URL` with `{event:'heartbeat', sha, run_url}` so the builder keeps getting work pokes. Commit the log. Prove one run wrote a line and the webhook returned 200. Shipped in `build/receipts/2026-12-06-heartbeat.md`.

- [x] **sticky-build-issue** — A workflow that finds or creates a "Build loop" issue and, after each push under `build/`, comments the open backlog items plus the latest receipt. Prove it with the issue URL and the comment. Shipped in `build/receipts/2026-12-06-sticky-build-issue.md` (issue #59).

- [x] **wake-research-cycle** — A workflow that runs `gh workflow run research-cycle.yml` when `findings/**` is pushed, records the dispatched run URL in `data/research-cycle-kick.md`, and commits that file. Prove it with the dispatched run URL. Shipped in `build/receipts/2026-12-06-wake-research-cycle.md`.

- [x] **label-to-backlog** — A workflow on `issues` labeled `build`: append the issue title and body as a new unchecked backlog item, commit, and POST to `BUILD_HH_WEBHOOK_URL` with `{event:'label-to-backlog', issue, title}`. Prove it by labeling one issue and showing the new backlog line. Shipped in `build/receipts/2026-12-06-label-to-backlog.md` (issue #69, run 47658380589).

- [x] **status-sticky-comment** — After each `github-status` snapshot, comment the current indicator and description on the "Daily summary" issue (create that issue if it is missing). Prove it with the comment URL. Shipped in `build/receipts/2026-12-06-status-sticky-comment.md` (issue #67, run 47658619476).

- [x] **github-events-snapshot** — Script and workflow that fetch the public GitHub events API for this repo (`https://api.github.com/repos/HeadHonchoXL/grok-research-program/events`) and write the latest 15 events (type, actor, created_at) to `data/github-events.json`, then commit. Run the script once and keep the file. Shipped in `build/receipts/2026-12-06-github-events-snapshot.md` (run 47658673822).

- [x] **chain-fanout** — Extend `scripts/build-chain.sh` to take several child workflows (e.g. `github-status.yml`, `hn-frontpage.yml`, `repo-pulse.yml` as they land), dispatch them all at once, wait for every child, and write one table row per child (workflow, run URL, conclusion, duration) to `data/chain-last.md`. Prove it with one dispatch that fans out to at least two children. Shipped in `build/receipts/2026-12-06-chain-fanout.md`.

- [x] **chain-result-webhook** — After `build-chain.yml` writes `data/chain-last.md`, POST to `BUILD_HH_WEBHOOK_URL` with `{event:'build-chain', parent_run_url, child_run_url, conclusion}` so a scheduled chain wakes the builder even when no human push happens. Prove it with the HTTP status in the Actions log. Shipped in `build/receipts/2026-12-06-chain-result-webhook.md` (run 47658773431, HTTP 200).

- [x] **hn-diff-issue** — After each `hn-frontpage` run, compare the new `data/hn-frontpage.json` with the previous commit's copy; when a story enters the top 10, comment its title, score, and link on an "HN watch" issue (create it if missing), and POST `{event:'hn-new-story', titles, run_url}` to `BUILD_HH_WEBHOOK_URL`. Prove it with the issue comment URL. Shipped in `build/receipts/2026-12-06-hn-diff-issue.md` (issue #70).

- [x] **hn-watch-score-climb** — Extend `scripts/hn-diff.sh` to also flag stories already in the top 10 whose score rose by 100+ since the previous snapshot, and list them under a "Climbing" heading in the same HN watch comment (#70). Prove it with a run whose comment has a Climbing line (add a dispatch input that lowers the threshold). Shipped in `build/receipts/2026-12-06-hn-watch-score-climb.md` (run 47659139626).

- [x] **hn-watch-to-backlog** — When an HN story title contains "GitHub Actions", "webhook", or "agent", have `hn-watch-notify.sh` also open an issue labeled `build` titled "Look at: <title>" so label-to-backlog turns it into a backlog item. Prove it with one forced keyword match and the new backlog line. Shipped in `build/receipts/2026-12-06-hn-watch-to-backlog.md` (real match: run 47659572501 opened #109, backlog commit 7001356).

- [x] **look-at-dedupe** — Before `hn-watch-notify.sh` opens a "Look at:" issue, search open and closed issues for the same HN item id (it is in the body) and skip if one exists, so a story that drops out and re-enters the top 10 doesn't create a second backlog line. Prove it by re-running the notify script locally on the #109 story and showing it skips. Shipped in `build/receipts/2026-12-06-look-at-dedupe.md` (#109 skipped on re-run).

- [x] **look-at-seen-again-comment** — When look-at-dedupe skips a story, comment on the existing "Look at:" issue (e.g. #109) with "seen again in the HN top 10" plus rank, score and the run URL, so a re-entering story adds signal instead of vanishing. Prove it with one local run on the #109 fixture and the comment URL. Shipped in `build/receipts/2026-12-06-look-at-seen-again-comment.md` (comment https://github.com/HeadHonchoXL/grok-research-program/issues/109#issuecomment-7458882083).

- [x] **seen-again-count-label** — Have the seen-again step count its own "seen again" comments on the Look at: issue and, at 3+, add a `hot` label and reopen the issue if it was closed, so a story that keeps coming back gets pulled to the front. Prove it with three fixture runs on #109 and the label event. Shipped in `build/receipts/2026-12-06-seen-again-count-label.md` (#109 labeled hot and reopened, 5 seen-again comments).

- [x] **seen-again-wake-event** — When a seen-again comment is posted, POST a separate `{event:'look-at-seen-again', issue, rank, score, comment_url, run_url}` to `BUILD_HH_WEBHOOK_URL` so the builder can bump that issue's backlog line. Prove it with the HTTP status from one fixture run with the webhook set. Shipped in `build/receipts/2026-12-06-seen-again-wake-event.md` (run 47660341147, HTTP 200).

- [x] **look-at-how-hot-are** — Decided: forced test, off-topic; closed #111 as forced-test via forced-look-at-autoclose (`build/receipts/2026-12-06-forced-look-at-autoclose.md`). Original: Look at: How Hot Are Mitochondria?. HN story that matched the build keywords (GitHub Actions / webhook / agent) (forced match via force_keyword dispatch input). Look at this story and decide what to build from it: https://matthewleighton.substack.com/p/how-hot-are-mitochondria HN discussion: https://news.ycombinator.com/item?id=50716565 Found by hn-frontpage run: https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47660003495 (from issue #111: https://github.com/HeadHonchoXL/grok-research-program/issues/111, label build)

- [x] **look-at-the-bitter-lesson** — Decided: build event-ask (`/ask <query>` on any issue searches the raw event log, replies, wakes HH). Shipped in `build/receipts/2026-12-06-look-at-the-bitter-lesson.md` (run 47685595021, reply https://github.com/HeadHonchoXL/grok-research-program/issues/109#issuecomment-7462534792, HTTP 200). Original: Look at: The bitter lesson for agent memory. HN story that matched the build keywords (GitHub Actions / webhook / agent). Look at this story and decide what to build from it: https://hatchery.build/blog/the-bitter-lesson-for-agent-memory HN discussion: https://news.ycombinator.com/item?id=50779419 Found by hn-frontpage run: https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47659572501 (from issue #109: https://github.com/HeadHonchoXL/grok-research-program/issues/109, label build)

- [x] **seen-again-wake-handler** — When the HH builder is woken by `{event:'look-at-seen-again', issue}`, have a script `scripts/bump-look-at.sh <issue>` move the matching `(from issue #N` backlog line to the top of the unchecked list and commit it as `backlog: bump #N (seen again)`, so a returning story gets built next. Prove it with one run on #109 and the moved line. Shipped in `build/receipts/2026-12-06-seen-again-wake-handler.md` (commit 3f68855 moved #109 line to the top).

- [x] **seen-again-bump-in-workflow** — Have `scripts/hn-watch-notify.sh` call `NO_COMMIT=1 python3 scripts/bump-look-at.py <issue>` right after posting a seen-again comment and commit the moved line in the same hn-frontpage job, so a returning story jumps the queue even when the builder is asleep. Prove it with one fixture run whose commit is `backlog: bump #N (seen again)`. Shipped in `build/receipts/2026-12-06-seen-again-bump-in-workflow.md` (run 47660771603 committed bbbb99a `backlog: bump #111 (seen again)`).

- [x] **bump-look-at-in-ci** — Add a build-ci step that copies build/BACKLOG.md to a temp file, runs `python3 scripts/bump-look-at.py 109 <tmp>` and fails unless the first `- [ ]` line in the temp file contains `(from issue #109` (or exit 2 is reported when no line exists), so the mover is tested on every push. Prove it with one build-ci run log. Shipped in `build/receipts/2026-12-06-bump-look-at-in-ci.md` (`tests/bump-look-at-test.sh` + fixture `tests/fixtures/backlog-bump.md`, build-ci step "bump-look-at test").

- [x] **ci-tests-dir-runner** — build-ci now has one step per test script (hn-notify-fixture, bump-look-at-test). Replace them with one step that runs every `tests/*-test.sh` and `tests/hn-*.sh`, prints PASS/FAIL per script into `$GITHUB_STEP_SUMMARY`, and fails the result if any fails, so a new test is a one-file drop with no workflow edit. Prove it with one build-ci run whose summary lists 2+ scripts. Shipped in `build/receipts/2026-12-06-ci-tests-dir-runner.md` (`tests/run-all.sh`, run 47685771977).

- [x] **bump-test-live-issue-from-hot** — Have `tests/bump-look-at-test.sh` pick the live issue number from the newest open `hot`-labeled "Look at:" issue (`gh issue list -l hot`) instead of hard-coding #109, falling back to 109, so the live-copy check follows whatever story is currently hot. Prove it with one build-ci log naming the chosen issue. Shipped in `build/receipts/2026-12-06-bump-test-live-issue-from-hot.md` (code 0672196, build-ci run 47685771977 log: "live issue: #109 (newest open hot Look at: issue)").

- [x] **hot-skips-built-lines** — The hot lookup in `tests/bump-look-at-test.sh` picks #109 even though its backlog line is already checked, so the live check only ever proves exit 2. Have it pick the newest open hot Look at: issue that still has an unchecked `(from issue #N` line (fall back to 109), and when `hot` sits on an issue whose line is checked, comment the receipt link on it and remove `hot`. Prove it with one build-ci log naming the chosen issue and the label removal on #109. Shipped in `build/receipts/2026-12-06-hot-skips-built-lines.md` (build-ci run 47686061253 removed hot from #109, comment https://github.com/HeadHonchoXL/grok-research-program/issues/109#issuecomment-7462599235).

- [x] **hot-relabel-guard** — seen-again-count-label skips the `hot` label (and reopen) when the issue's `(from issue #N` backlog line is already checked, so hot-skips-built-lines' label removal sticks. Shipped in `build/receipts/2026-12-06-hot-relabel-guard.md` (commit e2f77f9, fixture hn-109 expect line).

- [x] **seen-again-skip-built-bump-wake** — Shipped in `build/receipts/2026-12-06-seen-again-skip-built-bump-wake.md` (run 47686581681: "seen-again wake: skipped, #109 already built", comment https://github.com/HeadHonchoXL/grok-research-program/issues/109#issuecomment-7462675862). Original: For a Look at: issue whose backlog line is checked, have hn-watch-notify.sh also skip the bump and send `{event:'look-at-seen-again', built:true}` (or no wake), so a built story re-entering the top 10 (#109 woke the builder 10+ times) stops spending builder wakes. Prove it with the hn-109 fixture showing the skip and a `!seen-again bump` expect line.

- [ ] **fixture-dispatch-unbuilt-case** — Now that built #109 skips the wake, fixture-dispatch-check no longer proves the "seen-again webhook HTTP status: 200" path on Actions. Add a fixture for an open, unbuilt Look at: issue (or a `SEEN_AGAIN_FORCE_UNBUILT=1` env that ignores the checked line) and dispatch it too, expecting the 200 line, so both branches are tested end to end. Prove it with two child runs, one per branch.

- [ ] **hn-snapshot-commit-conflict** — hn-frontpage run 47686529935 failed at "Commit snapshot" with a rebase conflict in data/hn-frontpage.json because a concurrent snapshot pushed first. On conflict, take the freshly fetched file, re-run the snapshot write on top, and commit, so a fixture dispatch never goes red over the data file. Prove it with one run whose log shows the conflict path.

- [x] **built-look-at-closes** — When a Look at: issue's backlog line is checked and its receipt is commented, close the issue as completed (dedupe still sees closed issues, and hot-relabel-guard keeps reopen off). Prove it on #109 with the close event. Shipped in `build/receipts/2026-12-06-built-look-at-closes.md` (run 47686618441 closed #109 as completed).

- [x] **close-built-look-at-test** — Shipped in `build/receipts/2026-12-06-close-built-look-at-test.md` (`tests/close-built-look-at-test.sh`, dry-run #109 would close / #110 leaving open / #999999 no line). Original: Drop `tests/close-built-look-at-test.sh` (picked up by run-all.sh) that runs `CLOSE_DRY=1 BACKLOG=<temp fixture backlog> bash scripts/close-built-look-at.sh 109 110` and fails unless #109 prints `would close as completed` and #110 prints `leaving open`, so the closer is checked on every push. Prove it with one build-ci summary listing the new script as PASS.

- [ ] **close-built-look-at-in-chain** — Call `scripts/close-built-look-at.sh` (no args) from build-chain.yml after the snapshots, so a Look at: issue whose line gets checked off by any route (builder push, bump, backfill) is closed within 3 hours even if close-built-look-at.yml never fired. Prove it with one chain run log line `built-look-at-closes: closed N`.

- [ ] **close-built-dry-in-webhook** — Have build-ci run `CLOSE_DRY=1 bash scripts/close-built-look-at.sh` (live issues, real backlog) and add `would_close: [N..]` to the HH webhook body, so the woken builder sees built-but-open Look at: issues without querying GitHub. Prove it with one build-ci log echoing the field (no secrets).

- [ ] **look-at-missing-line-backfill** — Open issue #110 ("Look at: OpenSSH adds support for composite ML-DSA 87 / ECDSA p384", label build) has no `(from issue #110` backlog line, so nothing ever builds or closes it. Have close-built-look-at.sh (or a sibling script) append a line via the label-to-backlog format for any open build-labeled Look at: issue with no line, commit it, and POST `{event:'look-at-backfill', issues}` to `BUILD_HH_WEBHOOK_URL`. Prove it with #110's new line.

- [x] **unpushed-worktree-sweep** — seen-again-bump-in-workflow's receipt + check-off sat 4 hours as an unpushed commit (8d57466) on the local `build/seen-again-bump-in-workflow` worktree branch, and two builder runs then raced to ship the same receipt. Add `scripts/unshipped-builds.sh` that lists every `/workspace/hh-builds/*` branch with commits not on origin/main (slug, last commit, age) and have the builder run it first on every wake and ship or drop those before taking a new item. Prove it with one run listing the current set. Shipped in `build/receipts/2026-12-06-unpushed-worktree-sweep.md` (live run listed 5 of 14 folders; dropped 2 already-shipped ones).

- [x] **fixture-dispatch-in-ci** — Have build-ci (on push to scripts/hn-*.sh) dispatch `hn-frontpage.yml -f fixture=tests/fixtures/hn-109.json` and check its log has `seen-again webhook HTTP status: 200`, so the whole seen-again path is tested end to end on Actions after each change. Prove it with one build-ci run linking the child run. Shipped in `build/receipts/2026-12-06-fixture-dispatch-in-ci.md` (`scripts/fixture-dispatch-check.sh`, build-ci job `fixture-dispatch`, run 47686149458 → child 47686159306, HTTP 200).

- [x] **fixture-dispatch-gate-wider** — build-ci's fixture-dispatch gate only fires on `scripts/hn-*.sh`, so its own code push (fb81cd2, build-ci run 47686134402) printed `changed hn scripts: none` and skipped the dispatch. Widen the gate to also match `scripts/fixture-dispatch-check.sh`, `tests/fixtures/hn-*.json`, and `.github/workflows/hn-frontpage.yml`. Prove it with one push that touches only a fixture and a build-ci log showing `fixture-dispatch: PASS`. Shipped in `build/receipts/2026-12-06-fixture-dispatch-gate-wider.md` (fixture-only push 4412232, build-ci run 47686416382: `changed hn scripts: tests/fixtures/hn-111.json`, child 47686425738, `fixture-dispatch: PASS`).

- [ ] **fixture-dispatch-all-fixtures** — fixture-dispatch always replays `hn-109.json` even when the push changed another fixture (4412232 touched only hn-111.json). Have the gate output the changed `tests/fixtures/hn-*.json` list and dispatch hn-frontpage once per changed fixture (fall back to hn-109 for script/workflow changes), checking each child log for its own expected line (`seen-again webhook HTTP status: 200` for 109, `### New` for 111). Prove it with one push touching hn-111.json whose log shows the hn-111 child run.

- [ ] **gate-rename-and-summary** — Rename the gate step from "Did this push touch scripts/hn-*.sh?" to "Did this push touch the HN path?" and write the matched files plus the child run URL and PASS/FAIL into `$GITHUB_STEP_SUMMARY`, so the build-ci summary shows why the dispatch ran. Prove it with one run summary.

- [ ] **fixture-dispatch-in-chain** — Call `scripts/fixture-dispatch-check.sh` from build-chain.yml (every 3 hours) and add its PASS/FAIL plus child run URL as a row in `data/chain-last.md` and the chain webhook `children`, so the seen-again path is exercised on Actions even when nobody pushes. Prove it with one chain run whose table has the fixture-dispatch row.

- [x] **hn-notify-fixture-test-in-ci** — Add `tests/fixtures/hn-109.json` and a build-ci step that runs `NOTIFY_SKIP_COMMENT=true HN_WATCH_DRY=1 bash scripts/hn-watch-notify.sh tests/fixtures/hn-109.json` and fails unless the output has `look-at-dedupe: HN item 50779419 already has issue #109`, so the dedupe path is checked on every push. Prove it with one build-ci run log. Shipped in `build/receipts/2026-12-06-hn-notify-fixture-test-in-ci.md` (`tests/hn-notify-fixture.sh`, build-ci step "HN notify fixture test").

- [x] **ci-fixture-suite** — Turn `tests/hn-notify-fixture.sh` into `tests/run-fixtures.sh` that runs every `tests/fixtures/*.json` with a matching `tests/fixtures/<name>.expect` (one required output line per line), so new dedupe / climbing / keyword cases are a two-file drop with no workflow edit. Add a climbing fixture (one story with gain 150) whose expect line is the "### Climbing" heading. Prove it with one build-ci run passing 2+ fixtures. Shipped in `build/receipts/2026-12-06-ci-fixture-suite.md` (`tests/run-fixtures.sh`, fixtures hn-109 + hn-climb).

- [x] **fixture-expect-absent** — Let `tests/fixtures/<name>.expect` lines starting with `!` mean "must NOT appear" (e.g. `!dry run: would open` for the #109 dedupe case, so a regression that re-opens a Look at: issue fails), and add an `hn-111.expect` for the forced Mitochondria fixture. Prove it with one build-ci run passing 3 fixtures including one `!` line. Shipped in `build/receipts/2026-12-06-fixture-expect-absent.md` (e9314d4, build-ci run 47686149458: 3 fixtures pass, 4 `!` lines checked).

- [x] **fixture-regex-expect** — Let `.expect` lines starting with `~` be an extended regex (`grep -E`), e.g. `~seen-again count on #109: [0-9]+` and `~^- #[0-9]+ \[How Hot`, so fixtures can pin output whose numbers change run to run. Prove it with one build-ci run passing a `~` line and a planted failing one locally. Shipped in `build/receipts/2026-12-06-fixture-regex-expect.md` (02f61f9, build-ci run 47686393229: 4 regex lines ok, planted `~`/`!~` failures caught locally).

- [ ] **fixture-absent-negative-ci** — Add `tests/run-fixtures-negative-test.sh` (picked up by run-all.sh) that copies the fixtures to a temp dir, appends a `!` line that must match (`!look-at-dedupe: HN item 50779419`) to the hn-109 copy, runs run-fixtures.sh against the temp dir (add a FIXTURE_DIR env), and passes only if that run fails, so the `!` check itself can't silently break. Prove it with one build-ci summary listing the new script as PASS.

- [ ] **fixture-from-live-diff** — Add `scripts/save-hn-fixture.sh <name>` that copies the hn-frontpage job's current diff JSON into `tests/fixtures/<name>.json` and writes a starter `.expect` from the notify output's `### ` headings and `look-at-dedupe` lines, so any real HN wake can be frozen into a CI case with one command. Prove it by freezing the next real hn-new-story diff and a passing build-ci run.

- [ ] **ci-step-results-in-webhook** — Add a `checks` object to the build-ci HH webhook body (`{validate, cycle003, dupkeys, hn_fixture}` each pass/fail) and write the same table to `$GITHUB_STEP_SUMMARY`, so a red build-ci wake names which check broke. Prove it with one passing run's summary showing every check.

- [x] **hn-keywords-file** — Move the build keywords out of the script into `data/hn-keywords.txt` (one regex per line: GitHub Actions, webhook, agent, plus MCP, LLM, cron) so they can be changed with a /build or a commit, and have the HN watch comment mark matched stories with the keyword that hit. Prove it with one forced run showing the keyword in the comment. Shipped in `build/receipts/2026-12-06-hn-keywords-file.md` (run 47660566849, comment https://github.com/HeadHonchoXL/grok-research-program/issues/70#issuecomment-7458951127).

- [ ] **keywords-from-issue-ops** — A `/keyword <regex>` comment (handled in issue-ops-build) appends the regex to `data/hn-keywords.txt`, commits, and replies with the line count and the current keyword list, so the HN watch can be steered from any issue. Prove it with one comment and the changed file.

- [ ] **keyword-hit-stats** — Have `hn-watch-notify.sh` append one TSV row per keyword hit (Pacific time, keyword, HN id, title, run URL) to `data/hn-keyword-hits.tsv`, and have `build-dashboard.sh` show hits per keyword over the last 7 days so dead keywords are easy to spot. Prove it with two rows from two runs and the rendered section.

- [x] **hn-in-chain** — Add `hn-frontpage.yml` as a second child in `build-chain.yml` next to `github-status` (both via `workflow_call`), so one chain run refreshes both snapshots. Prove it with one chain run where both child jobs succeed. Shipped in `build/receipts/2026-12-06-hn-in-chain.md` (run 47659557966, all 3 children green).

- [x] **dashboard-snapshots-section** — Extend `scripts/build-dashboard.sh` with a "Snapshots" section: the HN top 3 (title, score, link) from `data/hn-frontpage.json`, the `data/chain-last.md` child conclusion, and the age of each `data/*.json` file, flagging any older than 2 hours as stale. Prove it with one dispatch and the resulting dashboard section. Shipped in `build/receipts/2026-12-06-dashboard-snapshots-section.md` (run 47658982549).

- [x] **dashboard-in-chain** — Add `build-dashboard.yml` as a final `workflow_call` job in `build-chain.yml` (`needs:` the snapshot jobs), so one chain run refreshes the snapshots and then the dashboard. Prove it with one chain run where every job succeeds. Shipped in `build/receipts/2026-12-06-dashboard-in-chain.md` (run 47659557966, chain + dashboard jobs green).

- [x] **issue-ops-ack** — After issue-ops-build appends a /build idea, reply on the same issue with the new backlog line and the commit link, and react with a rocket on the triggering comment. (from issue #40: https://github.com/HeadHonchoXL/grok-research-program/issues/40#issuecomment-7458376968)

- [x] **group-a-wake-log** — Have `receipts-wake-group-a.yml` append one line per wake (Pacific time, sha, receipt files, HTTP status, run URL) to `data/group-a-wakes.log` and commit it with `[skip ci]`, so there is a durable record of every time Group A was poked. Prove it with two lines from two real runs. Shipped in `build/receipts/2026-12-06-group-a-wake-log.md` (lines from runs 47659235791 and 47659332876 on main; 2 other runs woke Group A with 200 but lost the push race).

- [ ] **logs-on-data-branch** — Append-only logs (`data/group-a-wakes.log`, `data/heartbeat.log`, future wake logs) lose pushes to main because something else pushes every few seconds (`cannot lock ref 'refs/heads/main'`). Write them to a dedicated `data-logs` branch that only log steps touch (checkout that branch, append, push), and have `build-dashboard.sh` read them from there with `git show origin/data-logs:<file>`. Prove it with three back-to-back receipt pushes all landing a line.

- [ ] **group-a-wake-count-in-dashboard** — Add a "Group A wakes" line to `build/DASHBOARD.md`: wakes in the last 24h, non-200 count, and the latest line from `data/group-a-wakes.log`. Prove it with one dashboard dispatch.

- [ ] **receipt-wake-group-b-too** — Fan the receipt wake out: the same push on `build/receipts/**` also POSTs `{event:'build-receipts', sha, files, run_url}` to `GROKBOT_B_WEBHOOK_URL` (bearer `GROKBOT_B_WEBHOOK_KEY`) so the Group B test routine can test each new build. Prove both HTTP statuses in one run log.

- [ ] **issue-ops-help** — When a comment on any issue is exactly `/build help` or `/build list`, the issue-ops-build workflow replies with the open backlog items (slug and first sentence) instead of appending. Prove it with the reply comment URL.

- [ ] **issue-ops-claim** — A `/claim <slug>` comment marks that backlog item `[claimed by <commenter>]`, commits, and POSTs `{event:'issue-ops-claim', slug, who}` to `BUILD_HH_WEBHOOK_URL`, so humans or other bots can reserve items the HH builder will then skip. Prove it with one claim and the changed backlog line.

- [ ] **green-check-wakes-builder** — When `daily-green-check` finds a workflow NOT GREEN, also POST `{event:'green-check', red, workflows, issue_url, run_url}` to `BUILD_HH_WEBHOOK_URL` so the builder wakes up to fix the broken workflow. Prove it with a forced red run (`GREEN_CHECK_HOURS` set tiny via a dispatch input) and the HTTP status in the log.

- [ ] **green-check-auto-close** — When `daily-green-check` finds everything green and the "Build self-check" issue is open, comment the all-green table and close the issue, so the issue is only open while something is actually broken. Prove it with the close event on issue #42.

- [ ] **group-b-fail-log** — Have the Group B fail-wake step in `build-ci.yml` also write one line per wake (Pacific time, sha, run URL, HTTP status) into the job summary (`$GITHUB_STEP_SUMMARY`), and have `daily-green-check` count how many build-ci runs failed in the last 24h and list them in `data/green-check.md`. Prove it with a forced-fail run summary and the updated table.

- [ ] **ci-fail-auto-issue** — When build-ci's checks `result` is `fail` on a push (not a forced dispatch), open or comment on a "build-ci red" issue with the sha, commit message, and run URL; close it on the next passing push. Prove it with one forced red (via a temporary dispatch input that opens the issue) and the issue URL.

- [ ] **ci-fail-issue** — When `build-ci` checks fail, also open (or comment on) a "build-ci red" issue with the sha, commit message, run URL and the last 30 lines of the failing check output; when a later run passes, comment the green run URL and close it. Prove it with one `force_fail=true` dispatch (issue opened) and one normal pass (issue closed).

- [ ] **group-b-wake-log** — Have the build-ci Group B step append one line per wake (Pacific time, sha, result, HTTP status, run URL) to `data/group-b-wakes.log` and commit it with `[skip ci]` (needs `contents: write` on that job). Prove it with a line from a real `force_fail=true` dispatch.

- [ ] **pulse-red-run-wake** — After `repo-pulse` writes `data/repo-pulse.json`, if any of the last 10 runs has conclusion `failure`, POST `{event:'repo-pulse-red', failed:[{workflow,url}], run_url}` to `BUILD_HH_WEBHOOK_URL` so the builder wakes to look at the red run. Prove it with the HTTP status in the Actions log (force it with a dispatch input that treats `skipped` as red).

- [x] **pulse-in-dashboard** — Add a "Pulse" section to `scripts/build-dashboard.sh` from `data/repo-pulse.json`: open issues, latest commit, and a success/failure/skipped count over the last 10 runs. Prove it with one dashboard dispatch and the rendered section. Shipped in `build/receipts/2026-12-06-pulse-in-dashboard.md` (run 47659469542).

- [ ] **pulse-trend-log** — Have `repo-pulse.yml` append one TSV row per run (Pacific time, open issues, success/failure/skipped counts over the last 10 runs) to `data/pulse-history.tsv`, and have the dashboard Pulse section show the change in open issues and failures since the row from ~24h earlier. Prove it with two rows from two runs and the rendered delta line.

- [x] **builder-own-worktree** — Two HH builder runs collided in the shared checkout (/workspace/grok-research-program) with a rebase conflict. Add `scripts/builder-worktree.sh <slug>` that makes a fresh `git worktree` (or clone) under /workspace/hh-builds/<slug> with the repo's git identity, so each builder run works in its own folder and pushes from there. Prove it with one builder run that ships from a worktree. Shipped in `build/receipts/2026-12-06-builder-own-worktree.md` (pushed from /workspace/hh-builds/builder-own-worktree).

- [ ] **heartbeat-dispatch-chain** — Have `heartbeat.yml` also run `gh workflow run build-chain.yml` on every beat (needs `actions: write`) and record the dispatched chain run URL in the same `data/heartbeat.log` line, so every 30 minutes the snapshots refresh on their own. Prove it with one heartbeat line that carries a chain run URL.

- [ ] **heartbeat-gap-alarm** — Have `daily-green-check` (or a small step in `heartbeat.yml`) read the last line of `data/heartbeat.log`; when the previous beat is more than 75 minutes old (GitHub skipped scheduled runs), open or comment on a "Heartbeat gap" issue with the gap length and POST `{event:'heartbeat-gap', minutes, run_url}` to `BUILD_HH_WEBHOOK_URL`. Prove it with a forced gap via a dispatch input.

- [ ] **sticky-issue-webhook** — After `sticky-build-issue` comments on the "Build loop" issue (#59), POST `{event:'sticky-build-issue', issue_url, comment_url, open_count, run_url}` to `BUILD_HH_WEBHOOK_URL` so the builder gets the comment link as its work poke. Prove it with the HTTP status in the Actions log.

- [ ] **sticky-issue-edit-body** — Instead of only piling up comments, also rewrite the "Build loop" issue body (`gh issue edit --body-file`) with the current open backlog and the last 5 receipts, so the issue's top always shows the live state. Prove it with the edited body after one push under `build/`.

- [ ] **research-kick-wakes-group-a** — After `wake-research-cycle` dispatches research-cycle, wait for that child run to finish, write its conclusion into the same `data/research-cycle-kick.md` row, and POST `{event:'research-kick', child_run_url, conclusion, findings}` to `GROKBOT_WEBHOOK_URL` so Group A learns its push was picked up. Prove it with the HTTP status in the Actions log.

- [ ] **claim-tests-red-list** — build-ci keeps going red on the same research claim tests (C-001-04, C-001-11, C-002-06). Add a step that writes the failing claim IDs and their last 10 output lines to `data/claim-tests-red.md` and labels each matching claim issue `tested-fail`, so the red is triaged instead of silent. Prove it with one run and the file.

- [x] **issue-ops-react** — label-to-backlog test. When issue-ops-build appends a /build idea, react with a rocket on the comment. Filed to prove label-to-backlog. (from issue #66: https://github.com/HeadHonchoXL/grok-research-program/issues/66, label build)

- [x] **label-to-backlog-ack** — After label-to-backlog appends an issue, comment the new backlog line and commit link on that issue and close it as moved to the backlog. Prove it by labeling one issue build and showing the reply comment and the closed state. (from issue #69: https://github.com/HeadHonchoXL/grok-research-program/issues/69, label build) Shipped in `build/receipts/2026-12-06-label-to-backlog-ack.md` (issue #71 closed, run 47658591472).

- [ ] **chain-child-red-wake** — When any fan-out child in `build-chain.yml` ends non-success, POST `{event:'build-chain-red', failed:[{workflow,run_url,conclusion}], parent_run_url}` to `BUILD_HH_WEBHOOK_URL` and comment the failing rows on the "Build loop" issue (#59), so a red child wakes the builder. Prove it with a dispatch input that adds a deliberately failing child (e.g. `test-dispatch.yml` with a fail input) and the HTTP status in the log.

- [ ] **chain-history-log** — Have `build-chain.sh` also append each fan-out row (Pacific time, workflow, conclusion, duration, run URL) to `data/chain-history.tsv`, and have `build-dashboard.sh` show average child duration and success rate per workflow over the last 20 rows. Prove it with two chain runs and the rendered dashboard section.

- [ ] **label-to-backlog-filter-runs** — Move the `build` label check from the job `if` into a tiny gate so the dozens of skipped label-to-backlog runs (every needs-test / claim / cycle label fires it) stop flooding `gh run list`; e.g. have test-dispatch and label-to-backlog share one `issues: labeled` router workflow that dispatches the right child. Prove it with one `build` label and one `needs-test` label each reaching the right child.

- [ ] **build-ci-red-claims-to-backlog** — When build-ci fails on research checks (lines like `C-001-04 FAIL`), parse the failing claim ids from the log and append one backlog line per id (`fix-<id>`) unless that line already exists, so CI reds become builder work automatically. Prove it with the current reds (C-001-11, C-002-06) turning into backlog lines.

- [ ] **lint-gate-in-ci** — Add a separate `actionlint` step to `build-ci.yml` that runs before the claim checks and writes its problems (file:line and message) to `$GITHUB_STEP_SUMMARY` and to the HH webhook body as `lint_problems`, so a builder-made workflow that breaks lint is named directly instead of surfacing as research claim C-001-04 failing. Prove it with one run that shows `lint_problems: 0`.

- [ ] **label-to-backlog-dedupe-title** — When label-to-backlog runs on an issue whose slug already exists in `build/BACKLOG.md`, comment on the issue with the existing line instead of appending a second copy. Prove it by re-labeling issue #69 and showing the comment and no new line.

- [x] **label-ack-smoke** — Smoke test for label-to-backlog-ack: labeling this issue build should append it to the backlog, comment the line and commit link here, and close it. Filed by the HH builder to prove label-to-backlog-ack end to end. Safe to keep checked off once the ack comment and closed state are shown. (from issue #71: https://github.com/HeadHonchoXL/grok-research-program/issues/71, label build)

- [ ] **status-comment-on-change-only** — Have `scripts/status-comment.sh` compare the new indicator with the previous commit's `data/github-status.json` and only comment on "Daily summary" (#67) when the indicator or description changed (plus a `force` dispatch input), and POST `{event:'github-status-change', from, to, run_url}` to `BUILD_HH_WEBHOOK_URL` on a change. Prove it with one forced run's HTTP status and one unchanged run that skips the comment.

- [x] **workflow-dup-key-check** — Add a step to `build-ci.yml` that parses every `.github/workflows/*.yml` with a strict YAML loader that rejects duplicate keys (e.g. Python `yaml` with a custom loader) and fails with the file and key, since overlapping builder runs stacked `issues: write` three times in github-status.yml. Prove it with one run that lists 0 duplicates. Shipped in `build/receipts/2026-12-06-workflow-dup-key-check.md` (run 47659245195, 0 duplicates).

- [ ] **dup-key-autofix** — When `scripts/workflow-dup-keys.py` finds duplicates in build-ci, open or comment on a "Workflow dup keys" issue listing each file:line/key and POST `{event:'workflow-dup-keys', dups, run_url}` to `BUILD_HH_WEBHOOK_URL` so the builder wakes to merge the duplicate block. Prove it with a dispatch input that points the checker at a planted bad file and the HTTP status in the log.

- [x] **workflow-trigger-map** — Script that reads every workflow's `on:` block (via the same strict loader) and writes `data/workflow-map.md`: a table of workflow, triggers, schedules, which secrets/webhooks it POSTs to and which workflows it dispatches (grep `gh workflow run` / `uses: ./`), and have build-dashboard link it. Prove it with one run and the table. Shipped in `build/receipts/2026-12-06-workflow-trigger-map.md` (`scripts/workflow-map.py`, `.github/workflows/workflow-map.yml`, dashboard "Workflow map" section).

- [ ] **events-bot-ratio** — Extend `scripts/github-events-snapshot.sh` to add a `summary` block to `data/github-events.json`: counts per event type and per actor (bot vs human) over the 15 events, and have `build-dashboard.sh` render it as an "Activity" section. Prove it with one dispatch and the rendered section.

- [ ] **events-quiet-wake** — When the newest event in `data/github-events.json` is older than 60 minutes (the repo went quiet), have `github-events.yml` POST `{event:'repo-quiet', minutes, last_event, run_url}` to `BUILD_HH_WEBHOOK_URL` so the builder restarts the loop. Prove it with a dispatch input that forces the quiet threshold to 0 and the HTTP status in the log.

- [ ] **label-build-now** — A second label, `build-now`: label-to-backlog inserts that issue's line as the FIRST unchecked item in `build/BACKLOG.md` (instead of appending at the end), so the HH builder takes it on the very next wake. Prove it by labeling one issue `build-now` and showing the line at the top of the open list plus the next builder receipt for it.

- [ ] **receipt-closes-source-issue** — When a receipt lands for a backlog line that carries `(from issue #N ...)`, comment the receipt link on issue #N (reopening context for whoever filed it). Hook it into `receipts-wake-group-a.yml` or a new `on: push` `build/receipts/**` workflow. Prove it with this receipt's line pointing back to #69 and the comment URL.
- [ ] **chain-wake-handler** — The HH builder now gets `{event:'build-chain', conclusion, children}` pokes every 3 hours. Add `scripts/chain-wake-summary.sh` that turns that payload (passed as a file or stdin) into a one-line `data/chain-wakes.log` entry (Pacific time, conclusion, per-child conclusions, parent URL), and call it from build-chain.yml right after the POST so every wake leaves a durable trail. Prove it with two lines from two chain runs.

- [ ] **chain-webhook-fans-group-a** — Have the build-chain POST step also send the same body to `GROKBOT_WEBHOOK_URL` (bearer `GROKBOT_WEBHOOK_KEY`) when `conclusion` is `success`, so Group A research picks up fresh snapshots (status, HN, pulse) every 3 hours. Prove both HTTP statuses in one run log.

- [x] **issue-ops-ack-smoke** — Smoke test for issue-ops-ack: this comment should get a rocket reaction and a reply with the new backlog line and commit link. Filed by the HH builder; safe to check off once the reply is shown. (from issue #40: https://github.com/HeadHonchoXL/grok-research-program/issues/40#issuecomment-7458736076)

- [ ] **stale-snapshot-wake** — When the dashboard's Snapshot age table has any **STALE** row, have `build-dashboard.yml` POST `{event:'snapshot-stale', files:[{file,age_min}], run_url}` to `BUILD_HH_WEBHOOK_URL` and dispatch `build-chain.yml` to refresh them. Prove it with a dispatch input that sets the stale threshold to 0 minutes and the HTTP status plus the dispatched chain run URL in the log.

- [ ] **dashboard-ages-for-logs** — Extend the Snapshot age table to cover `data/*.md` and `data/*.log` too (chain-last, green-check, heartbeat, research-cycle-kick), with a per-file stale threshold (heartbeat 75 min, green-check 26 h, others 2 h). Prove it with one dashboard dispatch showing every data file.

- [ ] **issue-ops-fail-ack** — If issue-ops-build's append or commit step fails, react with `confused` on the triggering comment and reply with the failing run URL (`if: failure()` step), so a broken /build never goes silent. Prove it with a forced failure (e.g. a `/build` comment with an empty idea that the append step rejects) and the reply URL.
- [ ] **issue-ops-in-dashboard** — Add an "Issue ops" section to `scripts/build-dashboard.sh` listing the last 5 `backlog: /build from issue #N` commits with their slug, issue link, and whether that line is checked off yet. Prove it with one dashboard dispatch and the rendered section.

- [ ] **issue-ops-ack-fail-reply** — When the /build comment cannot be appended (empty idea, or the push fails), have issue-ops-build reply on the issue with the error line and react with a confused emoji instead of failing silently. Prove it with one `/build ` comment with no idea text and the reply URL.

- [ ] **issue-ops-build-now** — A `/build-now <slug> — <idea>` comment inserts the line as the FIRST unchecked item in `build/BACKLOG.md` and POSTs `{event:'issue-ops', priority:'now', idea}` to `BUILD_HH_WEBHOOK_URL`, so a comment can jump the queue for the very next builder wake. Prove it with one comment and the line at the top of the open list.

- [ ] **dup-key-fail-names-file** — When build-ci's duplicate-key step finds duplicates, put the DUPLICATE lines into `$GITHUB_STEP_SUMMARY` and into the HH webhook body as `dup_keys`, so the builder wake names the exact file:line to fix. Prove it with a `force_dup=true` dispatch input that scans a temp workflow with a duplicate key and the HTTP status in the log.

- [ ] **receipt-gap-check** — A script plus build-ci step that lists every `build:` commit on main whose slug has no `build/receipts/*-<slug>.md` and no checked-off backlog line (two items today shipped code but no receipt until a later wake), writes them to `data/receipt-gaps.md`, and POSTs `{event:'receipt-gap', slugs}` to `BUILD_HH_WEBHOOK_URL` when any exist. Prove it with one run listing 0 gaps.

- [ ] **chain-child-push-race-flag** — Chain run 47659036954 went red only because repo-pulse lost a push to main (`! [rejected] main -> main (fetch first)`), not because its fetch failed. Have `build-chain.sh` grep each failed child's log for `[rejected]` and mark that row `push-race` instead of `failure` in `data/chain-last.md` and the webhook `children`, so the builder can tell a real break from a lost push. Prove it with one row from a real or forced rejected push.

- [ ] **chain-push-race-redispatch** — When a chain child row is `push-race`, have build-chain dispatch that one child again and record the second run URL in the same row, so a lost push heals inside the same chain run. Prove it with a chain run whose row shows both run URLs.


- [ ] **look-at-seen-again-in-dashboard** — Add a "Look at" section to `scripts/build-dashboard.sh`: every open/closed "Look at:" issue with its seen-again comment count, latest rank/score, and whether its backlog line is checked off. Prove it with one dashboard dispatch and the rendered section.

- [ ] **builder-worktree-in-ci** — Add a build-ci step that runs `BUILDER_MAIN_CHECKOUT=$GITHUB_WORKSPACE BUILDER_WORKTREE_BASE=$RUNNER_TEMP/hh bash scripts/builder-worktree.sh ci-probe`, checks the folder exists on a `build/ci-probe` branch at the same sha as HEAD, then runs `--remove ci-probe`, so the worktree script is tested on every push. Prove it with one build-ci run log.

- [ ] **builder-worktree-sweep** — Add `scripts/builder-worktree.sh --sweep` that removes every /workspace/hh-builds/<slug> worktree whose branch has no commits beyond origin/main (already shipped), and lists the ones that still hold unpushed work with their last commit, so finished builder folders don't pile up. Prove it with one sweep that removes a shipped folder and keeps an unpushed one.

- [x] **forced-look-at-autoclose** — Forced keyword runs (`force_keyword=true`) open real "Look at:" issues for off-topic stories (e.g. #111 "How Hot Are Mitochondria?"). Tag those issues `forced-test` and have label-to-backlog skip the backlog append and close them with a "forced test, not a real match" comment, while dedupe still sees them. Prove it with one forced dispatch whose issue is closed and adds no backlog line. Shipped in `build/receipts/2026-12-06-forced-look-at-autoclose.md` (run 47685318737, #111 closed, no backlog line).


- [ ] **hot-to-build-now** — When seen-again-count-label adds `hot` to a "Look at:" issue, move that issue's backlog line (matched by `(from issue #N`) to the top of the open list in `build/BACKLOG.md`, commit, and POST `{event:'look-at-hot', issue, seen_count, run_url}` to `BUILD_HH_WEBHOOK_URL`, so a hot story is built on the very next wake. Prove it with #109's look-at-the-bitter-lesson line moving to the top.

- [ ] **hot-label-on-hn-watch** — In the HN watch comment (#70), prefix stories whose "Look at:" issue is labeled `hot` with 🔥 and the seen-again count. Prove it with one forced hn-frontpage run listing #109's story with the marker.

- [ ] **forced-test-fixture-env** — Let `tests/run-fixtures.sh` read an optional `tests/fixtures/<name>.env` (e.g. `FORCE_KEYWORD=true`) before running a fixture, then move `tests/manual/hn-111-forced.json` into fixtures with an expect line `forced-test: #111 is a forced test issue` and `!seen-again: would comment`, so the forced-test skip path is checked on every push. Prove it with one build-ci run passing the new fixture.

- [ ] **quiet-wake-restarts-chain** — The `repo-quiet` wake (289 min quiet today) only pokes the builder. Have github-events.yml also `gh workflow run build-chain.yml` when quiet for 3x the threshold, and include the dispatched chain run URL in the webhook body, so a long stall refreshes snapshots even if the builder is busy. Prove it with a forced threshold dispatch showing the chain run URL.

- [ ] **workflow-map-orphans** — Have `scripts/workflow-map.py` add an "Orphans" section: workflows with no schedule, no push/issue trigger and no incoming dispatch/call/workflow_run edge (only reachable by hand), and webhook secrets referenced by no workflow, and fail build-ci softly (summary warning) when one appears. Prove it with one run listing the current orphans (or "none").

- [ ] **workflow-map-mermaid** — Render the Edges table as a Mermaid `flowchart LR` block in `data/workflow-map.md` (workflows as boxes, webhook secrets as round nodes for the routines they wake), so GitHub draws the loop graph inline. Prove it with the rendered file on github.com showing the diagram.

- [ ] **builder-asks-log-first** — When the HH builder wakes, have a script `scripts/builder-context.sh <slug>` run `event-ask.sh` on the backlog slug and its key words and print the top hits (prior commits, receipts, comments), so a builder sees that earlier runs already built part of an item (as happened with event-log/event-search for #109) before starting. Prove it on one slug whose hits include an existing commit.

- [ ] **ask-webhook-answer-in-body** — Put the first 1500 characters of the /ask answer into the event-ask webhook body as `answer`, so the woken builder can act on the result without opening the issue. Prove it with one /ask run and HTTP 200.

- [ ] **tests-in-webhook-body** — Have `tests/run-all.sh` write `/tmp/run-all.json` (`[{script, result, exit, secs}]`) and add it as `tests` to the build-ci HH webhook body, so a red build-ci wake names the failing test script without opening the run. Prove it with one build-ci run whose webhook body (echoed in the log) lists every script.

- [ ] **workflow-map-test** — Drop `tests/workflow-map-test.sh` (picked up by run-all.sh with no workflow edit): run `scripts/workflow-map.py` into a temp file and fail unless every `.github/workflows/*.yml` appears in the table and build-ci shows a BUILD_HH_WEBHOOK_URL edge. Prove it with one build-ci summary listing 3 scripts.

- [ ] **run-all-in-webhook** — Have `tests/run-all.sh` also write `/tmp/run-all.json` (`[{script, result, exit, secs}]`) and add it as `tests` to the build-ci HH webhook body, so a red build-ci wake names the failing test script. Prove it with one run whose webhook body (echoed without secrets) lists both scripts.

- [ ] **event-ask-test** — Add `tests/event-ask-test.sh` (picked up by run-all with no workflow edit) that runs `bash scripts/event-ask.sh '"bitter lesson"'` and fails unless it reports 1+ hits including issue #109, so the /ask path is checked on every push. Prove it with one build-ci summary listing 3 scripts.

- [ ] **receipt-gap-backfill** — Today bump-test-live-issue-from-hot shipped code (0672196) with no receipt and an open backlog line until a later wake found it. Add `scripts/receipt-gap-backfill.sh` that, for each `build: <slug>` commit on main with no `build/receipts/*-<slug>.md`, greps the newest build-ci run log for that slug's test output and writes a draft receipt plus checks the line off. Prove it on one planted gap.

- [ ] **hot-issue-fixture-in-ci** — When the live hot issue picked by bump-look-at-test is not #109, also run `tests/run-fixtures.sh` against a fixture generated from that issue's HN item (title/id from the issue body), so a newly hot story gets the dedupe path tested too. Prove it with BUMP_ISSUE=111 and the generated fixture passing.

- [ ] **seen-again-respects-built** — seen-again-count-label will re-add `hot` to #109 (and reopen it) on its next seen-again comment even though its line is built, undoing hot-skips-built-lines. Have the seen-again step skip the hot label (still comment) when the issue's backlog line is already `- [x]`, and say "already built: <receipt>" in the comment. Prove it with one hn-109 fixture run that comments but leaves #109 without `hot`.

- [ ] **hot-sweep-in-chain** — Move the hot sweep (comment receipt + remove `hot` on built Look at: issues) out of the test into `scripts/hot-sweep.sh` and call it from build-chain.yml too, so built issues get unhot every 3 hours even with no push. Prove it with one chain run log listing the swept issues (or "none").

- [ ] **unshipped-builds-auto-drop** — Add `scripts/unshipped-builds.sh --drop-shipped` that removes every listed folder whose receipt is already on origin/main (receipt=yes) and has no dirty files, printing each removal, so the sweep's routine cleanup is one command. Prove it with one run that drops a planted shipped-with-receipt folder and keeps a dirty one.

- [ ] **unshipped-builds-to-dashboard** — Have the builder write `data/unshipped-builds.md` (the script's table, Pacific timestamp) on each wake and have `build-dashboard.sh` show it as an "Unshipped builder work" section, flagging rows older than 1 hour, so stalled local work is visible on github.com. Prove it with one dashboard dispatch rendering the section.

- [ ] **fixture-dispatch-matrix** — Have the build-ci `fixture-dispatch` job loop over every `tests/fixtures/hn-*.json` that has a `<name>.dispatch-expect` file (one required log line per line), dispatching hn-frontpage once per fixture and checking each child log, so a new end-to-end case is a two-file drop. Prove it with one build-ci dispatch whose summary lists 2 child runs.

- [ ] **fixture-dispatch-in-webhook** — Add `fixture_dispatch: {result, child_run_url}` to the build-ci HH webhook body (needs the fixture-dispatch job output passed to a final wake step, or the job posting its own `{event:'fixture-dispatch', result, child_run_url, run_url}` to `BUILD_HH_WEBHOOK_URL`), so a red end-to-end check wakes the builder by name. Prove it with one dispatch and HTTP 200 in the log.

- [ ] **ci-red-since-keywords** — build-ci has reported `checks result: fail` since 5c932b5 (keywords-from-issue-ops code, run 47686353107): research tests C-001-04 and C-005-09 in `tests/cycle-003/run.sh` newly fail (C-001-11, C-006-06, C-006-12 and C-002-06 were already red in 47686280150). Find what each checks, fix the repo or the test, and prove it with a build-ci run whose `checks result: pass`.

- [ ] **regex-expect-negative-test** — Add `tests/run-fixtures-regex-test.sh` (picked up by run-all.sh) that copies fixtures into a temp `FIXTURE_DIR`, plants one `~` line that cannot match and one `!~` line that does, and passes only when run-fixtures.sh exits 1 with both `missing regex:` and `regex present (must be absent):` in its output, so the new line types can't silently break. Prove it with one build-ci summary listing the script as PASS.

- [x] **build-ci-red-validate-fix** — build-ci went red at 5c932b5 because actionlint/shellcheck flagged SC2129 + SC2016 in issue-ops-build.yml, which failed C-001-04 (validate.sh). Fixed the two run blocks. Shipped in `build/receipts/2026-12-06-build-ci-red-validate-fix.md`.

- [ ] **validate-in-run-all** — Add `tests/validate-test.sh` (picked up by run-all.sh) that runs `scripts/validate.sh` and copies any actionlint/shellcheck lines into `$GITHUB_STEP_SUMMARY`, so a lint break shows in the test table by name and not only as claim C-001-04 inside cycle-003. Prove it with one build-ci summary listing validate-test.

- [ ] **fail-reason-in-webhook** — When build-ci's result is `fail`, add `reasons: [..]` to the HH webhook body (FAIL claim ids from cycle-003, failing run-all scripts, dup-key hits), so the woken builder knows what broke without reading logs. Prove it with one forced fail and the echoed body (no secrets).

