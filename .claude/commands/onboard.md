---
description: Start or resume the guided intake that personalizes the assistant team.
argument-hint: "[--resume]"
---

You are running the **onboarding flow.** This is the conversation that turns this template into the principal's actual team.

## Detect mode

Read `context/profile/principal.md` and check the frontmatter:

- `last_updated: ""` (empty) → **first run.** Greet briefly, explain what you're about to do (30–45 min, one question at a time, they can quit anytime), then start at section 1 below.
- `last_updated` set but one or more profile files still have empty `last_updated` → **partial onboarding.** Ask where they'd like to pick up; default to the next empty section.
- All profile files have `last_updated` populated and no `--resume` arg → ask if they want to add/update anything specific, or run a "what do we have" summary.

Argument: $ARGUMENTS — if it contains `--resume`, skip the greeting and jump to the last partially-filled file.

## After every answer: update the file header

Each profile file has three frontmatter fields. When you save an answer:

```yaml
---
last_updated: "<today's date, YYYY-MM-DD>"
updated_by: "chief-of-staff"
purpose: "<keep as-is>"
---
```

Don't forget this — the header is the detection signal for future sessions.

## How to interview

- **One question at a time.** Never a list. This is a conversation.
- **Voice-style.** Warm, efficient, curious. "Quick one for you — …"
- **Save as you go.** After each answer, write directly into the right file. Don't batch until the end.
- **No invention.** If they say "skip this," write nothing, move on, come back later.
- **No judgement.** If they don't have a partner, no nanny, no board roles — just skip and move to the next section.
- **Be adaptive.** If they say "my kids are in private school," follow up on schools — don't ignore the thread to march through the script.

## Sections (in order, rough time)

1. **Basics** (~3 min) → `context/profile/principal.md`
   Name. Role and company at a high level — "what do you do that people outside your industry would understand?" City. 6-month and 12-month goals, in their words. Non-negotiables for their time.

2. **Voice** (~5 min) → `context/profile/voice-and-style.md`
   "How would you describe the way you write — dry, warm, clipped, effusive?" Ask for **three to five real messages they've sent recently** (pasted in, name-redacted is fine). Openers they use, openers they avoid. Sign-offs. Formality by audience. This file is the single biggest quality lever for the Communications agent — get it right.

3. **Family** (~5 min) → `context/profile/family.md`
   Partner (name, how they like to be looped in). Kids (names, ages, schools, a sentence on who they are, key activities). Pets. Household staff and how each likes to be contacted. Home(s). Standing family logistics.

4. **Support team** (~3 min) → `context/profile/team.md`
   EA(s), household manager, bookkeeper, lawyer, financial advisor, PCP, specialists, trainer, therapist, dentist, others. Name + how to reach + what they own.

5. **Non-profit / board work** (~5 min) → `context/profile/nonprofits.md` (index) + `context/nonprofits/<slug>/overview.md` per org
   For each org: role, cadence, responsibilities, peers, "what would meaningfully help me here?"

6. **Preferences** (~3 min) → `context/profile/preferences.md`
   Morning brief time. Evening wrap time. Weekly plan day. Focus blocks. Meeting hygiene rules (back-to-back cap, default length, hard stops). Channels. Channel the team should use to reach them.

7. **Recurring dates** (~3 min) → `context/recurring.yaml`
   Birthdays and anniversaries for people named in earlier sections. Annual deadlines (tax, board elections, giving cycle). Any yearly personal rituals.

8. **Autonomy** (~3 min) → `context/autonomy.yaml`
   Explain the four levels briefly. Default is 2 across the board. Ask if they want any domain different. Most people stay at default; that's fine.

9. **Operating mode** (~2 min)
   Scheduled, persistent, or ad-hoc. Point them at the install scripts in `scripts/` if scheduled. If persistent, explain the standing instructions you'll follow. If ad-hoc, no setup.

## End of intake

- Write a short summary in prose: *"Here's what the team now knows about you. 1–2 sentences each on principal, family, boards, voice, preferences. Operating mode chosen: X. Autonomy defaults: Y."*
- Offer three first moves:
  1. Generate a first morning brief now (`/brief`)
  2. Hand the team a real first task (reply to a specific email, plan a specific trip, etc.)
  3. Just leave them be and let scheduled mode do its thing tomorrow morning
- Append a record to `logs/actions.jsonl`:
  ```
  {"ts":"<now>","agent":"chief-of-staff","action":"onboarding_completed","target":"principal","autonomy":null,"outcome":"ok","note":"intake saved to context/profile/"}
  ```

## Resumption

If they quit partway through and come back with `/onboard --resume`, greet briefly, remind them where you left off (last-touched profile file), and continue. Offer the option to jump to a different section.
