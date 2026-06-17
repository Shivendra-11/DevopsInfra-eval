#!/usr/bin/env bash
# Generic verification helper used by subagents
# Usage: ./shared/lib/verify.sh <task> <command> <expected_exit>
set -euo pipefail

TASK=${1:-"UNKNOWN"}
CMD=${2:-"echo 'no command'"}
EXPECTED=${3:-0}

echo "=== verify [$TASK] ==="
echo "CMD: $CMD"
eval "$CMD"
EXIT=$?
if [ "$EXIT" -eq "$EXPECTED" ]; then
  echo "VERIFY PASS: $TASK (exit $EXIT)"
else
  echo "VERIFY FAIL: $TASK expected exit $EXPECTED got $EXIT"
  exit 1
fi
