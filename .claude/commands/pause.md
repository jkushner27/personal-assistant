---
description: Pause the persistent (always-on) loop.
---

Pause the persistent loop if one is running.

## Steps

1. Create (or update) `context/.loop-state.yaml`:
   ```yaml
   state: paused
   paused_at: "<ISO8601 now>"
   paused_by: principal
   ```
2. Acknowledge: *"Paused. Standing checks are off until you tell me to resume. You can still ask me anything — this only stops the autonomous watch cycle."*
3. Append to `logs/actions.jsonl`:
   ```
   {"ts":"<now>","agent":"chief-of-staff","action":"loop_pause","target":"","autonomy":null,"outcome":"ok","note":""}
   ```

## Note

This is a signal to the *Chief of Staff's behavior*, not a system-level process. If the principal is running scheduled mode (cron / launchd / Task Scheduler), those jobs are separate — `/pause` does not affect them. To stop scheduled jobs, use the uninstall script in `scripts/`.
