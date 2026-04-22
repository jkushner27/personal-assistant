# scripts/

Scheduling and lifecycle scripts.

## Files

- `morning-brief.sh` — non-interactive run of `/brief`, writes to `briefings/daily/`
- `evening-wrap.sh` — non-interactive run of `/wrap`
- `install-launchd.sh` — macOS: installs launchd plists at 6:30 AM and 9:00 PM local
- `install-cron.sh` — Linux: adds crontab entries
- `install-task-scheduler.ps1` — Windows: creates Task Scheduler jobs (run in an elevated PowerShell)
- `uninstall-scheduling.sh` — removes scheduled jobs (macOS/Linux; Windows: re-run the PS1 with `-Uninstall`)

## Customizing times

Edit the time constants at the top of each install script. Defaults: 06:30 morning, 21:00 evening, all local time.

## Always-on persistent mode

Persistent mode is *not* a scheduled task — it's a `claude` session you keep open. To auto-launch a terminal with `claude` at login:

- **macOS:** System Settings → General → Login Items → add Terminal.app with a profile that runs `cd ~/personal-assistant && claude`.
- **Linux (GNOME/KDE):** add a `.desktop` file to `~/.config/autostart/`.
- **Windows:** Task Scheduler `"At logon"` trigger that launches Windows Terminal with a PS command, OR drop a shortcut to `wt.exe -d <path> claude` in `shell:startup`.

See the README for the honest comparison of scheduled vs. persistent mode (cost, reliability, feel).
