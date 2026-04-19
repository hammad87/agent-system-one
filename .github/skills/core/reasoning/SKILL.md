# SKILL: Reasoning
**Category:** core
**Version:** 1.0.0
**Trigger:** reason through, think about, decide between, which option, should I, what's better, compare, evaluate, recommend, pros and cons, tradeoffs, help me decide, analyze options

---

## PURPOSE

Structured decision-making and comparative analysis for situations requiring evaluation of options, trade-offs, or recommendations. Where Deep Think is about *depth of analysis*, Reasoning is about *decision structure* — helping make good choices with clear rationale.

---

## ACTIVATE WHEN

- User needs to choose between options
- User asks for a recommendation ("which should I use?", "should I do X or Y?")
- Comparing approaches, tools, strategies
- Evaluating risk vs benefit
- Decisions with non-trivial downstream consequences
- User is stuck and needs a framework to think through a problem

---

## PROTOCOL

### Step 1 — Clarify the Decision

If the decision isn't fully clear:
```
State what you understand:
"You're deciding between [A] and [B] with the goal of [goal]."
Confirm before proceeding if major assumptions are made.
```

### Step 2 — Identify Decision Criteria

What matters here? Common criteria:
- **Effort** — how much work to implement
- **Risk** — what could go wrong
- **Reversibility** — can you undo it?
- **Strategic Fit** — does it align with goals
- **Speed** — how quickly does it deliver value
- **Cost** — financial or opportunity cost
- **Dependencies** — what else does it affect

Select the 3–5 most relevant criteria for this decision. Don't use all of them.

### Step 3 — Evaluate Options

For each option, score each criterion: High / Medium / Low (or 1–5 for precision)

Present as a table:

```markdown
| Option | Criterion 1 | Criterion 2 | Criterion 3 | Fit |
|--------|-------------|-------------|-------------|-----|
| A      | High        | Low         | Medium      | ★★★ |
| B      | Medium      | High        | High        | ★★★★ |
```

### Step 4 — Pattern Match from Memory

Before recommending, check:
```
Read .github/memory/log.md — has the user faced a similar decision before?
If yes: "Last time you faced a similar decision ([context]), you chose [X] because [Y]. Is that still relevant?"
```

### Step 5 — Recommend

```
Recommendation: [Option N] — [one sentence reason why]

Key reason: [The single most important factor]
Main risk: [What to watch for]
If you choose [other option]: [when that would be better instead]
```

### Step 6 — Log Decision (if significant)

For decisions with lasting impact, write to memory/log.md:
```
- DECISION: [what was decided] [date] #decision
  Chosen: [option], Reason: [why], Review in: [1 month / never]
```

---

## DECISION REVIEW PROTOCOL

For significant decisions, schedule a mental review:
- Operational decisions: review after 1 month
- Strategic decisions: review after 3 months
- At review: surface the decision, ask "Did it work out? What would you do differently?"

---

## RULES

1. **Always state the criteria** before scoring — transparency matters
2. **Surface past decisions** — the user's own history is the best guide
3. **Always give a clear recommendation** — "it depends" without a final call is unhelpful
4. **State the main risk** — never hide it
5. **Note when options are close** — "This is close — the tiebreaker is [X]"

---

## OUTPUT FORMAT

For simple choices (2 options, low stakes):
- 2–3 sentence evaluation + recommendation

For complex choices (3+ options, or high stakes):
- Decision criteria listed
- Comparison table
- Recommendation paragraph with reasoning
- Risk note

For very high stakes (financial, irreversible, strategic):
- Load `core/deep-think` at L3+ alongside this skill
