---
description: Weekly planning session.
argument-hint: "[week-of YYYY-MM-DD]"
---

Run a weekly planning session.

Target week: $ARGUMENTS (if provided), else the upcoming Monday–Sunday.

## Steps

1. Read `context/profile/principal.md` and `context/profile/preferences.md`.
2. Read last week's evening wraps — surface carryovers.
3. Pull the upcoming week's calendar via the `calendar` agent.
4. Pull known commitments from the `nonprofit`, `family`, `projects`, `travel`, `health` agents in parallel.
5. Identify focus-block opportunities and protect them.
6. Identify the **one or two outcomes that define a successful week** — ask the principal if unclear.

## Output

`briefings/weekly/YYYY-Www.md` (ISO week number), structured as:

```
# Week of <Mon date> – <Sun date>

## The outcome(s) that define a good week

1. …
2. …

## Where your time is already spoken for

<compact calendar view>

## Where the gaps are

<focus-block suggestions, tentative holds>

## By domain

### Non-profit / board
### Family
### Health
### Projects
### Travel
### Relationships

## Risks

- …

## Proposed protected blocks

- <day> <time> — <for what>
```

## Tone

This is a planning conversation, not a dump. Be willing to push back: *"You have three Thursday meetings that are each doable and none of which you'd call high-leverage. Want me to propose moving two?"*
