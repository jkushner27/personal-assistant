---
description: Hand a drafting task to the Communications agent.
argument-hint: "<what to draft — audience, purpose, any key points>"
---

Delegate a drafting task to the `communications` agent.

Brief to pass through: $ARGUMENTS.

## Steps

1. If the argument is vague ("draft something to Sarah"), ask one clarifying question: "What's the ask / news / tone?" Do not proceed with a fabricated context.
2. Invoke the `communications` agent via the Task tool with:
   - The full description
   - The relevant contact from `context/contacts.yaml` if known
   - Any related context (recent threads, prior drafts)
3. The `communications` agent writes a draft into `drafts/YYYY-MM-DD-communications-<slug>.md`.
4. Report back: file path, one-sentence summary of the draft's shape, and the single most important thing the principal should check when reviewing (usually: tone, specific commitment made, a number).

## Do not

Send anything. Drafting is draft-only by default; sending requires explicit approval.
