---
description: Pull everything we know about a person.
argument-hint: "<name or contact id>"
---

Retrieve context about a person.

Query: $ARGUMENTS.

## Steps

1. Search `context/contacts.yaml` for a match (by name, partial name, or id).
2. Search the whole `context/` tree for other mentions via Grep — nonprofit folders, project folders, prior briefings.
3. Search `drafts/` for recent drafts to/about them.
4. Search `logs/actions.jsonl` for recent interactions.
5. Synthesize into a short profile:
   - **Who they are** — role, org, relationship to principal
   - **Recent context** — last touchpoint, open threads, current state of the relationship
   - **Anything the principal should remember** — preferences, family, upcoming events
   - **Proposed next action, if any** — e.g. "birthday in 10 days; gift ideas in context/relationships/gifts/<slug>.md"

## If no match

Say so. Do not invent. Offer: *"I don't have <name> in contacts yet. Want to tell me about them so I can add them?"*
