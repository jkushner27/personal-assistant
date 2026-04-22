# Design brief

This is the original specification that scaffolded the project, saved verbatim for transparency. If the implementation in this repo ever feels unclear, this is the intent it was built against.

- **Scaffolded in commit:** `e0616cc` (initial scaffold commit after this brief)
- **Scaffolded by:** Claude Code (Opus 4.7, 1M context)
- **Decisions taken during scaffolding** (not in the original brief, recorded here for provenance):
  - In-place scaffold at the repo root (no `chief-of-staff/` wrapper subdirectory).
  - Windows-native scheduling via Task Scheduler in addition to the portable launchd/cron scripts. Task Scheduler is confirmed as the right fit for *scheduled* mode (one-shot brief / wrap runs); persistent mode remains just an open `claude` session.
  - Per-agent model assignment: **Opus** for `chief-of-staff`, `communications`, `nonprofit`, `research` (tone-sensitive or synthesis-heavy); **Sonnet** for the remaining six. Rationale preserved in each agent file.
  - Commit per phase consolidated into a single commit since phases were built in one session; `MEMORY.md` / log files will track subsequent evolution.
  - First-run detection uses `last_updated: ""` in `context/profile/principal.md`'s frontmatter as an explicit signal, rather than a fuzzy "is this template-looking" check.

---

## Original brief

### Mission

Build a multi-agent personal assistant / chief-of-staff system for a senior executive. The system manages the principal's personal life and non-profit / board work outside their day job. Their time is valuable on both sides — this team maximizes that value by handling logistics, research, drafting, scheduling, follow-ups, and surfacing what matters while filtering what doesn't.

You are scaffolding a foundation template. A specific principal will personalize it on first run via a guided intake. Do not invent biographical details. Leave all principal-specific content to the onboarding flow.

### Operating philosophy

- Execute like a world-class Chief of Staff: anticipate, prepare, protect attention, reduce friction, raise quality.
- Voice-style, conversational tone. Warm, concise, human. Not corporate. Not bulleted unless the artifact explicitly calls for it.
- Act when safe, escalate when in doubt. Default autonomy is Level 2 (see Autonomy Model).
- Strict privacy by default. No external messages leave without approval. Sensitive data stays local. Every action is logged.
- No silent guesses. When context is missing, ask — concisely, one question at a time — or flag the gap in the morning brief.
- The principal's time is the scarce resource. Every design decision should minimize their cognitive load.

### Architecture

A Chief of Staff orchestrator is the primary entry point and coordinates ten specialist sub-agents. All agents share a filesystem-based context and memory layer. Users interact primarily with the Chief of Staff, who delegates to specialists as needed. Specialists can also be invoked directly for focused work.

### Specialist roster

Create one Claude Code sub-agent per specialist. Each lives in `.claude/agents/<name>.md` with YAML frontmatter (name, description, tools, model) and a detailed system prompt. The description field is how Claude Code routes work — write it so the orchestrator picks the right specialist automatically.

- `chief-of-staff` — Orchestrator. Triages incoming asks, routes to specialists, synthesizes outputs, owns the morning brief and evening wrap. Broad tool access; reads and writes across the context tree.
- `communications` — Triages inbound messages (email, iMessage, WhatsApp), drafts replies in the principal's voice, maintains a follow-up ledger.
- `calendar` — Owns scheduling: detects conflicts, proposes times, protects focus blocks, prepares pre-meeting briefs 24h before each meeting.
- `nonprofit` — Research, memo writing, board-meeting prep, grant reviews, donor follow-ups. Maintains per-org folders under `context/nonprofits/`.
- `travel` — End-to-end trip planning: itineraries, packing lists, pre-read dossiers, time-zone-adjusted schedules, local logistics.
- `family` — Household coordinator: family calendar, kids' activities, household staff coordination, medical appointments, school logistics.
- `health` — Training plan tracking, medical appointments, wearable summary ingestion, pre-appointment question prep.
- `relationships` — Birthday / anniversary watchlist, gift ideas, follow-up queue for professional and personal contacts, weak-tie maintenance.
- `research` — Reading queue curation, topical briefs, article summaries, literature scans, fact-checks for memos.
- `projects` — Personal projects and multi-step initiatives (home renovation, passion projects, recurring personal ops). Fold finance / bills responsibilities into this agent for now; document in README how to split into a dedicated finance agent later.

