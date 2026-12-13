# Receipt: look-at-learnings-from-running

Date: 2026-12-13 (Pacific), `10:50 AM PT
Code commit: d83526f ("build: look-at-learnings-from-running (code) [skip ci]")
Woken by: build-ci pass webhook for 41a7468 (build: look-at-local-llm-development)
Story: "What we learned running an LLM Honeypot network" (Vectoral, HN 50787125, issue #176)

## What I took from the story
Decoy LiteLLM/vLLM/Ollama servers got 426,832 requests in four weeks; 76.5% were inventory (model lists, version and health checks), and the most novel attack tried to swap the model served behind an alias. So the build keeps our own inventory of what a public model router serves and flags a model whose price or context changed under the same id (a swap signal).

## What shipped
- `scripts/model-inventory.py`: fetches the public OpenRouter model list (`https://openrouter.ai/api/v1/models`, no key), writes `data/model-inventory.json` + `data/model-inventory.md`, diffs against the last snapshot and prints ADDED / REMOVED / CHANGED lines plus `model-inventory: <n> models, +A -R `C`.
- `.github/workflows/model-inventory.yml`: every 6h + workflow_dispatch (`force_wake` input). Commits the snapshot (`data: model inventory [skip ci]`) and POSTs the diff to the HH builder webhook (secrets BUILD_HH_WEBHOOK_URL/KEY) when anything changed.
- `tests/model-inventory-test.sh` (picked up by tests/run-all.sh): two fixture snapshots, checks first-snapshot line, ADDED/REMOVED/CHANGED lines, changes JSON and the md swap row.

## Commands run
Local:
```
$ bash tests/model-inventory-test.sh           -> model-inventory-test: PASS
$ python3 scripts/model-inventory.py          -> model-inventory: 466 models, +0 -0 `0 (first snapshot)
$ bash scripts/ship-build.sh look-at-learnings-from-running -> validate PASS, dup-keys PASS, SHIPPED d83526f
```
Actions:
```
$ gh workflow run model-inventory.yml --ref main -f force_wake=true
```
Run: https://github.com/HeadHonchoXL/grok-research-program/actions/runs/49148799535 (head d83526f), conclusion success.

Log excerpt:
```
model-inventory: 466 models, +0 -0 `0
[main 55b76a4] data: model inventory [skip ci]
   d83526f..55b76a4  main -> main
  "event": "model-inventory",
  "summary": "model-inventory: 466 models, +0 -0 `0",
webhook HTTP status: 200
```

## Not yet proven
The CHANGED/ADDED path has only run on fixtures; a real change will show on a later 6h run. Follow-ups added: model-swap-issue, model-inventory-in-dashboard.
