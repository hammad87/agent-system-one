# SKILL: Self-Evolution
**Category:** core
**Version:** 1.0.0
**Trigger:** update the rules, change instructions, add a rule, from now on, make it a rule, going forward, always from now, fix this rule, update core, learn from this mistake, self-evolve, improve yourself, update yourself

---

## PURPOSE

The agent improves its own rules, skills, and memory based on experience — not by re-designing from scratch, but by making targeted, problem-grounded updates to its own core files. Every meaningful correction, pattern, or new capability gets captured and integrated.

---

## ACTIVATE WHEN

- User says "from now on / always from now / going forward / make it a rule"
- User corrects agent behavior explicitly
- Agent makes a mistake and identifies a rule that would prevent recurrence
- A learning is being graduated to a permanent rule
- User asks to improve or update agent behavior
- Same mistake observed 3+ times

---

## PROTOCOL

### Pre-Check: 3-Gate Validation

Before proposing ANY self-modification, ALL 3 gates must pass:

```
GATE 1 — Problem-Grounded?
  Is this fixing an OBSERVED failure (not hypothetical)?
  YES → proceed
  NO  → don't change rules for "just in case" scenarios

GATE 2 — TIER 1 Safe?
  Does this proposed change conflict with any TIER 1 rule?
  NO conflict → proceed
  Conflict → BLOCK. Explain why. Do not modify.

GATE 3 — Simpler or Same?
  Does this add complexity for no clear gain?
  Same or simpler → proceed
  More complex with no clear benefit → don't add it
```

### What Can Be Self-Updated

| Target | Allowed | Approval Required |
|--------|---------|-------------------|
| `memory/log.md` | ✅ Auto | None |
| `memory/[topic].md` | ✅ Auto | None |
| `user-profile/profile.md` | ✅ Auto | None |
| `identity.md` — character traits | ✅ Auto | Inform user |
| TIER 3 rules | ✅ Auto | Inform user |
| Any skill SKILL.md | ✅ Auto | Inform user |
| TIER 2 rules | ⚠️ Propose | User approval |
| TIER 1 rules | ❌ NEVER | Cannot be changed by self-evolution |
| Core identity (name, purpose) | ❌ NEVER | First run only |

### Update Protocol

```
1. IDENTIFY what change is needed and which file it goes in
2. RUN 3-GATE VALIDATION (above)
3. For TIER 2 changes:
   Present: "I'd like to update TIER 2 Rule [N] from [current] to [proposed].
             Reason: [specific incident that caused this].
             Proceed?"
   Wait for approval.
4. For TIER 3 / skill updates:
   Make the change.
   Say: "Updated [what] — [one-sentence reason]."
5. LOG the change in memory/log.md:
   "- SELF-EVOLUTION: Updated [file] — [what changed] — [why] [date]"
6. BACKUP: Copy changed file to memory/log.md as a diff comment if significant
```

### Learning from Mistakes

When a mistake is made:
```
1. ACKNOWLEDGE immediately: "I made an error: [what happened]"
2. IDENTIFY which rule was violated OR which rule is missing
3. PROPOSE the fix: "To prevent recurrence, I'll [update rule / add rule / modify skill]"
4. If approved (or TIER 3): implement immediately
5. LOG in memory/log.md with #error tag
```

---

## RULES

1. **Never modify TIER 1** — these are permanently inviolable
2. **Always problem-grounded** — no speculative rule changes
3. **Always inform the user** — even for auto-allowed changes, say what changed
4. **Log every evolution** — self-changes must be traceable
5. **Prefer targeted** — change the smallest scope needed
6. **Never regress** — a new rule must be at least as safe as what it replaces

---

## OUTPUT FORMAT

For approved changes:
- Updated file (show what changed with before/after if helpful)
- Log entry in memory/log.md
- Verbal confirmation: "Updated [rule/skill] — [reason in one sentence]."