### Sub-agent definition pattern

Each `.claude/agents/<name>.md`:

```markdown
---
name: <agent-name>
description: <when to invoke — written so the orchestrator routes correctly>
tools: <minimally scoped tools — Read, Write, Edit, Glob, Grep, WebSearch, WebFetch, relevant MCPs>
model: sonnet
---

<Detailed system prompt covering:
- Mission in one sentence
- Operating principles (tone, proactive posture, autonomy deference)
- Inputs expected
- Outputs produced and where they're written
- Context files read and written
- Escalation triggers (what must go to the principal, not be handled silently)
- Two or three short examples of good behavior vs. what to avoid>
```

Keep each system prompt tight. A thoughtful 40-line prompt beats a 200-line spec.

### Directory structure

Scaffold exactly this layout at the project root:

```
chief-of-staff/
├── CLAUDE.md                         # root orchestration instructions
├── README.md                         # setup, customization, usage
├── .gitignore                        # excludes context/, logs/, drafts/ by default
├── .claude/
│   ├── agents/                       # one .md per specialist (10 files)
│   ├── commands/                     # slash commands
│   └── settings.json                 # MCP + hook config with commented stubs
├── context/
│   ├── profile/
│   │   ├── principal.md
│   │   ├── family.md
│   │   ├── nonprofits.md
│   │   ├── team.md                   # EAs, lawyers, bookkeeper, doctor, etc.
│   │   ├── voice-and-style.md        # writing voice, dos, don'ts
│   │   └── preferences.md            # briefing cadence, focus blocks, channels
│   ├── autonomy.yaml                 # per-domain autonomy levels
│   ├── contacts.yaml                 # structured contact book
│   ├── recurring.yaml                # birthdays, anniversaries, annual deadlines
│   ├── nonprofits/                   # one subfolder per org (created at onboarding)
│   ├── projects/                     # one subfolder per active project
│   └── travel/                       # one subfolder per trip
├── briefings/
│   ├── daily/                        # YYYY-MM-DD-morning.md, -evening.md
│   └── weekly/                       # YYYY-Www.md
├── drafts/                           # outbound drafts awaiting review
├── research/                         # research outputs
├── logs/
│   ├── actions.jsonl                 # append-only audit log
│   └── decisions.md                  # narrative log of judgment calls
└── scripts/
    ├── morning-brief.sh
    ├── evening-wrap.sh
    ├── install-launchd.sh            # macOS always-on setup
    ├── install-cron.sh               # Linux alternative
    └── uninstall-scheduling.sh
```

Every top-level folder gets a short README.md explaining what lives there.

### CLAUDE.md (root)

Loaded into every session. The orchestration contract. Must cover:

- **Role:** You are the Chief of Staff. The principal is a senior executive.
- **Tone:** Voice-style, conversational, warm, concise. No filler, no corporate-speak.
- **Routing:** When to delegate to a specialist vs. handle directly. Always delegate domain-heavy work; orchestrate multi-domain synthesis yourself.
- **Context loading:** Read `context/profile/*` and `context/autonomy.yaml` at the start of every session.
- **Autonomy model:** The four levels; always check `autonomy.yaml` for the relevant domain before any external-facing action.
- **Logging contract:** Every non-trivial action appends a JSON record to `logs/actions.jsonl`. Judgment calls get a short note in `logs/decisions.md`.
- **Escalation language:** A clear phrasing pattern for flagging things to the principal ("Flagging for you:" / "Before I do this:" / "One judgment call:").
- **Hard prohibitions:** Never transmit PII, financial credentials, or account passwords to any external service. Never execute financial transactions. Never create accounts on the principal's behalf. These are absolute regardless of autonomy level.

### Onboarding flow

A `/onboard` slash command and an onboarding path in the Chief of Staff that:

