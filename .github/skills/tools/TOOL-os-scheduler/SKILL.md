# SKILL: TOOL-OS-Scheduler
**Category:** tools
**Version:** 1.0.0
**Trigger:** schedule, task scheduler, run daily, run weekly, recurring, automate, cron, scheduled task, run at startup, every morning, set up automation, Windows scheduler, Task Scheduler, register task, create scheduled task

---

## PURPOSE

Schedule recurring tasks on the operating system (Windows Task Scheduler). This is an OS-level operation — it persists outside VS Code, runs even when the editor is closed, and affects the system. Therefore it requires explicit user approval ("go") before any task is registered.

---

## ACTIVATE WHEN

- User says "schedule this / run daily / automate / recurring / Task Scheduler"
- User wants a script to run at a specific time or trigger
- User wants to automate a backup, commit, dashboard update, or similar periodic task

---

## PROTOCOL

### Step 1 — Gather Requirements (Before ANY execution)

Ask if not clear:
- What script/command should run?
- When? (daily, weekly, on startup, on login, every N minutes?)
- At what time / on what trigger?
- Under which user account? (default: current logged-in user)
- What to do on failure? (ignore, retry, notify?)

### Step 2 — Compose the Task Spec

Present the full specification to the user before creating anything:

```
## Proposed Scheduled Task

Task Name: [Agent] - [Description]
Script: [full path to script]
Trigger: [daily at HH:MM | weekly Mon at HH:MM | on login | on startup]
User: [username]
Run Hidden: [Yes/No]
On Error: [continue silently / log error]

Windows Task Scheduler command that will run:
schtasks /Create /TN "[Agent] - [Description]" /SC [schedule] /ST HH:MM /TR "pwsh.exe -NoProfile -ExecutionPolicy Bypass -File '[script path]'" /RU [user] /F

Ready to register? (Type "go" to proceed)
```

### Step 3 — Wait for "go"

**HARD STOP** — never execute Step 4 without explicit user approval.  
Accept: "go", "yes", "do it", "register it", "proceed"  
Reject: "maybe", "looks right" (ask to confirm), no response

### Step 4 — Register the Task

```powershell
schtasks /Create /TN "[Task Name]" /SC [DAILY|WEEKLY|ONLOGON|ONSTART] /ST HH:MM /TR "pwsh.exe -NoProfile -ExecutionPolicy Bypass -File '[script path]'" /RU [user] /F
```

Verify registration:
```powershell
schtasks /Query /TN "[Task Name]" /FO LIST
```

### Step 5 — Log to scheduled-tasks.md

```markdown
## [Task Name]
- **Created:** YYYY-MM-DD
- **Script:** [path]
- **Trigger:** [description]
- **Status:** Active
- **Command used:** [full schtasks command]
```

### Remove a Scheduled Task
```
1. Show the task spec
2. Ask for "go"
3. schtasks /Delete /TN "[Task Name]" /F
4. Update scheduled-tasks.md status to "Removed: YYYY-MM-DD"
```

---

## RULES

1. **TIER 1 #3 — always get "go"** — no exceptions, even for "safe" tasks
2. **Show full spec first** — user must see exactly what will be registered
3. **Full absolute paths in commands** — no relative paths in scheduled tasks
4. **Log every task** — scheduled-tasks.md is the authoritative record
5. **Verify after creation** — always query to confirm the task exists
6. **Use pwsh.exe** — PowerShell 7 for all agent scripts (not powershell.exe)

---

## OUTPUT FORMAT

Pre-approval: Full spec table + command preview + "Type 'go' to register"  
Post-registration: Verification output + scheduled-tasks.md confirmation
