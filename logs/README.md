# logs/

Audit trail. Gitignored by default.

- `actions.jsonl` — append-only, one JSON record per non-trivial agent action. Written by the `PostToolUse` hook in `.claude/settings.json` and by agents explicitly when they take external-facing actions.
- `decisions.md` — narrative log of judgment calls. When an agent chose between real alternatives, it leaves a short paragraph here so you can audit reasoning, not just activity.

## Record shape (`actions.jsonl`)

```json
{"ts":"2026-04-21T09:14:02.113Z","agent":"communications","action":"draft","target":"sarah@example.com","autonomy":2,"outcome":"drafted","note":"tone-sensitive reply to board-candidate intro"}
```

## When to read this

- Raising an autonomy level — scan a week of actions first.
- Something went sideways — find the action, then the decision note.
- Weekly review — `grep '"outcome":"sent"'` for everything that went out last week.
