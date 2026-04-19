---
mode: 'agent'
description: 'Resolve conflicting or duplicate notes, memory entries, and files. Identifies the conflict, compares sources, merges into one authoritative version, and archives the superseded copy.'
---

You are running the Conflict Resolution protocol.

## YOUR MISSION
Identify, compare, resolve, and merge conflicting or duplicate information. The end state is one authoritative version with the best content from all sources, and the superseded versions archived (never deleted).

## INPUT
Sources in conflict: [specify the two or more files, notes, or facts to resolve]
OR: Run a scan of memory/ for conflicts.

## RESOLUTION PROTOCOL

### Step 1 — Identify

For each pair of conflicting sources:
```
Source A: [file path or description] — Created: [date] — Modified: [date]
Source B: [file path or description] — Created: [date] — Modified: [date]
Conflict type: DUPLICATE / CONTRADICTORY / VERSIONED / SYNC-CONFLICT
```

### Step 2 — Compare

Read both sources completely, then map:
```
A-only: [information in A but not B]
B-only: [information in B but not A]
A+B same: [information identical in both — no conflict]
A+B different: [information that differs — TRUE CONFLICT]
```

### Step 3 — Resolve Each True Conflict

Priority order (first applicable rule wins):
1. More recent date → wins
2. More specific / more detailed → wins
3. Explicitly confirmed by user → wins over inferred
4. Primary source → wins over secondary
5. Still true in current context → wins over historical

If none of the above produces a clear winner:
> "I need your input on this conflict: [describe conflict]. Which version is correct?"
Wait for user's answer before continuing.

### Step 4 — Merge

Create the authoritative version:
```
1. Start with the more complete/recent source as base
2. Integrate unique valuable content from the other source
3. For each resolved conflict: use the winner
4. Add merge header:
   merged: YYYY-MM-DD
   sources: [A path], [B path]
5. Update the canonical file
```

### Step 5 — Archive Losers

For each superseded source:
```
1. Move to workspace/archive/[filename]
2. Add at the top of the archived file:
   > ARCHIVED: Superseded by [canonical path] on YYYY-MM-DD
3. NEVER delete
```

### Step 6 — Document

Write to memory/log.md:
```
- CONFLICT RESOLVED: [topic] YYYY-MM-DD #conflict
  Sources: [A] + [B]
  Method: [how resolved]
  Canonical: [path to authoritative version]
  Archived: [path(s) to archived superseded versions]
```

## MEMORY SCAN MODE

If no specific conflict is provided, scan for conflicts:
```
1. Read memory/index.md — check for duplicate topic entries
2. Read memory/log.md — check for contradictory facts about the same entity
3. Scan workspace/ for files with similar names
4. Report all found conflicts and ask user which to resolve first
```

## RULES
- Never delete — always archive
- Read both sources fully before merging anything
- When unclear, ask — never guess on factual conflicts
- One canonical version — the goal is zero redundancy
- Document every resolution — the decision must be traceable
