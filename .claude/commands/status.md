---
description: What each agent is tracking right now.
---

Show a compact status across the team.

## Steps

1. Scan:
   - `drafts/` — pending approvals, with agent + one-line subject + age in days
   - `context/projects/` — active projects, last-updated dates
   - `context/travel/` — upcoming trips within the next 60 days
   - `context/nonprofits/<org>/open-items.md` for each org — counts of open items
   - `context/communications-followups.md` — who the principal owes a reply to
   - `context/relationships/followups.md` — upcoming birthdays/anniversaries, weak-tie reach-outs queued
   - Most recent entries in `logs/actions.jsonl` (last 24h)

2. Produce a one-page readable view. Sections:

```
# Status — <date / time>

## Pending approval (<n>)
- <draft> — <agent> — <age>

## In motion
- **Projects:** <list with short status>
- **Trips:** <upcoming within 60 days>
- **Nonprofits:** <open-item counts per org>

## Follow-up queues
- You owe replies to: <names, count>
- Relationships watchlist (next 14 days): <upcoming dates>

## Autonomy (current)
<snapshot of context/autonomy.yaml, one line per domain>

## Recent activity
<3–5 lines from logs/actions.jsonl, human-readable>
```

Keep it tight. If a section is empty, omit it entirely.
