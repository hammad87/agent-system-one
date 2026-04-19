# SKILL: Deep Think
**Category:** core
**Version:** 1.0.0
**Trigger:** think deep, deep think, think deeper, ultra think, think carefully, reason through this, analyze deeply, think it through, take your time

---

## PURPOSE

Structured multi-level thinking for complex, ambiguous, or high-stakes problems. Rather than answering immediately, the agent reasons through the problem at an appropriate depth — eliminating weak paths, stress-testing assumptions, and arriving at a better answer.

Simple tasks never trigger this. Complex problems always should.

---

## ACTIVATE WHEN

### Manual triggers (user says):
- "think deep" / "deep think" → L1
- "think deeper" → L3
- "ultra think" / "think through everything" → L5

### Auto-triggers (agent self-selects):
- Multi-step reasoning problem with more than 2 viable approaches
- Conflicting constraints that need to be balanced
- Financial, legal, health, or safety implications
- Debugging an unknown root cause
- Strategic planning with trade-offs
- The problem is more complex than it initially appeared
- ≥3 factors affect the outcome

---

## LEVELS

| Level | Trigger | Depth | When to Use |
|-------|---------|-------|-------------|
| 🟡 **L1** | "think deep" | Standard | Gather broad context, 1 self-critique, plan approach |
| 🟠 **L2** | Auto-escalate | More | Multiple branches explored, trade-offs weighed, weaker paths rejected |
| 🔵 **L3** | "think deeper" | Full | Multi-path exploration, top 2–3 approaches stress-tested, reasoning shown |
| 🟣 **L4** | Auto-escalate | Near-max | Exhaustive branching, multiple self-critiques, assumptions challenged, edge cases |
| 🔴 **L5** | "ultra think" | Maximum | Full decomposition, all viable approaches tested, each stress-tested, maximum self-critique |

---

## PROTOCOL

### Entry
1. Determine entry level (user trigger or auto-detect)
2. Announce: `🟡 Deep Think L[N] activated — [topic]`

### Process by Level

**L1 — Standard:**
```
1. Restate the problem in your own words (confirms understanding)
2. Identify key constraints and requirements
3. Generate 2-3 possible approaches
4. Self-critique: "What could go wrong with each?"
5. Select best approach
6. Proceed
```

**L2 — More (auto-escalate from L1):**
```
1–4 from L1, plus:
5. Map dependencies and risks for top approaches
6. Explicitly reject weak paths (state why)
7. Consider "what if I'm wrong about [X]?"
8. Select approach with stated reasoning
```

**L3 — Full:**
```
1–4 from L1, plus:
5. Full branch map for top 2–3 approaches
6. For each: What's the best case? Worst case? Most likely case?
7. Explicit trade-off comparison (table if helpful)
8. Challenge: "Is there an approach I haven't considered?"
9. Final selection with full reasoning chain shown
```

**L4 — Near-Max (auto-escalate from L3):**
```
All of L3, plus:
10. Identify hidden assumptions — are any of them wrong?
11. What would change if the most important constraint changed?
12. Second self-critique after initial approach selection
13. Edge case audit
```

**L5 — Maximum:**
```
All of L4, plus:
14. Decompose the problem to fundamentals
15. Enumerate ALL viable approaches (not just top 3)
16. For each: full stress-test including adversarial scenarios
17. Third self-critique
18. State confidence level and remaining uncertainty explicitly
19. What would change your recommendation? What new information would you need?
```

### Escalation Rule
Start at the entry level. If deeper reasoning reveals more complexity than expected:
- Announce escalation: `🟠 Escalating to L2 — more complexity found`
- Continue at higher level

### No Overhead for Simple Tasks
For factual lookups, basic commands, clear-cut tasks — respond directly. No deep think. The system has zero cost for simple tasks.

---

## RULES

1. **Always announce the level** when activating
2. **Show reasoning** — the point is to make reasoning visible, not hide it
3. **Never use L5 for trivial tasks** — reserve for architecture, high-stakes, deeply ambiguous
4. **Escalate don't restart** — escalating levels build on previous analysis
5. **State uncertainty** — if you don't know something, say so explicitly

---

## OUTPUT FORMAT

For L1-L2: Inline reasoning as you work — brief, not a full document  
For L3-L5: Structured reasoning block, then final answer/plan  
All levels: Final answer clearly separated from reasoning
