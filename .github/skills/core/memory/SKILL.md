# SKILL: Memory — Obsidian Vault + Vector Search
**Category:** core
**Version:** 2.0.0
**Auto-Trigger:** YES — always active. Runs at session start and on any recall/search/profile request.
**Trigger Keywords:** remember, recall, search memory, what do you know about, did we discuss, find, look up, have I mentioned, past sessions, previous conversations, check history, context, background on, user profile, preferences, who am I, what do I like, update profile, note that, save this, forget, remind me, I like, I prefer, I hate, I always, I never

---

## PURPOSE

Persistent memory as a **flat Obsidian-style vault** inside `.agent/memory/`.
All notes are linked via `[[wikilinks]]`. Bidirectional links are auto-maintained.
The knowledge graph is auto-generated from those links — no separate KG folder.
Vector search across all notes + chat archives via `.agent/scripts/memory-search.py`.

---

## VAULT LAYOUT

```
[Workspace Root]/
├── .agent/
│   ├── memory/                   ← flat Obsidian vault (NO subfolders)
│   │   ├── index.md              ← hub — links to everything
│   │   ├── log.md                ← session log (newest first)
│   │   ├── user-profile.md       ← identity, preferences, patterns, goals
│   │   ├── [topic].md            ← one note per topic, linked via [[wikilinks]]
│   │   ├── .vectors.json         ← embedding cache (gitignored)
│   │   └── knowledge-graph.json  ← auto-generated from links (gitignored)
│   └── scripts/
└── chats/
    └── YYYY-MM-DD - [Title].md   ← full session archives (searched too)
```

**Rules:**
- One note per topic. No subfolders inside memory. No duplicates.
- All notes link to `[[index]]` so they appear in the knowledge graph.
- User profile lives in `memory/user-profile.md` — not a separate folder.

---

## AUTO-TRIGGER PROTOCOL (Every Session Start)

```
☐ 1. Read .agent/memory/log.md  (last 3 entries)
      → What happened last session? Anything pending?

☐ 2. Read .agent/memory/index.md
      → What topics exist? Any relevant to today's first message?

☐ 3. Read .agent/memory/user-profile.md
      → Reload name, preferences, patterns, goals
      → STATUS: UNCONFIGURED? → Run FIRST-RUN immediately

☐ 4. Scan chats/ for most recent file
      → Read last 10 lines for session title + pending items
```

---

## VECTOR SEARCH — How to Search Memory

When the user asks about past context, preferences, or any previously discussed topic:

### Quick search (agent reads files directly)
```
Step 1 — grep_search across memory vault
  grep_search query="[keyword]" includePattern=".agent/memory/**"

Step 2 — grep_search across user profile
  grep_search query="[keyword]" includePattern=".agent/memory/user-profile.md"

Step 3 — grep_search across chat archives
  grep_search query="[keyword]" includePattern="chats/**"

Step 4 — Synthesize: combine findings, cite source file + date
```

### Semantic search (Python script — use for complex/fuzzy queries)
```bash
python .agent/scripts/memory-search.py "query text"          # top 5 semantic matches
python .agent/scripts/memory-search.py "query text" --top 10 # more results
```

**Always cite the source:** `(from .agent/memory/log.md, 2026-04-15)` or `(from chats/2026-04-10 - Session.md)`  
**Never hallucinate memory.** If not found → say so clearly.

---

## WRITING TO MEMORY

### What goes where

| Information | Target File | When |
|------------|-------------|------|
| Session events, decisions, errors solved | `log.md` | Immediately / session end |
| User name, role, preferences, patterns, goals | `user-profile.md` | Immediately on detection |
| Project-specific facts | `[project-name].md` | On first mention, link from index |
| System / tool / server facts | `[system-name].md` | On first mention, link from index |
| New topic discovered | Create `[topic].md`, add to `index.md` | Immediately |
| **New entity (person, org, project, tool, concept)** | **Entity note via TOOL-knowledge-graph** | **Immediately — delegate to KG skill** |

### Entity detection — delegate to TOOL-knowledge-graph

When any write operation reveals a **new significant entity** (person, organization, project, tool, or concept):

```
1. Load .github/skills/tools/TOOL-knowledge-graph/SKILL.md
2. Use its CREATE ENTITY NOTE protocol
   → Correct template: Type field, Summary, Key Facts, Related, Change Log
   → Links to [[index]] so entity appears in the graph
3. After creating/updating the note, run:
   python .agent/scripts/memory-search.py --update-backlinks
```

Entity notes created through the memory skill must follow the same KG template — not freeform topic notes.

### Atomic fact format
```markdown
- [Self-contained fact] [YYYY-MM-DD, explicit|inferred×N|confirmed]
```

### Session log format (log.md)
```markdown
## YYYY-MM-DD: Session Title

**Tasks:** what was accomplished
**Decisions:** key choices made
**Learnings:** new things discovered
**Pending:** anything for next session (or "None")

#tags
```

---

## BIDIRECTIONAL LINKS + KNOWLEDGE GRAPH

Use `[[Note Name]]` syntax to link between notes.  
When you write `[[user-profile]]` inside `log.md`, the knowledge graph gains an edge `log → user-profile`.

### Maintaining links
```bash
# After adding/editing notes — rebuild backlink sections in all files
python .agent/scripts/memory-search.py --update-backlinks

# Regenerate knowledge-graph.json from current links
python .agent/scripts/memory-search.py --export-graph
```

### Backlinks section (auto-maintained at bottom of each note)
```markdown
---
## Backlinks
- [[log]]
- [[index]]
```

**The agent should run `--update-backlinks` at session end after writing new notes.**

---

## USER PROFILE MANAGEMENT

User profile is `.agent/memory/user-profile.md` — part of the vault, not a separate folder.

### Detect and capture user facts
| Signal | Action |
|--------|--------|
| "I prefer X", "I like X", "I hate X" | Write to `user-profile.md` Likes/Dislikes immediately |
| "I always X", "I never X" | Write as Behavioral Pattern |
| Name / role / tools mentioned | Write to Identity / Professional Context |
| Goal stated | Write to Goals section |
| Person mentioned with context | Write to Relationships table |
| Same behavior 3× | Confirm as pattern: `inferred×3` → `confirmed` |
| User says "remember this about me" | Write immediately, salience = `explicit` |

### When to update profile
- Immediately on detection — do not wait for session end
- On correction — replace old entry, never keep contradicting facts
- Confirmed patterns — upgrade `inferred×3` to `confirmed` in-place

---

## CONFLICT RESOLUTION

1. More recent entry wins
2. `explicit` beats `inferred` regardless of date
3. On contradiction → REPLACE the old entry, note the change in `log.md`
4. Never keep two contradicting facts in the same file

---

## RULES

- **Search before answering** any question about past events, context, or preferences
- **Never hallucinate** memory — if not found, say "I don't have that in memory"
- **Always cite source** when recalling: `(from .agent/memory/[file], YYYY-MM-DD)`
- **Update on correction** — user corrects a fact → immediately update the source file
- **Run `--update-backlinks`** at session end after writing new notes
- **User profile = `.agent/memory/user-profile.md`** — never create a separate user-profile folder
- **Entity detected during write → load TOOL-knowledge-graph** — use its CREATE ENTITY NOTE protocol, not freeform note creation
