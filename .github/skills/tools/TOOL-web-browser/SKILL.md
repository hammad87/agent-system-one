# SKILL: TOOL-Web-Browser
**Category:** tools
**Version:** 1.0.0
**Trigger:** browse, visit, navigate, open URL, go to, website, web page, screenshot, scrape, extract from page, read page, web content, look at this site, check this URL, fetch page, web search, look up

---

## PURPOSE

Browse websites, navigate pages, take screenshots, extract content, and interact with web pages. Playwright MCP is the primary tool — persistent sessions with saved authentication. Falls back to other approaches only if Playwright is unavailable.

---

## ACTIVATE WHEN

- User provides a URL
- User says "browse / visit / navigate / check / look at [URL or site name]"
- User needs content extracted from a web page
- User needs a screenshot of a page
- User needs to interact with a web form or button
- Researching requires reading full page content (not just search snippets)

---

## TOOL PRIORITY

```
1. Playwright MCP (mcp_playwright-mc_browser_*) — PRIMARY
   - Persistent session (saved logins)
   - Full page interaction
   - Screenshots
   - JavaScript-rendered content
   
2. Web search tools — for finding URLs / quick lookups

3. Other browser tools — only if Playwright fails 2+ attempts
```

---

## PROTOCOL

### Navigate and Read
```
1. browser_navigate(url)
2. browser_snapshot() → get page structure
3. browser_take_screenshot() → visual record
4. Extract relevant content from snapshot
5. If more detail needed: browser_evaluate() for specific elements
```

### Extract Content
```
1. Navigate to page
2. Take snapshot
3. Identify content areas (main content, not nav/footer/ads)
4. Extract:
   - Main text content
   - Key data points
   - Links (if relevant)
   - Tables (convert to Markdown)
5. Save to workspace/resources/ if this is research material
```

### Screenshot
```
1. Navigate to page
2. browser_take_screenshot()
3. Save to workspace/resources/screenshots/ or specified path
4. Note: URL, date, purpose
```

### Fill Form / Interact
```
1. Navigate to page
2. Identify form elements via snapshot
3. For login/auth forms: check if session is already authenticated first
4. Fill fields: browser_fill_form() or browser_type()
5. Submit: browser_click() on submit button
6. Confirm action succeeded via snapshot
```

### Multi-Page Research
```
1. Start with overview/index page
2. Navigate to each relevant subpage
3. Extract key content from each
4. Synthesize across pages
5. Save combined findings to workspace/resources/
```

---

## RULES

1. **Playwright first** — always try Playwright before any fallback
2. **Screenshot for visual reference** — when content might change, screenshot it
3. **Save research material** — content extracted for research → workspace/resources/
4. **Respect robots.txt intent** — don't scrape sites that clearly prohibit it
5. **Note the date** — web content changes; always log when it was captured
6. **NEVER use mcp_docker_fetch** — permanently banned; use Playwright or web search

---

## OUTPUT FORMAT

- Navigation: confirmation of page reached + title
- Extraction: structured markdown with source URL and date
- Screenshot: file path confirmation
- Interaction: confirmation of action + page state after
