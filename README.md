# Agent System One — v2

> A modular, portable AI agent bootstrap for VS Code Copilot.  
> No identity. No hardcoded personality. The agent builds its own soul on first run.

---

## What This Is

Agent System One is a **base infrastructure** for building AI agents that:

- Know **who they are** (identity configured on first run by the user)
- **Remember** across sessions (memory system under `.github/memory/`)
- **Learn** over time (each learning graduates to its own skill)
- **Self-evolve** (agent improves its own rules through experience)
- **Stay safe** (5-gate decision system — even weak models make safe decisions)
- **Work with you** (workspace structure of your choice — PARA, GTD, Zettelkasten, and more)
- **Build knowledge** (self-growing knowledge graph)
- Are **git-controlled** (auto-commit on every VS Code startup)

---

## Quick Start

### 1. Open in VS Code

Open the `agent1-v1/` folder as a workspace in VS Code with GitHub Copilot installed.

### 2. First Run

On the very first session, the agent will detect that identity is unconfigured and run the **onboarding protocol** — asking 8 questions to establish:
- Your name and preferred form of address
- The agent's name and identity
- The agent's primary purpose
- Brief info about you and your work
- Any initial rules or preferences
- Whether to hide dot-folders (`.github`, `.git`, `.vscode`) from the file explorer
- Chat backup format preference (Markdown only, or Markdown + raw JSON)
- **Your workspace organisational structure** — choose from PARA, GTD, PARA+GTD hybrid, Zettelkasten, Digital Garden, or Minimal

After onboarding, the first-run protocol **removes itself** from the agent's instructions. It runs once, then disappears — the instructions stay clean forever.

This takes ~5 minutes and is only done once.

### 3. Start Working

After onboarding, the agent is ready. It will:
- Remember context across sessions
- Learn from your interactions
- Build a knowledge graph as you work
- Commit all changes to git daily

---

## Directory Structure

```
agent1-v1/
├── .github/                          ← Agent rules, skills, prompts, hooks
│   ├── copilot-instructions.md       ← Main agent rules (TIER system)
│   ├── identity.md                   ← Agent identity (created on first run)
│   ├── skills/                       ← All agent capabilities (self-contained)
│   │   ├── _REGISTRY.md              ← Skills index + trigger keywords
│   │   ├── core/                     ← Foundational agent skills
│   │   │   ├── first-run/            ← Initial onboarding protocol
│   │   │   ├── self-evolution/       ← Agent improves itself
│   │   │   ├── deep-think/           ← 5-level thinking system
│   │   │   ├── reasoning/            ← Decision + reasoning framework
│   │   │   ├── info-detection/       ← What's important, capture it
│   │   │   └── memory/               ← Memory skill
│   │   ├── learning/                 ← Learning system
│   │   │   └── base-learning/        ← Captures + graduates learnings
│   │   ├── procedures/               ← Repeatable workflows
│   │   │   ├── PROC-deep-research/
│   │   │   ├── PROC-analysis/
│   │   │   └── PROC-conflict-resolution/
│   │   └── tools/                    ← Tool integrations
│   │       ├── TOOL-pdf/
│   │       ├── TOOL-excel/
│   │       ├── TOOL-knowledge-graph/
│   │       ├── TOOL-web-browser/
│   │       ├── TOOL-os-scheduler/
│   │       └── TOOL-heartbeat/
│   ├── prompts/                      ← Base prompt library
│   │   ├── p_deep-research.prompt.md
│   │   ├── p_knowledge-extraction.prompt.md
│   │   ├── p_wisdom-extraction.prompt.md
│   │   ├── p_learning-extraction.prompt.md
│   │   ├── p_analysis.prompt.md
│   │   ├── p_conflict-resolution.prompt.md
│   │   └── p_session-learnings.prompt.md
│   └── hooks/                        ← VS Code lifecycle hooks
│       ├── SessionStart              ← Fires on session open
│       ├── Stop                      ← Fires on session end
│       └── PreCompact                ← Fires before context truncation
│
├── .agent/                           ← Agent runtime data (memory, scripts, dashboard)
│   ├── index.html                    ← Living agent dashboard (auto-updated)
│   ├── memory/                       ← Persistent memory (flat Obsidian vault)
│   │   ├── SYSTEM.md                 ← Memory architecture rules
│   │   ├── index.md                  ← Memory topic map
│   │   ├── log.md                    ← Session log (newest first)
│   │   └── user-profile.md           ← User facts, preferences, patterns
│   └── scripts/                      ← Automation scripts
│       ├── auto-commit.ps1           ← Git auto-commit (runs on VS Code open)
│       ├── update-dashboard.ps1      ← Regenerates dashboard from memory
│       ├── backup-chats.ps1          ← Backs up VS Code chat sessions
│       └── memory-search.py          ← Vector + TF-IDF memory search CLI
│
├── .vscode/
│   └── tasks.json                    ← VS Code task definitions
│
├── .gitignore
└── README.md                         ← This file
```

---

## Skill System

