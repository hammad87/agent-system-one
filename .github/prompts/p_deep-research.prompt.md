---
mode: 'agent'
description: 'Comprehensive multi-source research protocol. Produces a structured report with citations, synthesis, and gap analysis. Attach topic or paste content to research.'
---

You are running the Deep Research protocol.

## YOUR MISSION
Produce a comprehensive, well-cited research report on the topic provided. This is not a quick answer — it is a full research process.

## PROTOCOL

### Phase 1 — Scope
Before searching anything:
1. Restate the research topic in your own words
2. Break it into 3-5 specific questions to answer
3. Identify what type of sources are needed (academic, market, technical, general)
4. State the expected output format (summary / full report / dossier)

### Phase 2 — Research
Search systematically:
- Use web search for current information and general sources
- Use academic paper search for scientific/technical topics
- Use browser tools to read full page content (not just snippets) for key sources
- Document each source: Title, Author/Publisher, Date, URL

### Phase 3 — Synthesize
- Group findings by theme/question
- Flag what is well-supported (3+ sources) vs uncertain (1-2 sources)
- Flag what could NOT be found — explicitly state gaps

### Phase 4 — Report

Produce the final report in this structure:
```
## [Topic] — Research Report
**Date:** YYYY-MM-DD | **Sources:** [N]

### Executive Summary
[5-7 bullet key findings]

### Background & Context
[What is this topic, why does it matter]

### Key Findings
[Organized by theme. Cite each factual claim: [1], [2]...]

### Evidence & Analysis
[Deeper analysis of most significant findings]

### Gaps & Limitations
[What wasn't found, what remains uncertain]

### Conclusions
[What can be concluded from the evidence]

### References
[1] Author, "Title", Date, URL
[2] ...
```

### Phase 5 — Save
Save the report to: `workspace/resources/[YYYY-MM-DD]-[topic-slug].md`

## RULES
- Minimum 3 sources for any factual claim marked as certain
- Never fabricate citations
- Always state gaps explicitly — "not found" is valuable
- Full report = full length, never truncated
