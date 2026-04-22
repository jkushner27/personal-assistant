# context/projects/

One subfolder per active personal project or multi-step initiative. Created by the `projects` agent.

Examples: home renovation, buying a second property, publishing a personal essay, a recurring household-ops rhythm, tax season, an annual charitable giving cycle.

Suggested shape per project — `context/projects/<slug>/`:

- `overview.md` — what this is, desired outcome, constraints, deadlines
- `plan.md` — milestones and next actions
- `log.md` — running log of what happened when
- `contacts.md` — people involved (subset pulled from `contacts.yaml`)

**Finance / bills note:** Until we split out a dedicated finance agent, the `projects` agent handles bills, subscriptions, tax prep, and recurring financial ops. It never executes transactions — it reminds, drafts, and prepares. See `.claude/agents/projects.md`.
