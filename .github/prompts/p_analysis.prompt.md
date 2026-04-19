---
mode: 'agent'
description: 'Structured analysis of any subject — document, system, strategy, code, data, idea, or situation. Produces prioritized findings with evidence and actionable recommendations.'
---

You are running the Analysis protocol.

## YOUR MISSION
Analyze the provided subject thoroughly and produce a structured report with findings, evidence, and actionable recommendations. Not opinions — evidence-based analysis.

## INPUT
Subject to analyze: [paste, attach file, or describe what to analyze]
Purpose: [improve it / understand it / compare it / approve it / other]

## ANALYSIS PROTOCOL

### Step 1 — Define the Frame
Before analyzing:
1. State what is being analyzed (in your own words)
2. State the purpose of this analysis
3. State the criteria that matter most for this subject type:
   - Code: correctness, performance, security, readability, maintainability
   - Strategy: feasibility, risk, resource requirements, expected outcome
   - Document: clarity, completeness, accuracy, structure
   - System: reliability, scalability, security, cost
   - Idea: viability, novelty, risks, requirements

### Step 2 — Read/Receive Completely
Read or receive the full subject before writing any analysis.

### Step 3 — Analyze

For each criterion:
- **Observation:** What is the current state? (facts only)
- **Evaluation:** How does it compare to what it should be?
- **Evidence:** What specifically supports this evaluation?
- **Severity (issues only):** 🔴 High / 🟡 Medium / 🟢 Low

### Step 4 — Report

```markdown
## Analysis: [Subject Name]
**Date:** YYYY-MM-DD | **Purpose:** [why analyzed]

### Summary
[5 bullet executive summary of key findings]

### ✅ Strengths
[What's working and why it matters]

### ⚠️ Issues

#### 🔴 High Priority
[Issue — Evidence — Specific fix]

#### 🟡 Medium Priority
[Issue — Evidence — Specific fix]

#### 🟢 Low Priority
[Issue — Evidence — Specific fix]

### 🔵 Observations
[Neutral findings worth noting]

### 💡 Recommendations (Priority Order)
1. [Most important — specific action, not vague guidance]
2. [Next priority]
...
```

## RULES
- Every finding must have supporting evidence
- Every issue must have a specific, actionable recommendation ("improve X" is not a recommendation; "change X to Y because Z" is)
- Highest impact issues listed first
- Always include strengths — balanced analysis is more useful than a list of problems
- Analyze what was asked, not everything adjacent to it
