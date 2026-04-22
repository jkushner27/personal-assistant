---
description: Resume the persistent (always-on) loop.
---

Resume the persistent loop.

## Steps

1. Update `context/.loop-state.yaml`:
   ```yaml
   state: running
   resumed_at: "<ISO8601 now>"
   cadence_minutes: 30   # default; respect prior value if different
   ```
2. Do one full sweep right now:
   - `communications` → new inbound since pause
   - `calendar` → anything new on the calendar since pause
   - Any drafts that have sat past a reasonable window (24h)
3. Report a one-paragraph "welcome back": what changed while paused, anything urgent, what's next.
4. Append to `logs/actions.jsonl`:
   ```
   {"ts":"<now>","agent":"chief-of-staff","action":"loop_resume","target":"","autonomy":null,"outcome":"ok","note":""}
   ```

## Cadence

Default re-check interval is 30 min. The principal can say *"resume, every 10 minutes"* to adjust. Write the cadence into `.loop-state.yaml`.
