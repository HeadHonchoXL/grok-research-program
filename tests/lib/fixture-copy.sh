#!/usr/bin/env bash
# fixture-copy: copy every file under tests/fixtures (json, expect, env, gh-stub, any future type) into a new
# temp dir and print its path. Usage from a test:  tmp="$(bash tests/lib/fixture-copy.sh)"; trap 'rm -rf "$tmp"' EXIT
# One helper for every fixture copier, so a new fixture file type is picked up everywhere at once.
set -euo pipefail
cd "$(dirname "$0")/../.."
tmp="$(mktemp -d)"
cp -r tests/fixtures/. "$tmp"/
echo "$tmp"
