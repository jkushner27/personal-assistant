---
description: Hand a research task to the Research agent.
argument-hint: "<topic> [--depth quick|brief|memo|deep]"
---

Delegate a research task to the `research` agent.

Topic / question: $ARGUMENTS.

## Steps

1. Parse the depth flag if present; default to `brief`.
2. If the topic is too broad to research well, ask one clarifying question: *"What decision or question is this for?"* The principal's real need shapes what "done" looks like.
3. Invoke the `research` agent via Task with the topic, depth, and context of what the output is for.
4. The `research` agent writes to `research/YYYY-MM-DD-<slug>.md` following the shape in `research/README.md`.
5. Report back: file path, TL;DR in one or two sentences, any notable uncertainty.

## Quality expectations

Sources cited. Uncertainty named. TL;DR up top so the principal can stop reading after three sentences.