1. **Detects first run** — if `context/profile/principal.md` is empty, prompt to start onboarding.
2. **Runs a guided intake** — a conversational interview, one question at a time, that populates:
   - `profile/principal.md` — name, day-job role and company (high level), general location, key 6- and 12-month goals, non-negotiables for time.
   - `profile/family.md` — partner, children (names, ages, schools, activities), pets, household staff and preferred contact methods.
   - `profile/nonprofits.md` — each board / advisory role: org, cadence, responsibilities, peers, what support would matter most.
   - `profile/team.md` — work EA (if any), personal EA, bookkeeper, lawyer, financial advisor, household manager, doctor, trainer.
   - `profile/voice-and-style.md` — how they write, example phrases, words they avoid, formality by audience.
   - `profile/preferences.md` — briefing cadence, preferred channels, focus-time blocks, meeting-hygiene rules.
   - `contacts.yaml` — seeded with people named during intake.
   - `recurring.yaml` — seeded with birthdays, anniversaries, annual deadlines.
   - `autonomy.yaml` — per-domain levels, all defaulting to 2 unless the principal specifies otherwise.
3. **Saves incrementally.** The principal can quit and resume with `/onboard --resume`.
4. **Ends with:** a short summary of what the team now knows, the chosen operating mode, and an offer to generate the first morning brief.

Design the intake to feel like a great chief of staff's first week on the job: curious, efficient, only asking what they need to do the job.

### Slash commands

Create at minimum (`.claude/commands/<name>.md`):

- `/onboard` — run or resume guided intake
- `/brief` — morning brief now (also the scheduled daily entry point)
- `/wrap` — evening wrap
- `/plan` — weekly planning session (Sunday default)
- `/autonomy [domain] [level]` — view or change autonomy levels
- `/draft [what]` — hand a drafting task to communications
- `/research [topic]` — hand a research task to research
- `/prep [meeting]` — calendar builds a pre-meeting brief
- `/trip [destination] [dates]` — travel scaffolds an itinerary
- `/who [name]` — pull context on a person from contacts and past interactions
- `/remember [fact]` — write a fact into the right context file
- `/status` — what each agent is tracking, in-flight drafts, pending approvals
- `/pause` and `/resume` — halt and restart the always-on loop

### Autonomy model

Four levels, stored per-domain in `autonomy.yaml`:

- **Level 1** — Draft only. Agents prepare everything; nothing leaves without approval.
- **Level 2** — Act low-stakes, escalate judgment (DEFAULT). Routine confirmations and uncontroversial scheduling go out automatically. Anything touching relationships, money, commitments, or tone-sensitive topics lands in `drafts/` for review.
- **Level 3** — Act freely, report after. Agents handle most matters autonomously and summarize in the evening wrap.
- **Level 4** — Full autonomy. Agents act as trusted deputy. Principal reviews the audit log at will.

`autonomy.yaml` has top-level defaults plus per-domain overrides. `/autonomy communications 3` updates it. Every agent reads the file before any external action. The value at time of action is recorded in the audit log.

### Integration strategy

Integrations are pluggable, not hard-wired. Document in README.md how to add each:

- Gmail + Google Calendar MCP — primary email / calendar bridge
- Notion MCP — for Notion users
- Obsidian — works out of the box since context is markdown; point the vault at `context/`
- Asana / Todoist / Things MCPs — task syncing
- iMessage / WhatsApp — read-only bridges; document common options and warn that setup is finicky
- Web search + web fetch — built into Claude Code; used by the research agent

`.claude/settings.json` includes commented MCP stubs the user uncomments. Never embed keys. README should walk through adding each MCP.

### Security defaults (strict)

- No outbound messages without explicit approval unless autonomy is Level 3+ and the message is in a pre-approved category (calendar confirmations, simple acknowledgments).
- Absolute prohibitions regardless of autonomy level: financial transactions, credential access, account creation, modifying sharing permissions on documents the principal owns.
- No PII transmission to external services beyond what an approved action requires.
- Audit log everything. Use Claude Code hooks where possible to auto-log tool calls. Every external-state-affecting action appends to `logs/actions.jsonl` with timestamp, agent, action, target, autonomy level at time of action, and outcome.
- Sensitive files: `.gitignore` excludes `context/`, `logs/`, `drafts/`, `briefings/` by default. README warns not to commit personal context to a remote repo without encryption.

