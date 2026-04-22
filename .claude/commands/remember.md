---
description: Write a fact into the right context file.
argument-hint: "<fact to remember>"
---

Persist a fact the principal wants the team to remember.

Fact: $ARGUMENTS.

## Steps

1. Parse the fact. Classify into the right home:
   - **About the principal themselves** (preference, goal, constraint) → `context/profile/principal.md` or `context/profile/preferences.md`
   - **About a person** → `context/contacts.yaml` (new or updated entry), or into `context/relationships/gifts/<slug>.md` if gift-relevant
   - **About a family member / household** → `context/profile/family.md`
   - **About a nonprofit / board** → `context/profile/nonprofits.md` (index) or `context/nonprofits/<org>/`
   - **About a project** → the relevant `context/projects/<slug>/` file, or create one
   - **About voice/style** → `context/profile/voice-and-style.md`
   - **A recurring date** → `context/recurring.yaml`
2. If the classification is ambiguous, ask one question. *"Is this about you or about <person>?"*
3. Make a **surgical edit** — don't rewrite the file. Add a line, add a section, update a field. Preserve the header (`last_updated`, `updated_by`, `purpose`) and bump `last_updated`.
4. Confirm back in one sentence: *"Noted — added to <file>. Want to add anything else?"*
5. Log it:
   ```
   {"ts":"<now>","agent":"chief-of-staff","action":"remember","target":"<file>","autonomy":null,"outcome":"ok","note":"<short summary>"}
   ```
