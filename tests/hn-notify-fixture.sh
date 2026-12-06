#!/usr/bin/env bash
# Superseded by tests/run-fixtures.sh (ci-fixture-suite); kept as a thin wrapper.
exec bash "$(dirname "$0")/run-fixtures.sh" "$@"
