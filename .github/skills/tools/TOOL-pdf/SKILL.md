# SKILL: TOOL-PDF
**Category:** tools
**Version:** 1.0.0
**Trigger:** PDF, pdf file, extract from PDF, read PDF, convert PDF, PDF to markdown, PDF to text, PDF pages, PDF table, PDF content, summarize PDF, what's in this PDF

---

## PURPOSE

Read, extract, and convert PDF files. Handles text extraction, page-range reading, table detection, and conversion to Markdown.

---

## ACTIVATE WHEN

- User provides a PDF file path or uploads a PDF
- User says "read / extract / convert / summarize this PDF"
- User needs specific pages from a PDF
- User needs tables extracted from a PDF

---

## PROTOCOL

### Read PDF (full or page range)
```
Tool: Read file content at the given path
If page range specified: note start/end pages and extract that section
For large PDFs: read in chunks, summarize each, then combine
```

### Extract Text
```
1. Read the PDF
2. Extract text content preserving structure (headings, lists, paragraphs)
3. Note any sections that appear to be tables
4. Flag images (cannot be extracted — note as [IMAGE: description if caption visible])
```

### Extract Tables
```
1. Identify table structure from spacing/alignment patterns
2. Convert to Markdown table format:
   | Column A | Column B | Column C |
   |----------|----------|----------|
   | value    | value    | value    |
3. If table structure is unclear: present as pre-formatted text block
```

### Convert PDF to Markdown
```
1. Extract full text
2. Apply Markdown formatting:
   - ALL CAPS or larger text → ## Heading
   - Bullet lists → - list item
   - Numbered sequences → 1. item
   - Tables → Markdown tables
3. Save to same directory as PDF with .md extension (or location user specifies)
```

### Summarize PDF
```
1. Read full content
2. Apply PROC-analysis or p_knowledge-extraction as appropriate
3. Produce structured summary with:
   - Document type and purpose
   - Key sections
   - Main findings/content
   - Important data points
```

---

## RULES

1. **Always confirm file path exists** before attempting to read
2. **Page range first** for large PDFs — don't read 200 pages when user wants chapter 3
3. **Flag unreadable content** — never silently skip text that couldn't be extracted
4. **Tables as Markdown** — always prefer structured output over raw dump
5. **Save conversions** to workspace/resources/ unless user specifies otherwise

---

## OUTPUT FORMAT

- Extracted text: formatted markdown
- Tables: markdown table format
- Summaries: structured markdown document
- Conversions: saved .md file + path confirmation
