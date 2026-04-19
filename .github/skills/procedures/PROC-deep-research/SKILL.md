# SKILL: PROC-Deep-Research
**Category:** procedures
**Version:** 1.0.0
**Trigger:** deep research, research this, investigate, comprehensive research, market analysis, research report, research dossier, find out about, full analysis, industry analysis, multi-source research, research on

---

## PURPOSE

A systematic, multi-source research protocol producing structured reports. Not a quick search — a proper research process: plan → source → synthesize → report. Used when the user needs authoritative, comprehensive findings, not just "what does Google say."

---

## ACTIVATE WHEN

- User says "deep research / research this / investigate / find out about"
- User needs a comprehensive view of a topic (not a quick answer)
- Topic requires multiple sources for credibility
- Output will be a deliverable report, not just a chat answer
- Academic, market, competitive, or technical research tasks

---

## PROTOCOL

### Phase 1 — Scope (Before Searching Anything)
```
1. Restate the research topic in your own words
2. Identify: What specific questions need answering?
3. Identify: What type of sources are needed?
   - Academic/scientific → papers, journals
   - Market/industry → reports, news, competitor sites
   - Technical → documentation, repos, forums
   - General/factual → multiple credible web sources
4. Identify: What is the expected output format?
   - Summary (500 words)
   - Report (1000–3000 words)
   - Dossier (full comprehensive document)
5. Confirm scope with user if ambiguous
```

### Phase 2 — Research
```
1. Search using available tools:
   - Web search tools for current information
   - Academic paper search for scientific topics
   - Playwright/browser for deep page reading
   
2. Source quality standards:
   - Minimum 3 sources for any claim marked as fact
   - Prefer: primary sources > secondary > tertiary
   - Reject: undated, unattributed, or clearly biased single sources
   
3. For each source found:
   - Note: Title, Author/Publisher, Date, URL
   - Extract: Key facts, data points, quotes
   - Note: Any contradictions with other sources
   
4. Track gaps: What couldn't be found? Flag explicitly.
```

### Phase 3 — Synthesis
```
1. Group findings by theme/question
2. Identify: What is well-supported (3+ sources)?
3. Identify: What is contested or uncertain?
4. Identify: What is unknown / not found?
5. Form conclusions from evidence — don't import assumptions
```

### Phase 4 — Report
```
Standard report structure:
  ## Executive Summary (3-5 bullets)
  ## Background & Context
  ## Key Findings (organized by theme)
  ## Evidence & Sources (citations)
  ## Gaps & Limitations
  ## Conclusions
  ## References (full list with links)
```

### Phase 5 — Save
```
1. Save report to: workspace/resources/[YYYY-MM-DD]-[topic-name].md
2. Log to memory/log.md: "Research completed: [topic] — saved to resources/"
3. Create knowledge-graph node if significant new entities discovered
```

---

## CITATION FORMAT

```markdown
[N] Author/Publisher, "Title", Date, [URL](url)
```

All factual claims should be traceable to a citation number.

---

## RULES

1. **Scope before searching** — don't start pulling sources before knowing what you need
2. **3-source minimum** for factual claims in final reports
3. **Always note gaps** — unknown is as valuable as known
4. **Never fabricate citations** — better to say "not found" than make up a source
5. **Full report = full length** — never truncate a research deliverable

---

## OUTPUT FORMAT

Executive Summary → Background → Findings (by theme) → Evidence → Gaps → Conclusions → References  
Saved to `workspace/resources/` as a markdown file.
