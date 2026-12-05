#!/usr/bin/env bash
# Scaffold findings/cycle-NNN and tests/cycle-NNN, carrying over the previous cycle's next questions.
# Usage: scripts/new-cycle.sh NNN
set -eu
n="$(printf '%03d' "$((10#$1))")"; prev="$(printf '%03d' "$((10#$1 - 1))")"
root="$(cd "$(dirname "$0")/.." && pwd)"; cd "$root"
f="findings/cycle-$n"; t="tests/cycle-$n"
mkdir -p "$f/claims" "$t/receipts"
touch "$f/claims/.keep" "$t/receipts/.keep"
if [ ! -f "$f/QUESTIONS.md" ]; then
  {
    echo "# Cycle $n questions"
    echo
    echo "## From Group A (cycle $prev R4)"
    if [ -f "findings/cycle-$prev/next-questions.md" ]; then sed '1{/^# /d}' "findings/cycle-$prev/next-questions.md"; else echo "(none)"; fi
    echo
    echo "## From Group B"
  } > "$f/QUESTIONS.md"
fi
for x in R1-official R2-community; do [ -f "$f/$x.md" ] || sed "s/NNN/$n/g" templates/finding.md > "$f/$x.md"; done
[ -f "$f/R4-synthesis.md" ] || sed "s/NNN/$n/g" templates/synthesis.md > "$f/R4-synthesis.md"
[ -f "$f/README.md" ] || cat > "$f/README.md" <<MD
# Research cycle $n

Group A: R1 and R2 answer \`QUESTIONS.md\`, R3 writes claims in \`claims/\`, R4 writes \`R4-synthesis.md\` and \`next-questions.md\`, then sets \`Status: complete\`.
Group B: T1–T4 write to \`tests/cycle-$n/\`.
Rules: \`AGENTS.md\`.
MD
[ -f "$t/T1-plan.md" ] || sed "s/NNN/$n/g" templates/test-plan.md > "$t/T1-plan.md"
[ -f "$t/run.sh" ] || sed "s/cycle-001/cycle-$n/g" tests/cycle-001/run.sh > "$t/run.sh"
echo "scaffolded $f and $t"
