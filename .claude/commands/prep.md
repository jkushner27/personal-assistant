---
description: Build a pre-meeting brief for a specific meeting.
argument-hint: "<meeting description — who, when, what>"
---

Build a pre-meeting brief.

Meeting: $ARGUMENTS.

## Steps

1. If the meeting is in the principal's calendar, pull details via the `calendar` agent.
2. Identify the domain — board/org → `nonprofit`; project → `projects`; personal/relationship → `relationships`; medical → `health`. Delegate to that agent.
3. The owning agent produces a brief with:
   - **Who's there** — names, roles, one line each on what they care about
   - **What's been said before** — prior thread summaries, prior commitments
   - **Open threads** — what's outstanding with each person
   - **The ask or the news** — what this meeting is actually about
   - **Three questions worth asking** — sharp, not generic
4. Write to the appropriate folder:
   - Nonprofit: `context/nonprofits/<org>/prep-YYYY-MM-DD-<slug>.md`
   - Project: `context/projects/<slug>/prep-YYYY-MM-DD-<meeting>.md`
   - Other: `context/prep/YYYY-MM-DD-<slug>.md`
5. Report back: file path + one sentence on the single thing the principal should know walking in.

## Tone

Prose with embedded facts. Not a slide deck. One page if possible.
