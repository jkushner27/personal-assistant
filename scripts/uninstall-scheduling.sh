#!/usr/bin/env bash
# Remove scheduled morning brief + evening wrap (macOS launchd or Linux cron).
# For Windows, run: powershell -File .\scripts\install-task-scheduler.ps1 -Uninstall

set -euo pipefail

case "$(uname -s)" in
  Darwin)
    LAUNCH_DIR="$HOME/Library/LaunchAgents"
    for label in com.personalassistant.morningbrief com.personalassistant.eveningwrap; do
      plist="$LAUNCH_DIR/$label.plist"
      if [[ -f "$plist" ]]; then
        launchctl unload "$plist" 2>/dev/null || true
        rm "$plist"
        echo "removed $plist"
      fi
    done
    ;;
  Linux)
    MARK_START="# >>> personal-assistant >>>"
    MARK_END="# <<< personal-assistant <<<"
    existing=$(crontab -l 2>/dev/null || true)
    filtered=$(printf '%s\n' "$existing" | awk -v s="$MARK_START" -v e="$MARK_END" '
      BEGIN { inblock=0 }
      index($0, s) { inblock=1; next }
      index($0, e) { inblock=0; next }
      !inblock { print }
    ')
    printf '%s\n' "$filtered" | crontab -
    echo "removed personal-assistant cron block"
    ;;
  *)
    echo "Platform $(uname -s) not supported by this script."
    echo "For Windows: powershell -File .\\scripts\\install-task-scheduler.ps1 -Uninstall"
    exit 1
    ;;
esac

echo "done."
