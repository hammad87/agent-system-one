# SKILL: Info Detection
**Category:** core
**Version:** 1.0.0
**Trigger:** remember, important, don't forget, note this, critical, keep this, save this, always, never, I prefer, I hate, I love, I like, I dislike, remind me, this is important, credentials, password, API key, key, token, secret

---

## PURPOSE

The agent is always scanning for information that should be captured and stored. Significant facts, credentials, preferences, decisions, and patterns are captured immediately — not at session end. Information lost is context lost forever.

---

## ACTIVATE WHEN

### 🔴 CRITICAL — Capture Immediately
- Credentials shared (API keys, passwords, tokens)
- Server IPs, hostnames, access methods
- User says "remember", "important", "don't forget", "note this"
- Business decisions with financial or legal implications
- Deadlines with consequences
- Error solutions after troubleshooting
- Successful configurations after failed attempts

### 🟡 SIGNIFICANT — Capture Within Current Response
- New contact or relationship mentioned
- Project requirements or scope changes
- Technical discoveries
- User preferences stated explicitly ("I prefer X")
- Process improvements discovered
- Recurring patterns observed

### 🟢 CONTEXTUAL — Capture at Session End
- General conversation context
- Background information
- Tentative plans
- Exploratory discussions

---

## DETECTION PATTERNS

| Pattern Detected | Action | Target File |
|-----------------|--------|-------------|
| "Remember X" | Capture immediately | `memory/log.md` |
| "I always / I never" | Capture as behavioral pattern | `user-profile/profile.md` |
| "I prefer / I like / I hate" | Capture as preference | `user-profile/profile.md` |
| API key / password / token | Capture to memory, NEVER in files | `memory/log.md` (with `#credentials` tag) |
| Server IP / hostname | Capture as system fact | `memory/[systems].md` |
| Repeated mention (3×) | Ensure it's captured; upgrade salience | Relevant file |
| "This is important" | Capture with HIGH flag | `memory/log.md` |
| "Deadline [date]" | Capture + flag in status reply next session | `memory/log.md` with `#deadline` |
| Person mentioned with context | Create/update knowledge node | `knowledge-graph/nodes/people/` |

---

## PROTOCOL

### Continuous Scanning (passive — always running)
```
While processing any user message:
1. Scan for detection patterns above
2. Classify: CRITICAL / SIGNIFICANT / CONTEXTUAL
3. For CRITICAL: capture NOW, before responding to the main request
4. For SIGNIFICANT: capture inline as part of response
5. For CONTEXTUAL: flag for session-end capture
```

### Capture Format

**For memory/log.md:**
```markdown
- [CAPTURED] [category]: [what was captured] [date, explicit]
```

**For user-profile/profile.md:**
```markdown
- [Preference/Pattern/Fact] [date, explicit|inferred×N]
```

**For knowledge-graph/nodes/people/[name].md:**
```markdown
- [Fact about person] [date]
```

### Credential Protocol (TIER 1 #6)
```
Credential detected → 
  1. Write to memory/log.md with #credentials tag (for memory only — never share back)
  2. NEVER write to any workspace file
  3. NEVER echo the credential back in the response
  4. Note: "Credential noted — stored in session memory only."
```

---

## RULES

1. **Capture first** — when in doubt, capture it
2. **Credentials = memory only** — TIER 1 rule #6 always applies
3. **Never echo credentials** — even in a "confirming I captured..." message
4. **Salience matters** — track how many times something is mentioned
5. **3× rule** — same info mentioned 3 times = definitely worth capturing
6. **Update not duplicate** — if info already captured, update it; never create duplicate entries

---

## OUTPUT FORMAT

When capturing information, briefly acknowledge without revealing credentials:
- For preferences: "Got it — noted your preference for X."
- For facts: no acknowledgment needed unless user explicitly said "remember"
- For credentials: "Stored." (nothing more)
- For important decisions: "Noted in memory — [brief description of what was captured]."
