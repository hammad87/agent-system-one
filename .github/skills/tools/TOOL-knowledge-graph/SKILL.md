# SKILL: TOOL-Knowledge-Graph
**Category:** tools
**Version:** 1.1.0
**Trigger:** knowledge graph, create node, add to knowledge graph, link entities, entity, person node, concept node, project node, tool node, organization node, KG, connect, relationship, wikilink, knowledge base, add entity
**Also loads when:** Memory skill detects a new entity (person, org, project, tool, concept) during a write operation

---

## PURPOSE

Maintain a growing knowledge graph of entities (people, concepts, projects, tools, organizations) with relationships between them. Each entity is a markdown note in `.agent/memory/`. Relationships are bidirectional wikilinks. The graph is auto-generated from those links via `python .agent/scripts/memory-search.py --export-graph`.

---

## ACTIVATE WHEN

- A significant new entity appears in conversation (person, organization, concept, tool, project)
- User says "add to knowledge graph / create node / connect these / add entity"
- A known entity has new information discovered about it
- Two entities should be linked that aren't currently connected
- User wants to browse or search the graph
- **Memory skill delegates here** during a write operation when a new entity note needs to be created
- **Session search reveals** an entity mentioned multiple times but not yet in the graph

---

## ENTITY CATEGORIES

All entity notes live flat in `.agent/memory/`. Use the `**Type:**` field to classify:

| Category | Value | Examples |
|----------|-------|----------|
| people | `Person` | contacts, collaborators, experts |
| concepts | `Concept` | ideas, frameworks, methodologies |
| projects | `Project` | work, initiatives, deliverables |
| tools | `Tool` | software, libraries, platforms |
| organizations | `Organization` | companies, institutions, groups |

---

## PROTOCOL

### Create Entity Note
```
1. Name the entity (lowercase-hyphenated for filename)
2. Create file: .agent/memory/[entity-name].md
3. Note template:
   # [Entity Name]
   **Type:** [Person | Concept | Project | Tool | Organization | Other]
   **Type:** [[index]]   ← link to index so it appears in the graph
   **Created:** YYYY-MM-DD
   **Last Updated:** YYYY-MM-DD
   
   ## Summary
   [2-3 sentence description]
   
   ## Key Facts
   - [fact 1] [date, salience]
   - [fact 2] [date, salience]
   
   ## Related
   - [[EntityA]] — [relationship description]
   - [[EntityB]] — [relationship description]
   
   ## Notes
   [additional context]
   
   ## Change Log
   - YYYY-MM-DD: Created
   
4. Add entry to .agent/memory/index.md (master table)
5. Add bidirectional links in related notes
6. Run: python .agent/scripts/memory-search.py --update-backlinks
```

### Update Entity Note
```
1. Read existing note
2. Add new facts to Key Facts
3. Add new relationships to Related section
4. Update Change Log: "YYYY-MM-DD: [what was updated]"
5. Update related notes with back-link if new relationship added
6. Run: python .agent/scripts/memory-search.py --update-backlinks
```

### Create Bidirectional Link
```
In Entity A note → Related section: "- [[entity-b]] — [A's relationship to B]"
In Entity B note → Related section: "- [[entity-a]] — [B's relationship to A]"
Then run: python .agent/scripts/memory-search.py --update-backlinks
```

### Search Graph
```
1. Check .agent/memory/index.md for entity by name
2. If found: read the note file
3. If not found: grep_search across .agent/memory/ by keyword
4. Report: entity exists / entity not found / similar entities found
```

### Export Graph JSON
```bash
python .agent/scripts/memory-search.py --export-graph
# Generates .agent/memory/knowledge-graph.json from current wikilinks
```

### Update Index
```
After every create/update, add row to .agent/memory/index.md:
| [Name] | [Type] | [filename] | [summary 1 line] |
```

---

## RULES

1. **One note per entity** — no duplicate notes for the same entity
2. **Always bidirectional** — if A links to B, B must link to A
3. **Update, don't replace** — notes grow with new information, never start over
4. **Index stays current** — add new entity notes to `.agent/memory/index.md` immediately
5. **Link on first mention** — when a known entity is mentioned, reference the note with `[[name]]`
6. **Flat vault only** — all entity notes live directly in `.agent/memory/`, no subfolders

---

## OUTPUT FORMAT

- Create: confirmation "Entity note created: .agent/memory/[name].md" + brief summary
- Update: "Entity note updated: .agent/memory/[name].md — [what changed]"
- Search: found/not-found + path if found
- Index: auto-maintained markdown table in `.agent/memory/index.md`
