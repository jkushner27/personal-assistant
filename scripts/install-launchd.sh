#!/usr/bin/env bash
# macOS: install launchd plists for scheduled morning brief + evening wrap.
#
# Usage:  ./scripts/install-launchd.sh
# Uninstall:  ./scripts/uninstall-scheduling.sh

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
LAUNCH_DIR="$HOME/Library/LaunchAgents"

# ---- edit these if you want different times ----
MORNING_HOUR=6
MORNING_MIN=30
EVENING_HOUR=21
EVENING_MIN=0
# -------------------------------------------------

mkdir -p "$LAUNCH_DIR"

write_plist() {
  local label=$1 script=$2 hour=$3 minute=$4
  local path="$LAUNCH_DIR/$label.plist"
  cat > "$path" <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>Label</key><string>$label</string>
  <key>ProgramArguments</key>
  <array>
    <string>/bin/bash</string>
    <string>$REPO_DIR/scripts/$script</string>
  </array>
  <key>WorkingDirectory</key><string>$REPO_DIR</string>
  <key>StartCalendarInterval</key>
  <dict>
    <key>Hour</key><integer>$hour</integer>
    <key>Minute</key><integer>$minute</integer>
  </dict>
  <key>StandardOutPath</key><string>$REPO_DIR/logs/scheduled.log</string>
  <key>StandardErrorPath</key><string>$REPO_DIR/logs/scheduled.log</string>
  <key>RunAtLoad</key><false/>
</dict>
</plist>
PLIST
  launchctl unload "$path" 2>/dev/null || true
  launchctl load "$path"
  echo "installed: $path ($hour:$(printf %02d $minute))"
}

write_plist "com.personalassistant.morningbrief" "morning-brief.sh" "$MORNING_HOUR" "$MORNING_MIN"
write_plist "com.personalassistant.eveningwrap"  "evening-wrap.sh"  "$EVENING_HOUR" "$EVENING_MIN"

echo
echo "Done. To uninstall: ./scripts/uninstall-scheduling.sh"
echo "Logs will land in: $REPO_DIR/logs/scheduled.log"
