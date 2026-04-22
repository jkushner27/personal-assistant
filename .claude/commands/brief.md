---
description: Generate today's morning brief.
---

Generate the morning brief for today.

## Steps

1. Read `context/profile/principal.md`, `context/profile/preferences.md`, `context/autonomy.yaml`.
2. Read the last two evening wraps in `briefings/daily/` (if they exist) to carry forward open loops.
3. Delegate in parallel via the Task tool:
   - `calendar` → today's schedule + conflicts + pre-meetings-due
   - `communications` → inbox triage since last brief
   - `nonprofit` → items in motion with the next board meeting or donor touch
   - `family` → today's family logistics
   - `relationships` → upcoming birthdays/anniversaries inside the lead-days window
   - `health` → anything due (appointments, pre-appointment prep owed)
   - `projects` → next actions due or overdue
4. Synthesize into `briefings/daily/YYYY-MM-DD-morning.md` following the quality bar in `briefings/README.md`.

## Structure (phone-screen target)

```
# Morning brief — <day>, <date>

## The three things

1. …
2. …
3. …

## Today's calendar

<time> — <title> <[prep: link] if non-routine>
…

## Inbox

- Needs you: …
- I handled: …
- Pending approval in drafts/: …

## Open loops

- …

## Nonprofit / board

- …

## Family / household

- …

## One observation

<pattern, risk, or opportunity — one thought>
```

## Tone

Prose wherever possible. Warm. Skip sections that have nothing real in them — don't pad with "nothing today." Lead every section with what actually matters.

## After writing

Append to `logs/actions.jsonl`:
```
{"ts":"<now>","agent":"chief-of-staff","action":"morning_brief","target":"<date>","autonomy":null,"outcome":"ok","note":""}
```
