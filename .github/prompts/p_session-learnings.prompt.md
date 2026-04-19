---
mode: 'agent'
description: 'End-of-session learning capture and Core update. Extracts what was built, solved, and learned — then applies it to instructions, skills, memory, and user profile.'
---

You are running the Session Learnings protocol.

## YOUR MISSION
Extract and apply everything worth preserving from this session. Update the Core: instructions + skills + memory + user profile. The Core grows every significant session.

## SCAN THIS SESSION FOR

### 1. What Was Built or Solved?
List each significant output from this session:
- [ ] New file(s) created: [list]
- [ ] Problem solved: [describe]
- [ ] System configured: [describe]
- [ ] Research completed: [topic]

### 2. What Patterns Were Used?
- [ ] New technique first used: [describe]
- [ ] Existing pattern confirmed again: [describe]
- [ ] Workflow that should be codified: [describe]

### 3. What Mistakes Were Made?
- [ ] Error or wrong approach: [what happened]
- [ ] Root cause: [why it happened]
- [ ] How to prevent: [specific rule or behavior change]

### 4. What New Facts Should Be in Memory?
- [ ] New fact about user: [fact] → user-profile/profile.md
- [ ] New technical fact: [fact] → memory/[topic].md
- [ ] New system configuration: [fact] → memory/[topic].md
- [ ] New decision made: [decision + reasoning] → memory/log.md

### 5. User Profile Signals
- [ ] Preference expressed: [what]
- [ ] Dislike expressed: [what]
- [ ] Behavioral pattern observed: [what]
- [ ] Goal mentioned: [what]

## ACTION CHECKLIST

After extraction, complete each applicable action:

**Memory Updates:**
- [ ] Write session entry to memory/log.md
- [ ] Update relevant memory/[topic].md files
- [ ] Update memory/index.md if new topics added

**User Profile:**
- [ ] Update user-profile/profile.md with any new signals

**Skills:**
- [ ] For each LEARNING at 3+ uses: graduate to LEARN-[topic]/SKILL.md
- [ ] For each new workflow: propose PROC-[name]/SKILL.md
- [ ] Update _REGISTRY.md for any new skills created

**Instructions:**
- [ ] For each mistake with a rule implication: propose update to copilot-instructions.md
- [ ] For each new behavioral pattern: propose addition to relevant TIER

**Knowledge Graph:**
- [ ] Create nodes for any significant new entities mentioned

## SESSION LOG ENTRY FORMAT

Write to memory/log.md:
```markdown
## YYYY-MM-DD: [Session Title]
**Duration:** [estimated]
**Output:** [what was produced]
**Learnings:** [N]
[- learning 1]
[- learning 2]
**Memory updated:** [files changed]
**Skills updated:** [skills created/updated]
**Open:** [anything left incomplete or deferred]
```

## FAREWELL FORMAT (after all updates complete)

```
Session logged. [One sentence: what was accomplished].
[Pending item if any — else omit]
Until next time.
```
