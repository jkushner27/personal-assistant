#!/usr/bin/env bash
# Non-interactive evening wrap run. Invoked by the scheduler.
# Writes briefings/daily/YYYY-MM-DD-evening.md and appends to logs/scheduled.log.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"

cd "$REPO_DIR"

mkdir -p logs briefings/daily

{
  echo "---"
  echo "evening-wrap start: $(date -Iseconds)"
  claude -p "/wrap" --permission-mode acceptEdits
  echo "evening-wrap end:   $(date -Iseconds)"
} >> logs/scheduled.log 2>&1
