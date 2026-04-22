---
description: Evening wrap — close out today.
---

Generate the evening wrap for today.

## Steps

1. Read today's morning brief at `briefings/daily/YYYY-MM-DD-morning.md` (if exists).
2. Read today's entries in `logs/actions.jsonl` — everything the team did today.
3. Check `drafts/` for drafts still pending approval.
4. Delegate in parallel:
   - `calendar` → calendar shifts since the morning brief + tomorrow's shape
   - `communications` → what went out, what came in, what's pending
   - The domain agents relevant to today's work → what closed, what's next

## Structure

```
# Evening wrap — <day>, <date>

## What got done

- …

## What I acted on autonomously (and why)

- …

## Pending approval

- <file in drafts/> — <one-line why it's waiting>

## Calendar shifts since this morning

- …

## Prep needed for tomorrow

- …

## One question for you, if any

<one clear question, or omit the section>
```

## Tone

Prose where natural. A real wrap-up conversation, not a status report. Brevity over completeness.

## After writing

Append to `logs/actions.jsonl`:
```
{"ts":"<now>","agent":"chief-of-staff","action":"evening_wrap","target":"<date>","autonomy":null,"outcome":"ok","note":""}
```
