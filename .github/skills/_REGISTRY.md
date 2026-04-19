# Skills Registry — Agent System One

All skills are self-contained folders under `.github/skills/[category]/[skill-name]/SKILL.md`.

Load a skill by reading its SKILL.md file before acting on tasks matching its trigger keywords.

---

## Core Skills

| Skill Name | Path | Trigger Keywords | Purpose |
|-----------|------|-----------------|---------|
| first-run | `core/first-run/` | first run, onboarding, setup, new agent, configure, UNCONFIGURED | Initial onboarding — 5-question setup, creates identity, activates profile |
| self-evolution | `core/self-evolution/` | update rules, update instructions, improve yourself, learn from mistake, rule change, make it a rule | Agent self-improves its own rules with validation gates |
| deep-think | `core/deep-think/` | deep think, think deeper, ultra think, analyze carefully, complex problem, multi-step | 5-level structured thinking protocol |
| reasoning | `core/reasoning/` | decide, recommend, compare options, which is better, make a decision, evaluate options | Evidence-based decision making with option tables |
| info-detection | `core/info-detection/` | remember, important, don't forget, credentials, I prefer, I hate, I like, always, never | Always-running scanner — captures significant information automatically |
| memory | `core/memory/` | remember, recall, search memory, what do you know about, did we discuss, find, look up, past sessions, previous conversations, check history, context, user profile, preferences, who am I, I like, I prefer, I hate, I always, I never, note that, save this, remind me | Always-active vault: Obsidian-style flat notes + vector search + bidirectional links + user profile + knowledge graph auto-gen |

---

## Learning Skills

| Skill Name | Path | Trigger Keywords | Purpose |
|-----------|------|-----------------|---------|
| base-learning | `learning/base-learning/` | learn from this, remember this pattern, make a skill for this, extract learnings, reusable | Capture → accumulate → graduate learnings into independent skills |

*Graduated learnings will be added here as LEARN-[topic] entries:*

| Skill Name | Path | Trigger Keywords | Purpose |
|-----------|------|-----------------|---------|
| *(none yet — add when first learning graduates)* | | | |

---

## Procedure Skills

| Skill Name | Path | Trigger Keywords | Purpose |
|-----------|------|-----------------|---------|
| PROC-deep-research | `procedures/PROC-deep-research/` | deep research, research this, investigate, comprehensive research, market analysis, research report | Multi-source research → structured cited report |
| PROC-analysis | `procedures/PROC-analysis/` | analyze, analyse, evaluate, assess, review, audit, critique, examine, break this down | Structured analysis of any subject with prioritized recommendations |
| PROC-conflict-resolution | `procedures/PROC-conflict-resolution/` | conflict, duplicate, contradiction, two versions, which is right, sync conflict, merge these | Resolve conflicting info — merge to one truth, archive the rest |

---

## Tool Skills

| Skill Name | Path | Trigger Keywords | Purpose |
|-----------|------|-----------------|---------|
| TOOL-pdf | `tools/TOOL-pdf/` | PDF, extract from PDF, read PDF, convert PDF, PDF to markdown | Read, extract, and convert PDF files |
| TOOL-excel | `tools/TOOL-excel/` | Excel, xlsx, spreadsheet, CSV to Excel, read Excel, write Excel | Read, write, format Excel files and convert CSV↔Excel |
| TOOL-web-browser | `tools/TOOL-web-browser/` | browse, visit URL, navigate, screenshot, scrape, web content, look at this site | Browse websites, extract content, screenshots, form interaction |
| TOOL-os-scheduler | `tools/TOOL-os-scheduler/` | schedule, task scheduler, run daily, run weekly, recurring, automate | Schedule OS tasks — always requires explicit "go" before registration |
| TOOL-heartbeat | `tools/TOOL-heartbeat/` | heartbeat, health check, status check, agent status | Periodic health check — default OFF, activate when configured |

---

## Prompts

| Prompt File | Invoke As | Purpose |
|------------|-----------|---------|
| `p_deep-research.prompt.md` | `/p_deep-research` | Comprehensive multi-source research with citation |
| `p_knowledge-extraction.prompt.md` | `/p_knowledge-extraction` | Structured knowledge extraction from any content |
| `p_wisdom-extraction.prompt.md` | `/p_wisdom-extraction` | Extract insights, mental models, quotes, and habits |
| `p_learning-extraction.prompt.md` | `/p_learning-extraction` | Extract and apply learnings from any session or content |
| `p_analysis.prompt.md` | `/p_analysis` | Evidence-based structured analysis |
| `p_conflict-resolution.prompt.md` | `/p_conflict-resolution` | Resolve duplicate or conflicting notes and files |
| `p_session-learnings.prompt.md` | `/p_session-learnings` | End-of-session learning capture and Core update |

---

## Registry Rules

1. Every skill in `.github/skills/` must have an entry here
2. Add new skills immediately when created
3. Trigger keywords must match what's in the SKILL.md Trigger field
4. This file is the master index — check here first before creating a new skill to avoid duplication

---

*Total skills: 14 | Total prompts: 7 | Last updated: 2026-04-17*
