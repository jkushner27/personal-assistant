#!/usr/bin/env bash
# Linux: install cron entries for morning brief + evening wrap.
#
# Usage:  ./scripts/install-cron.sh
# Uninstall:  ./scripts/uninstall-scheduling.sh

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"

# ---- edit these if you want different times ----
MORNING="30 6"   # m h  -> 06:30 local
EVENING="0 21"   # m h  -> 21:00 local
# -------------------------------------------------

MARK_START="# >>> personal-assistant >>>"
MARK_END="# <<< personal-assistant <<<"

existing=$(crontab -l 2>/dev/null || true)

# Strip any prior block between our markers
filtered=$(printf '%s\n' "$existing" | awk -v s="$MARK_START" -v e="$MARK_END" '
  BEGIN { inblock=0 }
  index($0, s) { inblock=1; next }
  index($0, e) { inblock=0; next }
  !inblock { print }
')

block=$(cat <<CRON
$MARK_START
$MORNING * * * cd "$REPO_DIR" && bash scripts/morning-brief.sh
$EVENING * * * cd "$REPO_DIR" && bash scripts/evening-wrap.sh
$MARK_END
CRON
)

printf '%s\n%s\n' "$filtered" "$block" | crontab -
echo "installed cron entries:"
echo "  morning: $MORNING (local)"
echo "  evening: $EVENING (local)"
echo
echo "View with: crontab -l"
echo "Uninstall: ./scripts/uninstall-scheduling.sh"
