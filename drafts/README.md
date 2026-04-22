# drafts/

Outbound content waiting for your review. One file per draft.

## Naming

`YYYY-MM-DD-<agent>-<slug>.md`

Example: `2026-04-21-communications-reply-to-sarah.md`

## Shape

Every draft starts with a small header so you can triage at a glance:

```yaml
---
to: "<recipient(s)>"
channel: "<email | imessage | whatsapp | slack | other>"
agent: "<agent-name>"
autonomy_at_creation: <1-4>
why_in_drafts: "<one line — 'new commitment', 'tone-sensitive', 'asked for $', etc.>"
status: "pending"   # pending | approved | rejected | sent
---
```

Body below is the draft itself. Nothing leaves this folder without your explicit approval unless the relevant domain's autonomy is Level 3+ AND the draft is in a pre-approved category.

## Approving

Tell the Chief of Staff: `"send the draft to sarah"` or `"approve the board follow-up draft"`. The agent marks it `sent`, moves it (optional), and logs to `logs/actions.jsonl`.
