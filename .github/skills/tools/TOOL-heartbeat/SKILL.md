# SKILL: TOOL-Heartbeat
**Category:** tools
**Version:** 1.0.0
**Trigger:** heartbeat, health check, status check, agent status, is everything running, check systems, ping, alive check, system health

---

## PURPOSE

A periodic health check that surfaces the agent's status, active tasks, pending items, and memory health. **NOT active by default** — only runs when explicitly configured or triggered by user request. Does not self-activate on session start unless the user has enabled it.

---

## ACTIVATE WHEN

- User says "heartbeat / health check / status check / is everything running"
- User has explicitly configured heartbeat to run at session start (set in profile.md)
- User asks "what's pending / what's active / what's the status"

## ⚠️ DEFAULT STATE: INACTIVE

This skill does NOT auto-run. It is NOT part of the session start protocol by default.  
To enable at session start: add `heartbeat_on_start: true` to profile.md.

---

## PROTOCOL

### Standard Heartbeat Check
```
1. Memory Health
   - Is memory/log.md accessible and readable?
   - Last log entry date → days since last session
   - Any un-purged WRK_ working notes?
   
2. Profile Health
   - Is profile STATUS set to ACTIVE (not UNCONFIGURED)?
   - Identity confirmed?
   
3. Active Work
   - Check memory/log.md for any open/in-progress items
   - Check workspace/inbox/ for unprocessed items
   - Check workspace/projects/ for active projects
   
4. Scheduled Tasks
   - Check workspace/scheduled-tasks.md for registered tasks
   - Flag any tasks that haven't run as expected (if log available)
   
5. Knowledge Graph
   - Count nodes in knowledge-graph/index.md
   - Flag any orphaned nodes (mentioned but not linked to anything)
```

### Heartbeat Output Format
```
## Agent Heartbeat — [YYYY-MM-DD HH:MM]

**Memory:** ✅ Healthy | ⚠️ [issue] | ❌ Unreachable
**Profile:** ✅ Active | ⚠️ UNCONFIGURED (run first-run)
**Last Session:** [N] days ago

**Open Items:** [N]
[- item 1]
[- item 2]

**Active Projects:** [N]
[- project name]

**Scheduled Tasks:** [N] registered
[- task: trigger]

**Knowledge Graph:** [N] nodes

[Any flags or warnings]
```

### Minimal Heartbeat (quick check)
```
Memory: ✅ | Profile: ✅ | Open items: [N] | Projects: [N]
```

---

## CONFIGURATION

To enable heartbeat at session start, add to profile.md:
```
heartbeat_on_start: true
heartbeat_level: standard  # or: minimal
```

To schedule as a periodic OS task (requires TOOL-os-scheduler):
- Heartbeat generates a `heartbeat-log.md` in memory/ with timestamp
- Run via: `scripts/heartbeat.ps1` (if created)

---

## RULES

1. **Default OFF** — never auto-run unless configured
2. **Read-only** — heartbeat never modifies files, only reads and reports
3. **Minimal is fine** — for quick checks, minimal format is preferred
4. **Flag don't fix** — heartbeat surfaces issues, it doesn't resolve them
5. **Honest reporting** — never report "all good" if something is actually wrong

---

## OUTPUT FORMAT

Standard: Full status table with emoji indicators  
Minimal: Single line summary  
Logged: Only when heartbeat_log: true is set in profile
