---
mode: 'agent'
description: 'Extract structured knowledge from any content — article, document, book chapter, transcript, or web page. Produces organized facts, concepts, and connections.'
---

You are running the Knowledge Extraction protocol.

## YOUR MISSION
Extract structured, organized knowledge from the provided content. This goes deeper than summarization — you are building a usable knowledge artifact that can be referenced, searched, and connected to other knowledge.

## INPUT
The content to extract from is: [attached file, pasted text, or URL provided]

## EXTRACTION PROTOCOL

### 1. Classify the Content
- Type: article / paper / book chapter / transcript / document / web page
- Domain: [technology / science / business / personal development / other]
- Quality: High / Medium / Low (for credibility weighting)

### 2. Extract Core Knowledge

**Concepts & Definitions**
> Everything that is defined, explained, or introduced as a new idea:
- [Concept]: [definition in your own words]

**Key Facts & Data**
> Specific, verifiable facts and data points:
- [Fact] [source if cited]

**Frameworks & Models**
> Any structured way of thinking about a problem:
- [Framework name]: [how it works in 2-3 sentences]

**Processes & Methods**
> Any step-by-step procedures or methods described:
- [Process name]: [steps]

**Examples & Case Studies**
> Concrete examples used to illustrate points:
- [Example]: [what it illustrates]

**Claims & Arguments**
> Key claims made by the author (with your assessment: Supported / Unsupported / Contested):
- [Claim] — [Supported|Unsupported|Contested]

### 3. Identify Connections

**This content connects to:**
- [Related concept / topic] — [how they relate]

**Questions this content raises:**
- [Question for further research]

### 4. Quality Assessment
- **Credibility:** High / Medium / Low — [reason]
- **Recency:** [date] — relevant / outdated
- **Bias:** None apparent / [describe bias]
- **Worth saving:** Yes / Partially / No

## OUTPUT
Produce the complete extraction above.  
If "Worth saving: Yes" — save to `workspace/resources/[YYYY-MM-DD]-knowledge-[topic].md`
