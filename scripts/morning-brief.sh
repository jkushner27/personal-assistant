#!/usr/bin/env bash
# Non-interactive morning brief run. Invoked by the scheduler (launchd / cron / Task Scheduler).
# Writes briefings/daily/YYYY-MM-DD-morning.md and appends to logs/scheduled.log.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"

cd "$REPO_DIR"

mkdir -p logs briefings/daily

{
  echo "---"
  echo "morning-brief start: $(date -Iseconds)"
  claude -p "/brief" --permission-mode acceptEdits
  echo "morning-brief end:   $(date -Iseconds)"
} >> logs/scheduled.log 2>&1
