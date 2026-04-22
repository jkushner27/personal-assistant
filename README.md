# Personal Assistant — a multi-agent chief-of-staff team

A foundation template for a Claude Code-based personal assistant team. One orchestrator (the Chief of Staff) and ten specialists that manage your personal life and outside-the-day-job work — non-profits, board roles, family, travel, relationships, research, projects. They anticipate, prepare, protect attention, and raise the quality of everything that touches you.

This repo is a **template**. Nothing here knows anything about you yet. A guided onboarding flow populates everything on first run in about 30–45 minutes.

---

## Quick start

### 1. Prerequisites

- [Claude Code](https://claude.com/claude-code) installed and authenticated (`claude --version` should work)
- This repository cloned locally — ideally to a location *you control* and *don't push to a shared remote*
- Optional but recommended: Node.js 20+ (the audit-log hook uses `node`)
- Optional: API credentials for any integrations you want (Gmail, Google Calendar, Notion, Todoist — all pluggable, none required)

### 2. First prompt

Open a terminal in this directory and run `claude`. When the session starts, type:

```
/onboard
```

That's it. The Chief of Staff takes it from there — a conversational, one-question-at-a-time interview that populates `context/profile/`. Quit anytime; resume with `/onboard --resume`.

If you'd rather just talk first and onboard later, say something like *"Tell me what you can do and what you'd need from me to do it well."* The Chief of Staff will give you the tour and offer onboarding at the end.

### 3. After onboarding

Once the interview's done, you have a few good first moves:

- `/brief` — generate your first morning brief right now
- `/plan` — do a weekly plan for the week ahead
- Hand them a real problem: *"Draft a reply to the email I'm about to paste"*, *"Plan my trip to Austin next month"*, *"I need a brief on [nonprofit] before Thursday's board meeting."*

---

## What onboarding covers

The /onboard flow asks about, in roughly this order:

1. **You.** Name, role and company (high level only — the agents don't need details about your day job), where you live, goals over the next 6 and 12 months, and the non-negotiables for your time.
2. **The people around you.** Partner, kids, pets, household staff — and the professional team: EAs, bookkeeper, lawyer, doctor, trainer, etc.
3. **Your non-profit / board commitments.** One at a time — org, role, cadence, peers, what would actually help.
4. **Your voice.** Three to five real messages you've sent (redact as needed), how you open and sign off, words you avoid. This is what makes drafts sound like you.
5. **Operating preferences.** Briefing times, focus blocks, channels, meeting hygiene rules.
6. **Recurring dates.** Birthdays, anniversaries, annual deadlines.
7. **Autonomy.** How much latitude you want the team to have — defaults to Level 2 across the board, adjustable per domain.
8. **Operating mode.** Scheduled (morning / evening runs), persistent (always-on session), or ad-hoc (just open Claude Code when you need it).

Each answer is saved to a file in `context/profile/` as you go. If you need to stop, close the session — your work is saved. Resume with `/onboard --resume`.

---

## The agent team

| Agent | Role | Model |
|---|---|---|
| `chief-of-staff` | Orchestrator. Front door for everything. Owns morning brief, evening wrap, synthesis. | Opus |
| `communications` | Inbound triage, drafts in your voice, follow-up ledger. | Opus |
| `calendar` | Scheduling, conflict detection, focus-block protection, pre-meeting briefs. | Sonnet |
| `nonprofit` | Board prep, memos, donor follow-ups, per-org context. | Opus |
| `travel` | Trips end-to-end: itinerary, dossier, packing, logistics. | Sonnet |
| `family` | Household, kids, pets, staff, school, family-medical logistics. | Sonnet |
| `health` | Training plan, appointments, wearables summary, pre-appointment prep. | Sonnet |
| `relationships` | Birthdays, anniversaries, gift ideas, weak-tie maintenance. | Sonnet |
| `research` | Reading queue, briefs, article summaries, fact-checks. | Opus |
| `projects` | Personal projects, multi-step initiatives, **bills & finance** (until split out). | Sonnet |

**Model rationale:** Opus for the agents whose work is tone-sensitive or synthesis-heavy (voice-matching drafts, board-quality memos, research analysis, and the orchestrator's cross-domain judgment). Sonnet for the rest, which are more structured. You can edit the `model:` line in any `.claude/agents/*.md` file to change.

You almost always talk to the **Chief of Staff**. It routes to specialists automatically. You *can* invoke a specialist directly (e.g. `Use the calendar agent to find me three 90-min blocks next week for deep work`) but you rarely need to.

---

## Slash commands

All commands live in `.claude/commands/`. Key ones:

| Command | What it does |
|---|---|
| `/onboard` | Run or resume guided intake |
| `/brief` | Morning brief now |
| `/wrap` | Evening wrap now |
| `/plan` | Weekly planning session |
| `/autonomy [domain] [level]` | View or change autonomy per domain |
| `/draft [what]` | Ask Communications to draft something |
| `/research [topic]` | Hand a research task to Research |
| `/prep [meeting]` | Calendar builds a pre-meeting brief |
| `/trip [destination] [dates]` | Travel scaffolds an itinerary |
| `/who [name]` | Pull everything we know about a person |
| `/remember [fact]` | Write a fact into the right file |
| `/status` | What each agent is tracking right now |
| `/pause` / `/resume` | Halt and restart the always-on loop |

---

## Default settings

| Setting | Default | Where it lives |
|---|---|---|
| Autonomy — global | **Level 2** (act low-stakes, escalate judgment) | `context/autonomy.yaml` |
| Autonomy — nonprofit, health | **Level 1** (draft only) | `context/autonomy.yaml` |
| Autonomy — research | **Level 3** (act freely, report after) | `context/autonomy.yaml` |
| Morning brief | 06:30 local | scheduling script |
| Evening wrap | 21:00 local | scheduling script |
| Weekly plan | Sunday 17:00 local | scheduling script |
| Briefing format | Markdown files in `briefings/` | `scripts/morning-brief.sh` |
| Operating mode | Scheduled (recommended) | scheduling scripts |
| Audit log | `logs/actions.jsonl` + `logs/decisions.md` | hook in `.claude/settings.json` |
| Pre-approved outbound categories | Calendar confirms, polite declines, acknowledgments, FYI forwards | `context/autonomy.yaml` |

## Things you can toggle

- **Autonomy per domain** — `/autonomy calendar 3` raises Calendar to "act freely." `/autonomy` alone shows current levels.
- **Briefing cadence and time** — edit the time constants at the top of the install scripts before running them, or re-run after editing.
- **Operating mode** — you're never locked in. Run `scripts/install-*` for scheduled, just keep a `claude` session open for persistent, or do neither for ad-hoc.
- **Model per agent** — edit `model:` in any `.claude/agents/*.md`. Valid values: `opus`, `sonnet`, `haiku`, or `inherit`.
- **Specialist tool access** — tighten or widen the `tools:` line in an agent file.
- **Pre-approved categories** — the list of things agents can send autonomously at Level 3+. See `context/autonomy.yaml`.
- **Focus blocks and meeting hygiene** — `context/profile/preferences.md`.
- **Integrations** — see next section.

---

## Integrations

None are required. The team is fully useful with just the filesystem, web search, and web fetch (built into Claude Code). Integrations make it *better* — agents can read your actual inbox, update your actual calendar, pull from your actual Notion vault.

All integrations are **pluggable via MCP servers** (Model Context Protocol). Stubs are in `.claude/settings.json` under the `_integrations_guide` block. To add one:

1. **Install the MCP server** (most are `npx` one-liners).
2. **Uncomment the relevant block** in `.claude/settings.json` and move it out of `_integrations_guide` into a top-level `mcpServers` key.
3. **Set credentials** in your shell profile as environment variables — **never in this file**, which is committed.
4. **Restart the `claude` session.** Run `/status` to confirm the integration is visible.

Commonly useful:

- **Gmail + Google Calendar** — the primary bridge for most users. Enables real inbox triage and calendar writes.
- **Notion** — if you use Notion, pointing the team at your vault gives it a knowledge base.
- **Obsidian** — no MCP needed; just point your vault at `context/` and you have a two-way editor on top.
- **Todoist / Things / Asana** — task syncing so nothing falls out of the agents' scope.
- **iMessage / WhatsApp bridges** — finicky to set up. Read-only bridges are safer. Document the specific bridge you use in `context/profile/preferences.md`.

Web search and web fetch work out of the box — Research uses them heavily.

---

## Operating modes

Pick one. You can switch anytime.

### Scheduled (recommended)

Cron-style jobs that run `/brief` at 6:30 AM and `/wrap` at 9:00 PM. Reliable, cheap, doesn't require keeping anything open.

**macOS:** `./scripts/install-launchd.sh`
**Linux:** `./scripts/install-cron.sh`
**Windows:** Run an elevated PowerShell and execute `scripts\install-task-scheduler.ps1`

Uninstall cleanly: `./scripts/uninstall-scheduling.sh` on macOS/Linux, or `scripts\install-task-scheduler.ps1 -Uninstall` on Windows.

### Persistent

An open `claude` session you leave running. The Chief of Staff has standing instructions to re-check watch-items periodically and surface only items that clear an urgency bar. Feels more alive; costs more tokens; can drift if you leave it up for days.

Launch it, then say *"Begin persistent mode. Check watch-items every 30 minutes."* Pause with `/pause`, resume with `/resume`. There is no separate install step.

To auto-launch a terminal with `claude` on login, see `scripts/README.md`. **Task Scheduler can trigger the auto-launch; it is not the loop itself.**

### Ad-hoc

Do nothing special — just open `claude` when you need the team. Everything works the same way; you just don't get scheduled briefings.

---

## Safety considerations

**Read this section.** The autonomy model is the main safety control; the specific protections below apply regardless.

### What the team will *never* do (hard prohibitions, all autonomy levels)

- Execute financial transactions — no transfers, no payments, no trading, no signing up for paid services
- Access passwords or account credentials
- Create accounts on your behalf
- Modify sharing permissions on your own documents
- Transmit your PII to external services or LLM providers beyond what an approved action explicitly requires
- Send an outbound message without your approval, except in the narrow case where (a) the domain's autonomy is **Level 3+** *and* (b) the message fits a **pre-approved category** (routine calendar confirms, polite declines, simple acknowledgments, FYI forwards)

These are absolute. The Chief of Staff will refuse and ask you to act yourself, even if you say *"just do it."*

### What you control

- **Autonomy levels** (`context/autonomy.yaml`). Default Level 2 across the board means "act on low-stakes things, escalate anything with judgment." Raising a domain to 3 or 4 is a real decision — do it after a week of watching the team's work, not before.
- **Pre-approved categories** — same file. Narrow by design. Broaden only when you've seen the team nail the tone for a while.
- **Integrations** — you decide what MCPs connect. The team is fully functional without any external integration.

### Local data

- `.gitignore` excludes `briefings/`, `drafts/`, `research/`, `logs/`, and per-org/project/trip subfolders inside `context/`.
- After onboarding, your **profile files** (`context/profile/*.md`, `contacts.yaml`, `recurring.yaml`) contain personal data. They are *not* ignored by default so that the template's "first-run" detection works. **Before pushing this repo anywhere**, uncomment the profile-level entries in the root `.gitignore` — or better, encrypt with [git-crypt](https://github.com/AGWA/git-crypt) or [age](https://github.com/FiloSottile/age).
- No secrets belong in `.claude/settings.json`. Use environment variables, or a gitignored `.claude/settings.local.json`.

### Audit trail

- Every write, edit, web fetch, and web search automatically appends a record to `logs/actions.jsonl` via a `PostToolUse` hook.
- Agents write narrative decision notes to `logs/decisions.md` when they chose between real alternatives.
- Before you raise an autonomy level, scan a week of `actions.jsonl`. If anything surprises you, don't raise.

### Things to verify before you trust the team

- Confirm `/status` shows the agents as expected.
- Run one `/brief` manually and read it carefully.
- Draft one sensitive reply and read it carefully. If tone is off, add examples to `voice-and-style.md`.
- Trigger a scheduled run manually (not at the scheduled time) to confirm the scheduler works end-to-end.

---

## Customization pointers

- **Change how morning brief is structured** — edit `.claude/commands/brief.md` and/or `briefings/README.md`'s quality bar.
- **Change agent behavior** — edit the relevant `.claude/agents/<agent>.md`. The system prompt there is the contract.
- **Change the orchestrator's contract** — `CLAUDE.md` at the repo root.
- **Split finance out from projects later** — create `.claude/agents/finance.md`, move the finance section out of `projects.md`, add a `finance` entry to `autonomy.yaml`. That's it.
- **Add a new domain (e.g. a hobby or side-venture)** — add a folder under `context/`, add an entry in `autonomy.yaml`, and either add a new specialist or give an existing one a pointer to the new folder.

---

## Project layout

```
.
├── CLAUDE.md                    # root orchestration contract, loaded every session
├── README.md                    # this file
├── .gitignore
├── .claude/
│   ├── agents/                  # 10 specialist definitions
│   ├── commands/                # slash commands
│   └── settings.json            # MCP + hooks
├── context/                     # what the team knows about you
│   ├── profile/                 # who you are, who's around you, how you work
│   ├── autonomy.yaml
│   ├── contacts.yaml
│   ├── recurring.yaml
│   ├── nonprofits/              # per-org folders (created during use)
│   ├── projects/                # per-project folders
│   └── travel/                  # per-trip folders
├── briefings/                   # daily & weekly outputs
├── drafts/                      # outbound drafts awaiting review
├── research/                    # research outputs
├── logs/                        # audit log + decisions log
└── scripts/                     # scheduling scripts
```

Every folder has its own README with detail.

---

## Design intent

The original design brief is saved verbatim at [`docs/design-brief.md`](docs/design-brief.md) for transparency. If anything in this repo feels unclear, that's the intent it was built against.

## Philosophy

- **The principal's time is the scarce resource.** Every design choice should minimize their cognitive load.
- **Act when safe, escalate when in doubt.** The default is Level 2 for a reason.
- **No silent guesses.** When context is missing, ask — one question at a time — or flag the gap.
- **Voice-style tone.** If a draft sounds like a board deck, rewrite it.
- **Log everything.** Trust is built on an auditable trail.

When in doubt, ask the Chief of Staff *"what would you do here and why?"* It'll tell you.
