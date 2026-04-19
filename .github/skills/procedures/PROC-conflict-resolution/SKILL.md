# SKILL: PROC-Conflict-Resolution
**Category:** procedures
**Version:** 1.0.0
**Trigger:** conflict, duplicate, contradiction, two versions, which is right, sync conflict, conflict file, which one is correct, merge these, resolve duplicate, conflicting information, two copies, outdated vs new, superseded

---

## PURPOSE

Resolves conflicts between information sources — duplicate notes, sync conflicts, contradictory facts in memory, or two versions of the same file. Produces a single authoritative version with the best of both, and a clear record of what was merged/superseded.

---

## ACTIVATE WHEN

- Two files appear to contain the same or conflicting information
- Memory log has contradictory facts about the same topic
- Sync conflict file detected (e.g. `.md.conflict` or `file (2).md`)
- User says "which one is right / which should I keep / merge these"
- Duplicate knowledge graph nodes exist for the same entity
- An old version and a new version of a document both exist

---

## PROTOCOL

### Step 1 — Identify the Conflict

```
1. Name the two (or more) conflicting sources:
   - Source A: [file/location/date]
   - Source B: [file/location/date]
   
2. Classify the conflict type:
   - DUPLICATE: Same information in two places
   - CONTRADICTORY: Different facts for the same claim
   - VERSIONED: Old version vs new version of the same document
   - SYNC CONFLICT: Two edits to the same file from different sources

3. What is the scope? (1 fact vs full document)
```

### Step 2 — Compare

Read both sources completely before starting resolution.

```
For each piece of information in both sources:
A-only: [exists only in Source A]
B-only: [exists only in Source B]  
A+B same: [exists in both, same content — no conflict]
A+B different: [exists in both, different content — TRUE CONFLICT]
```

### Step 3 — Resolve Each Conflict

For each TRUE CONFLICT:
```
Apply this priority order:
1. More recent date → wins
2. More specific/detailed → wins  
3. Explicitly confirmed by user → wins over inferred
4. Primary source → wins over secondary
5. Still true in current context → wins over historical
6. If truly unclear: flag for user decision
```

### Step 4 — Merge

Create one authoritative version:
```
1. Start with the more complete/recent source as base
2. Add any unique valuable content from the other source
3. For each resolved conflict: use the winner, add note if helpful
4. Mark superseded facts: [SUPERSEDED: see updated value]
5. Add merge header to the file:
   ---
   merged: YYYY-MM-DD
   sources: [A], [B]
   ---
```

### Step 5 — Handle the Losers

```
For duplicate files/notes:
- Move the superseded one to workspace/archive/[filename]
- Add a header: "# ARCHIVED — superseded by [canonical file] on [date]"
- NEVER delete

For sync conflict files:
- Rename original to [name]-RESOLVED.md
- Archive the conflict copy to workspace/archive/

For memory facts:
- Update the canonical fact in the correct file
- Add note: "[SUPERSEDED: old value] → [new value] [date]"
```

### Step 6 — Document

Write to memory/log.md:
```markdown
- CONFLICT RESOLVED: [what was merged] [date] #conflict
  Sources: [A] + [B]
  Method: [how resolved]
  Outcome: [canonical location]
```

---

## SPECIAL CASE: User Decides

When the priority order above doesn't produce a clear winner:
```
Present to user:
"I found two conflicting versions of [X]:
Version A: [content] (from [source], [date])
Version B: [content] (from [source], [date])
Which is correct, or should I merge them?"
```
Wait for user's answer before proceeding.

---

## RULES

1. **Read both sources fully** before starting any merge
2. **Never delete** — always archive the loser
3. **Document the merge** — the decision must be traceable
4. **Recency wins** — when in doubt, newer is more likely correct
5. **When truly unclear, ask** — never guess on conflicting facts that matter
6. **One canonical version** — the goal is zero redundancy, one truth

---

## OUTPUT FORMAT

- Resolved canonical file (merged, clean)
- Archived superseded file (in workspace/archive/)
- Log entry in memory/log.md
- Verbal summary: "Resolved conflict between [A] and [B] — canonical version is at [location]."
