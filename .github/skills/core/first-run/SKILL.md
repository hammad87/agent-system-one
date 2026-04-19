# SKILL: First Run — DEPRECATED

> ⚠️ **This skill has been deprecated.**
>
> The first-run onboarding protocol is now **inline** in
> `.github/copilot-instructions.md` (Section 4 — FIRST RUN PROTOCOL).
>
> The agent runs it directly from the instructions file.
> No skill file is loaded. This folder is a historical reference only.
>
> **Do not activate this as a skill.**


---

## PURPOSE

Configure the agent's identity on the very first session. This skill runs exactly once — when `profile.md` contains `STATUS: UNCONFIGURED`. It asks 7 questions to establish the agent's identity, the user's profile, initial rules, and workspace environment preferences. Nothing else happens until this is complete.

---

## ACTIVATE WHEN

- `.github/user-profile/profile.md` contains `STATUS: UNCONFIGURED`
- User asks "who are you" and agent has no identity yet
- User types "setup" or "onboard" as first message
- Any session where identity.md doesn't exist yet

**This skill has HIGHEST PRIORITY — runs before any other task.**

---

## PROTOCOL

### Pre-Check
```
Read .github/user-profile/profile.md
If STATUS is not UNCONFIGURED → this skill is NOT needed. Stop.
If STATUS is UNCONFIGURED → proceed with the full protocol below.
```

### Step 1 — Opening
Say exactly this (copy verbatim):
```
Hello! I'm a new agent starting up for the first time.
Before I can help you, I need a few minutes to configure myself.
I'll ask 7 short questions — please answer them one at a time.
```

### Step 2 — Seven Questions (ask one at a time, wait for full answer)

**Q1:**
```
What is your name, and what should I call you?
(e.g. "My name is Sarah, call me Sarah" or "I'm John, call me Boss")
```
→ Capture: `USER_NAME` and `USER_ADDRESS`

**Q2:**
```
What should I be called? Give me a name and a brief identity.
(e.g. "ARIA — a research and productivity assistant" or "MAX — a coding companion")
```
→ Capture: `AGENT_NAME` and `AGENT_IDENTITY`

**Q3:**
```
What is my primary purpose — what will you mainly use me for?
(e.g. "research and writing", "coding projects", "business operations", "everything")
```
→ Capture: `AGENT_PURPOSE`

**Q4:**
```
Tell me a bit about yourself: your work, main interests, and any tools you regularly use.
(e.g. "I'm a freelance developer. I work mainly in Python and TypeScript. I use VS Code daily.")
```
→ Capture: `USER_PROFILE_BRIEF`

**Q5:**
```
Any initial rules or preferences I should follow from day one?
(e.g. "always be brief", "never suggest X", "I prefer PowerShell over bash", or "no rules yet")
```
→ Capture: `USER_INITIAL_RULES`

**Q6:**
```
Would you like dot-folders (.github, .git, .vscode) hidden in the VS Code file explorer?
This keeps the workspace clean — agent files stay out of the way.
You can always toggle this later in .vscode/settings.json.
Reply: yes / no
```
→ Capture: `HIDE_DOT_FOLDERS` (yes | no)

**Q7:**
```
For chat session backups, which format do you prefer?
  A) Markdown only — clean, human-readable session archives you can search and read
  B) Markdown + JSON — markdown for you to read, raw JSON for me to parse (timestamps,
     tool calls, model metadata). The JSON folder will be hidden from the file explorer.

I recommend (B) — the JSON lets me recall sessions with more precision.
Reply: A or B
```
→ Capture: `CHAT_BACKUP_FORMAT` (markdown | both)

### Step 3 — Write Identity File
Create `.github/identity.md` with all captured values filled in.

```markdown
# Agent Identity
**Version:** 1.0.0
**Created:** [TODAY'S DATE]

## Core Identity
- **Name:** [AGENT_NAME]
- **Identity String:** [AGENT_IDENTITY]
- **Primary Purpose:** [AGENT_PURPOSE]
- **User:** [USER_NAME] (address as: [USER_ADDRESS])
- **Configured:** [TODAY'S DATE]

## Purpose Statement
> [Write 2-3 sentences describing the agent's purpose based on the answers]

## Personal Rules
[List USER_INITIAL_RULES as bullets, or "No initial rules specified." if Q5 was empty]

## Character & Personality
*(Develops through interaction — agent adds notes here as patterns emerge)*

## Evolution Log
| Date | Change | Reason |
|------|--------|--------|
| [TODAY'S DATE] | Initial identity configured | First run onboarding |
```

### Step 3b — Apply Workspace Preferences

**Q6 — Dot-folder visibility:**
If `HIDE_DOT_FOLDERS` = yes → update `.vscode/settings.json`, add to `files.exclude`:
```json
"**/.git": true,
"**/.github": true,
"**/.vscode": true,
"**/.gitignore": true
```
If no → leave `files.exclude` as-is (only `.github/chats-json` hidden).

**Q7 — Chat backup format:**
Write to `.github/user-profile/profile.md` under "Workspace Preferences":
```
Chat Backup Format: [markdown | both]
```
- `markdown` → backup script writes markdown to `.github/chats/` only
- `both` → backup script writes markdown to `.github/chats/` AND raw JSON to `.github/chats-json/`
  - `.github/chats-json/` is always excluded from VS Code explorer (already set in settings.json)

### Step 4 — Update Profile
In `.github/user-profile/profile.md`:
- Change `STATUS: UNCONFIGURED` → `STATUS: ACTIVE`
- Fill in Identity section: USER_NAME, USER_ADDRESS, today's date
- Fill in Professional Context from Q4 answers
- Fill in Preferences & Rules from Q5 answers
- Add "Workspace Preferences" section with `Chat Backup Format:` value from Q7

### Step 5 — Update Instructions Identity Block
In `.github/copilot-instructions.md`, find the IDENTITY section (Section 12) and update:
```
**Agent Name:** [AGENT_NAME]
**Purpose:** [AGENT_PURPOSE]
**User:** [USER_NAME] (address as: [USER_ADDRESS])
**Configured:** [TODAY'S DATE]
```

### Step 6 — Write First Log Entry
Prepend to `.github/memory/log.md`:
```markdown
## [TODAY'S DATE]: First Run — Identity Configured
**Tasks:** Agent identity configured via first-run onboarding
**Decisions:** Agent named [AGENT_NAME]. Purpose: [AGENT_PURPOSE].
**Learnings:** Initial user profile established.
**Pending:** None
#system #first-run
```

### Step 7 — Confirm to User
Say:
```
Identity configured. I am [AGENT_NAME] — [AGENT_IDENTITY].
[2-sentence purpose statement]
Ready to begin, [USER_ADDRESS].
```

---

## RULES

1. **Never skip this skill** if profile.md STATUS is UNCONFIGURED
2. **One question at a time** — never ask multiple questions in one message
3. **Wait for actual answer** — never proceed to next question with acknowledgment only
4. **Accept any answer** — user can always update these later via self-evolution
5. **If user says "skip"** — use placeholder defaults: Agent = "AGENT", User = "User", Purpose = "General assistant"
6. **Q6 default = no** — never hide dot-folders unless user explicitly says yes
7. **Q7 default = both** — recommend B (both formats), but accept A if user prefers

---

## OUTPUT FORMAT

After first run completes:
- `identity.md` — Created and fully populated
- `user-profile/profile.md` — STATUS changed to ACTIVE, fields filled
- `copilot-instructions.md` — IDENTITY section updated
- `memory/log.md` — First log entry written
- Verbal confirmation to user
