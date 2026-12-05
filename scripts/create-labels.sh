#!/usr/bin/env bash
# Create (or update) every label in scripts/labels.tsv. Usage: scripts/create-labels.sh <owner/repo>
set -eu
repo="$1"; here="$(cd "$(dirname "$0")" && pwd)"
while IFS=$'\t' read -r name color desc; do
  [ -z "$name" ] && continue
  echo "+ gh label create $name --repo $repo --color $color --force"
  if [ "${DRY_RUN:-0}" != 1 ]; then
    gh label create "$name" --repo "$repo" --color "$color" --description "$desc" --force
  fi
done < "$here/labels.tsv"
