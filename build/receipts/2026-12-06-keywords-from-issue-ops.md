# Receipt: keywords-from-issue-ops

Date: 2026-12-06 (Pacific)

## What shipped
- `scripts/issue-ops-keyword.sh` — parses a `/keyword <regex>` comment, rejects empty or invalid ERE (grep -iE exit 2), appends the line to `data/hn-keywords.txt` unless it is already there, prints `status=added|exists`, `keyword=`, `count=` and the full keyword list.
- `.github/workflows/issue-ops-keyword.yml` — on `issue_comment` starting with `/keyword `: runs the script, commits `data: /keyword from issue #N` when added, reacts (rocket on success, confused on error), and replies on the issue with the commit link, count and current list.
- Code commit: 444db49 `build: keywords-from-issue-ops (workflow)`.

## Local run
```
$ COMMENT_BODY='/keyword \bGitHub\b' KEYWORDS_FILE=/tmp/kwt.txt bash scripts/issue-ops-keyword.sh
status=added
keyword=\bGitHub\b
count=7
--- keywords --- (github actions, webhook, agent, \bMCP\b, \bLLMs?\b, \bcron\b, \bGitHub\b)
rc=0
$ COMMENT_BODY='/keyword ' ... bash scripts/issue-ops-keyword.sh
error=empty keyword (use: /keyword <regex>)
rc=1
```

## Actions runs
- **Success**: https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686375975 — comment `/keyword \bCI\b` on #59 (comment id 7462642021). Committed 8bad982 (`data/hn-keywords.txt` now ends with `\bCI\b`, count=7), reply https://github.com/HeadHonchoXL/grok-research-program/issues/59#issuecomment-7462646591 with the commit link and full list.
- **Push race**: https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686380927 — my comment `/keyword \bGitHub\b` on #40 (https://github.com/HeadHonchoXL/grok-research-program/issues/40#issuecomment-7462642911) appended and rebased fine, then lost the push (`! [remote rejected] main -> main (cannot lock ref ...)`) to the #59 run 2 seconds earlier. Reply step was skipped, so that comment got no reply. Re-commenting adds it. Follow-up queued: keyword-reply-on-fail.

## Result
Works: a `/keyword` comment on any issue changes `data/hn-keywords.txt` on main and replies with the list (tested, run 47686375975). The HN watch reads that file on its next run.
