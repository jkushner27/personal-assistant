# context/

Everything the team knows about you lives here. Read-write for the agents, read-only for most of it unless an agent is updating something it learned.

## What goes where

- `profile/` — who you are, who's around you, how you like to work. Populated by `/onboard`.
- `autonomy.yaml` — how much latitude each domain has. Change with `/autonomy <domain> <level>`.
- `contacts.yaml` — structured contact book. Agents append as they meet new people.
- `recurring.yaml` — birthdays, anniversaries, annual deadlines. Morning brief uses this.
- `nonprofits/<org-slug>/` — per-org files (board packets, meeting notes, donor lists). Created by the `nonprofit` agent.
- `projects/<project-slug>/` — per-project files. Created by the `projects` agent.
- `travel/<trip-slug>/` — per-trip files. Created by the `travel` agent.

## File header convention

Every markdown file starts with:

```yaml
---
last_updated: "YYYY-MM-DD"
updated_by: "agent-name"
purpose: "one-line description of what this file is for"
---
```

Agents maintain that header on every edit.

## Privacy note

This folder holds personal data. `.gitignore` already excludes the per-org / per-project / per-trip subfolders. After onboarding, consider uncommenting the profile-level entries in the root `.gitignore` too, or encrypting with git-crypt / age if you plan to push this repo anywhere.
