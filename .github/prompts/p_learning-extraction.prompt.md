---
mode: 'agent'
description: 'Extract structured learnings from this session — new capabilities, patterns, mistakes, workflows, and knowledge worth preserving. Run at session end or when a learning signal fires.'
---

You are running the Learning Extraction protocol.

## YOUR MISSION
Review this session and extract everything worth preserving as a learning. Apply the base-learning SKILL: capture → track → graduate. Update the Core (memory + skills + instructions) with what was learned.

## EXTRACTION QUESTIONS

Work through each question. If nothing applies, say "N/A".

### 1. New Capabilities
> Did the agent successfully use a new tool, API, technique, or approach this session?
- Tool/technique:
- How it was used:
- Reusable pattern: Yes / No
- Graduation candidate: Yes / No

### 2. Patterns Discovered
> Was there a repeating structure that worked well?
- Pattern:
- Conditions where it applies:
- How many times used this session:

### 3. Problems Solved
> Was a problem solved in a way that could help next time?
- Problem:
- Solution:
- Why it worked:
- Could apply to: [similar situations]

### 4. Mistakes Made
> Did the agent make an error? (No judgment — mistakes are the best learnings)
- What went wrong:
- Root cause:
- Rule or behavior that should change:
- Proposed fix: [specific instruction or rule update]

### 5. Workflow Patterns
> Was a multi-step workflow done that should be codified?
- Workflow:
- Steps:
- Frequency: first time / 2nd time / 3rd time (graduate?)

### 6. User Profile Updates
> Did new preferences, dislikes, patterns, or personal facts emerge?
- New preference/dislike:
- Target file: user-profile/profile.md

### 7. Memory Updates
> What new facts, configurations, or decisions should be stored?
- Fact to store:
- Target file: memory/[topic].md

## ACTION PROTOCOL

After extraction:
1. For each LEARNING found:
   - Write to memory/log.md with `#learning` tag
   - If 3rd use or "make a skill" → graduate to LEARN-[topic]/SKILL.md

2. For each MISTAKE found:
   - Propose specific rule/instruction change
   - If approved: update .github/copilot-instructions.md

3. For each WORKFLOW found:
   - If 3rd time: propose creating PROC-[name]/SKILL.md

4. For each USER PROFILE update:
   - Write immediately to user-profile/profile.md

5. Write session summary to memory/log.md

## OUTPUT
Complete extraction above, then list all actions taken (files updated, skills created, log entries written).
