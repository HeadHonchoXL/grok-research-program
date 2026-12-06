# Receipt: hn-diff-issue (2026-12-06)

**What:** `hn-frontpage.yml` now keeps the previous `data/hn-frontpage.json`, fetches the new top 10, and runs
`scripts/hn-diff.sh` to find stories that entered the top 10. New stories get commented on the "HN watch" issue
(created if missing) by `scripts/hn-watch-notify.sh`, which then POSTs
`{event:'hn-new-story', titles, run_url, comment_url}` to `BUILD_HH_WEBHOOK_URL`.
A `force_new` dispatch input treats the current #1 as new so the path can be proved on demand.

## Local test
```
bash scripts/hn-diff.sh data/hn-frontpage.json data/hn-frontpage.json        # -> 0 new
bash scripts/hn-diff.sh data/hn-frontpage.json data/hn-frontpage.json true   # -> rank 1 "OpenSSH adds support for composite ML-DSA 87 / ECDSA p384"
bash scripts/validate.sh                                                      # OK
```

## Real run
```
gh workflow run hn-frontpage.yml -f force_new=true
```
- Run: https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47658460084 (success)
- Log: `new stories in top 10: 1`
- Issue created: https://github.com/HeadHonchoXL/grok-research-program/issues/70
- Comment: https://github.com/HeadHonchoXL/grok-research-program/issues/70#issuecomment-7458658903
- `webhook HTTP status: 200`

From now on the hourly schedule (:15) comments only real top-10 entrants and wakes the builder each time.