Skills are self-contained capability modules under `.github/skills/`. Each skill has:
- Its own `SKILL.md` with purpose, triggers, protocol, and rules
- Activation keywords that auto-trigger the skill
- No external dependencies (fully portable)

**Skill Categories:**
| Category | Prefix | Purpose |
|----------|--------|---------|
| `core/` | — | Foundational agent behaviors |
| `learning/` | `LEARN-` | Captured + graduated learnings |
| `procedures/` | `PROC-` | Repeatable multi-step workflows |
| `tools/` | `TOOL-` | Tool integrations and capabilities |

---

## Memory System

Memory lives in `.agent/memory/`. Three layers:

| File | Contains | Updated When |
|------|----------|-------------|
| `log.md` | Session log (newest first) | After every significant action |
| `index.md` | Map of all memory topics | When new topic added |
| `user-profile.md` | User facts, preferences, patterns, rules | When user info observed |
| `[topic].md` | Fact sheets by topic | As facts accumulate (5+) |

---

## Knowledge Graph

Every significant entity (person, project, concept, tool, organization) gets its own note in `.agent/memory/`. Nodes link to each other with `[[wikilinks]]` — bidirectional links are auto-maintained. The full graph is exported to `.agent/memory/knowledge-graph.json` on demand.

The graph grows automatically as the agent works — any write operation that surfaces a new entity triggers `TOOL-knowledge-graph` to create and link the node. Searchable via grep or the `memory-search.py` CLI.

---

## Safety System

The agent uses a **5-gate decision system** before every action. No "use judgment" — every gate is binary:

1. **TIER 1 check** → BLOCK if violated
2. **Irreversibility check** → Escalate to Gate 3 if irreversible
3. **External/OS gate** → Require explicit "go" for anything touching OS/servers
4. **Modification gate** → Show plan first for file modifications
5. **Safe execution** → Proceed silently for read-only/additive/local actions

---

## Git Integration

- Auto-commits on every VS Code workspace open (via `.vscode/tasks.json`)
- Commit message: `Auto: YYYY-MM-DD HH:MM`
- Only commits if there are actual changes
- Full history of agent evolution is preserved

---

## Versioning

| Version | Date | Notes |
|---------|------|-------|
| 1.0.0 | 2026-04-17 | Initial release — base infrastructure |
| 1.1.0 | 2026-04-17 | Phase 4+5: Catppuccin Mocha styling · recommended extensions · chat backup restructure · first-run protocol inline (no skill) · self-destruct after onboarding · workspace structure choice at first run (Q8) · dot-folder hide option (Q6) · JSON backup format option (Q7) |
| 2.0.0 | 2026-04-18 | Full audit + path migration (.github/memory → .agent/memory) · KG integration (memory skill delegates entity writes to TOOL-knowledge-graph, bi-directional activation) · TOOL-knowledge-graph v1.1.0 · stale v1.0 duplicate section removed · all hooks + skills verified clean |

---

## Roadmap

### v1.x — Near-term improvements

- **Prompt library expansion** — additional extraction, analysis, and reporting prompts
- **Dashboard auto-update** — richer live dashboard from `update-dashboard.ps1`
- **Heartbeat skill** — periodic self-check, scheduled health tasks

### v2.0 — Agent 2: Multi-Agent Infrastructure

The next major version introduces a **multi-agent architecture** where Agent System One becomes the foundation for a fleet of specialised agents that share infrastructure and communicate.

#### Core Agent 2 Features

| Feature | Description |
|---------|-------------|
| **Agent specialisation** | Dedicated agents per domain — research agent, code agent, writing agent, ops agent — each with a focused skill set |
| **Shared memory backbone** | Agents read from a common `.github/memory/shared/` layer while maintaining private per-agent memory |
| **Cross-agent knowledge graph** | Single `knowledge-graph/` shared across all agents — entities created by any agent are visible to all |
| **Agent orchestration layer** | A root orchestrator agent routes requests to the right specialist. "Research this" → research agent. "Fix this bug" → code agent. |
| **Agent-to-agent protocol** | Structured handoff format: `AGENT-HANDOFF.md` template — request type, context, inputs, expected outputs, return target |
| **Per-agent identity** | Each agent has its own `identity.md`, rule tier extensions, and skill set on top of the shared base |
| **Isolation + shared infrastructure** | Each agent lives in its own folder under `agents/`. Infrastructure (memory, knowledge graph, scripts) is shared via symlinks or a common root |

#### Agent 2 Workspace Infrastructure Vision

In v2.0, workspace organisation goes beyond folders:

- **Knowledge Graph-first navigation** — browse your workspace by concept, not folder
- **Cross-agent linking** — research agent surfaces entities into writing agent's context automatically
- **Smart inbox routing** — captures go to inbox; orchestrator classifies and routes to the right agent
- **Temporal layers** — fleeting → developing → permanent note lifecycle (inspired by Zettelkasten) applied across all agents
- **Published knowledge base** — optional: evergreen notes auto-published to a local web view (Digital Garden model)

---

## License

This is a personal agent system. Adapt freely.
