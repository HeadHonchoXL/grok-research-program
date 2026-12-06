# Receipt: gh-rate-limit-backoff-note

Date: 2026-12-06 (PST)
Woken by: build-ci pass on bdfd0f7 ("data: swap dead keywords")

## What was built

- `scripts/gh-rate.sh`: calls `gh api rate_limit` (free, still answers when the budget is spent) and writes `data/gh-rate.json` with core / graphql / search limits, remaining, used, reset epoch and reset in Pacific, plus a `source` label naming whose token was measured.
- `.github/workflows/heartbeat.yml`: new step "GitHub API budget snapshot" runs the script with the Actions GITHUB_TOKEN twice an hour and commits `data/gh-rate.json` with the heartbeat line (commit message `data: heartbeat + gh-rate [skip ci]`).
- `scripts/build-dashboard.sh`: new "GitHub API budget" section (core and GraphQL remaining/limit and reset in Pacific, token source, fetched time).

## Ran it

```
$ GH_RATE_SOURCE="box HeadHonchoXL" bash scripts/gh-rate.sh
gh-rate (box HeadHonchoXL): core 0/5000 left, resets 2026-12-06 11:26:45 PST; graphql 2994/5000 left, resets 2026-12-06 11:26:26 PST
wrote data/gh-rate.json
```

The box token really was spent at build time (core 0/5000), which is the situation the item describes.

Dashboard section produced by `bash scripts/build-dashboard.sh` (with a gh stub, since the core budget was 0):

```
## GitHub API budget

- Core: 0/5000 left, resets 2026-12-06 11:26:45 PST
- GraphQL: 2994/5000 left, resets 2026-12-06 11:26:26 PST
- Token: box HeadHonchoXL, fetched 2026-12-06 11:08:38 PST
```

Gates: `validate-test: PASS (actionlint 0 problems, YAML parse OK, bash -n OK)`, `workflow-dup-keys-test: PASS`.

## Actions proof

`gh workflow run heartbeat.yml` could not be dispatched at build time (core budget 0 until 11:26 PST). The scheduled heartbeat at :30 runs the new step; its run URL and commit are appended below once it lands.

Note: on Actions the step measures the workflow's GITHUB_TOKEN budget (separate from the HeadHonchoXL token builders use on the box); the box value is in the committed `data/gh-rate.json` from this build until the first heartbeat overwrites it.
