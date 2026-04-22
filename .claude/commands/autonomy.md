---
description: View or change autonomy levels per domain.
argument-hint: "[domain] [level]"
---

Handle autonomy changes. Argument: $ARGUMENTS.

## Cases

**No arguments:** Print current autonomy state.
- Read `context/autonomy.yaml`.
- Display the defaults, per-domain levels, and pre-approved categories as a short readable summary (not raw YAML).
- Remind the principal that the defaults are Level 2 and explain briefly what the levels mean.

**One argument (domain only):** Show current level for that domain and briefly what it means in practice.

**Two arguments (domain level):** Change the level.
- Validate: level must be 1–4; domain must match one in `autonomy.yaml`.
- Update `context/autonomy.yaml` — **surgical edit only**, don't rewrite the file; preserve comments.
- Confirm the change in one sentence. Name one concrete thing that will change as a result.
- Append to `logs/actions.jsonl`:
  ```
  {"ts":"<now>","agent":"chief-of-staff","action":"autonomy_change","target":"<domain>","autonomy":<new-level>,"outcome":"ok","note":"was <old-level>"}
  ```
- Add an entry to `logs/decisions.md` **only if** the change is to Level 3 or 4 (significant trust extension).

## Guidance to the principal if they try to jump to Level 4 cold

Push back once: *"Before we go to 4 on communications, can I suggest staying at 2 for another week so I can build a voice sample? Level 4 without a good voice file means drafts that don't sound like you."* If they still want it, do it.