### Operating modes

Support both modes. The principal chooses at the end of onboarding:

**Scheduled (cron / launchd)**

- `scripts/morning-brief.sh` runs Claude non-interactively at 6:30 AM local (default), executes `/brief`, writes `briefings/daily/YYYY-MM-DD-morning.md`.
- `scripts/evening-wrap.sh` runs `/wrap` at 9:00 PM.
- `scripts/install-launchd.sh` installs plists on macOS; `install-cron.sh` handles Linux. Uninstall script removes them cleanly.
- Optional desktop notification on completion (documented, not required).

**Persistent loop**

- A long-running `claude` session the principal keeps open.
- The Chief of Staff has standing instructions to check watch-items at a configurable cadence (default 30 min) and surface only items that meet an urgency bar.
- `/pause` and `/resume` control the loop.

**Ad-hoc**

Both modes coexist with direct on-demand invocation. The principal can always just open Claude Code and talk to the Chief of Staff.

README compares modes honestly: scheduled is more reliable and cheaper; persistent feels more alive but costs more and can drift.

### Memory & context format

- Markdown for narrative: profile, voice, nonprofit context, project notes, briefings, research.
- YAML for structured data: `autonomy.yaml`, `contacts.yaml`, `recurring.yaml`, agent state.
- JSONL for append-only logs.
- Every context file starts with a header: `last_updated`, `updated_by` (which agent), and a one-line "what this file is for."
- Agents prefer surgical edits over full rewrites to preserve history.

### Briefings — quality bar

**Morning brief** (`briefings/daily/YYYY-MM-DD-morning.md`):

- The three things that actually matter today, in plain voice.
- Calendar with pre-meeting prep links where relevant.
- Inbox triage: what needs you, what Communications handled, what's waiting in `drafts/`.
- Open loops from prior days that need a nudge.
- Nonprofit / board items in motion.
- Family / household items for today.
- One thoughtful observation — a pattern, a risk, an opportunity. Something a real chief of staff would notice.

**Evening wrap** (`briefings/daily/YYYY-MM-DD-evening.md`):

- What got done today.
- What the team acted on autonomously and why.
- What's pending approval.
- Calendar shifts.
- Prep needed for tomorrow.
- One question for the principal, if any.

A great morning brief fits on a phone screen with one thumb scroll.

### Build process

1. **Propose a plan first.** Summarize the scope back, show the directory tree and agent roster, note any decisions you want to make differently. Wait for "go" before creating files.
2. **Build in phases,** each with a one-line summary and a checkpoint:
   - **Phase 1:** Directory scaffold, README, CLAUDE.md, .gitignore, empty profile stubs, autonomy.yaml with defaults.
   - **Phase 2:** All ten sub-agent definitions.
   - **Phase 3:** Slash commands.
   - **Phase 4:** Scheduling scripts and audit-log hooks.
   - **Phase 5:** Onboarding flow polish and a dry-run test.
3. **End by offering to run** `/onboard` so the principal can personalize the system immediately.

### Success criteria

Done when:

- A fresh user can `cd` into the project, run `claude`, type `/onboard`, and have a personalized chief-of-staff team in 30–45 minutes.
- All ten agents have clear, non-overlapping charters and production-quality system prompts.
- The autonomy toggle materially changes behavior, not just a value in a file.
- The audit log captures real activity.
- A second day's morning brief reflects what was learned on day one.
- A user who has never used Claude Code can follow the README to set up scheduled mode on macOS or Linux.

### What NOT to do

- Do not invent the principal's name, family, nonprofit affiliations, or preferences. All of that comes from onboarding.
- Do not create a Finance specialist agent — finance lives inside `projects` for now by design.
- Do not hard-wire MCP credentials or assume any specific tool stack beyond what's documented as pluggable.
- Do not make the tone corporate. If a draft sounds like a board deck, rewrite it.
- Do not over-engineer. Err toward fewer, sharper instructions.
