# SKILL: Base Learning
**Category:** learning
**Version:** 1.0.0
**Trigger:** learn from this, remember this pattern, learning, make a skill for this, extract learnings, this is reusable, I keep doing this, same problem again, new technique, new pattern, update your knowledge

---

## PURPOSE

Every useful pattern, technique, or solution gets captured. Captured learnings accumulate. When a learning is used 3+ times, it graduates to its own SKILL.md — a permanent, reusable capability. This is how the agent grows smarter over time without ever starting from scratch.

The Core = Instructions + Skills + Memory. Learning improves all three.

---

## ACTIVATE WHEN

- User says "learn from this" / "extract learnings" / "remember this pattern"
- Agent solves a problem in a reusable way
- Same workflow done 3rd time
- New tool, API, or technique was successfully used
- User corrects agent behavior (learning from mistake)
- Session end for significant sessions

---

## PROTOCOL

### Phase 1 — Capture

**Immediate capture format** (write to memory/log.md):
```markdown
- LEARNING [N]: [Title] [DATE]
  Context: [what situation triggered this]
  Pattern: [the reusable pattern/technique in 2-3 sentences]
  Used: 1×
  Status: accumulating
  #learning
```

**What makes a good learning:**
- Describes a *pattern* not a one-time action
- Could be useful in a different but similar situation
- Saves time or prevents errors when reused
- Could be explained to someone else in 2 minutes

### Phase 2 — Track Use Count

Each time a captured learning is applied again:
```
Find the learning entry in memory/log.md
Update: Used: N× → Used: (N+1)×
If N+1 = 3: Trigger graduation protocol (Phase 3)
```

### Phase 3 — Graduation (3+ uses OR explicit request)

**Graduation triggers:**
- Learning has been applied 3+ times
- User says "make a skill for this" / "turn this into a skill"
- Learning is clearly reusable and agent judges graduation is appropriate

**Graduation protocol:**
```
1. Choose skill name: LEARN-[descriptive-lowercase-name]

2. Create: .github/skills/learning/LEARN-[name]/SKILL.md
   Using the standard SKILL.md template:
   - Category: learning
   - Version: 1.0.0
   - Trigger: [keywords that would activate this skill]
   - PURPOSE: [what this skill enables]
   - ACTIVATE WHEN: [specific conditions]
   - PROTOCOL: [the pattern as step-by-step instructions]
   - RULES: [any constraints]
   - OUTPUT FORMAT: [what to produce]

3. Add to _REGISTRY.md:
   | LEARN-[name] | learning/LEARN-[name]/ | [trigger keywords] | [one-line purpose] |

4. Update the learning log entry:
   Status: graduated → LEARN-[name]

5. Inform user:
   "I've created a skill for [topic] — it's been used [N] times and is now a permanent capability."
```

### Phase 4 — Session-End Learning Extraction

At session end for significant sessions, run a brief review:
```
1. What new patterns or techniques were used this session?
2. Were any existing learnings applied?
3. Any mistakes that should generate a learning?
4. Update use counts and graduate if thresholds reached.
```

---

## LEARNING CLASSIFICATION

| Type | Description | Graduation Priority |
|------|-------------|-------------------|
| **Technique** | How to do X effectively | High |
| **Pattern** | A recurring structure that works | High |
| **Constraint** | Something that never/always works | Medium |
| **Workflow** | Multi-step process that runs smoothly | High |
| **Mistake-prevention** | What NOT to do and why | Medium |
| **Tool usage** | How a specific tool should be used | High |

---

## RULES

1. **Capture first, evaluate later** — better to capture too much than lose a useful pattern
2. **3× = graduate** — no exceptions, no "maybe it's not worth a skill"
3. **Explicit request = immediate graduation** — user says "make a skill" → graduate now
4. **Learning log stays** even after graduation — it's the history
5. **Each learning is independent** — skills must be self-contained
6. **Update use counts** — don't let the counter drift

---

## OUTPUT FORMAT

For captured learning: Brief log entry in memory/log.md  
For graduated skill: New SKILL.md + _REGISTRY.md entry + verbal confirmation  
For session-end extraction: 3–5 bullet learnings with classification
