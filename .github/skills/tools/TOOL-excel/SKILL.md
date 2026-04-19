# SKILL: TOOL-Excel
**Category:** tools
**Version:** 1.0.0
**Trigger:** Excel, xlsx, xls, spreadsheet, workbook, sheet, CSV to Excel, read Excel, write Excel, format spreadsheet, Excel file, open spreadsheet, export to Excel

---

## PURPOSE

Read, write, and format Excel files (.xlsx, .xls) and convert between CSV and Excel formats. Produces professionally formatted spreadsheets with consistent styling.

---

## ACTIVATE WHEN

- User provides an Excel file path
- User says "read / write / create / format / update this spreadsheet"
- User needs CSV converted to Excel or vice versa
- User needs data organized into a workbook
- User needs a formatted table saved as Excel

---

## PROTOCOL

### Read Excel
```
1. Open the file at the specified path
2. List all sheets: "This workbook has [N] sheets: [names]"
3. Read requested sheet (default: first sheet if not specified)
4. Present data as a Markdown table (first 20 rows unless more requested)
5. Show: row count, column count, column names
6. Flag empty cells and unusual values
```

### Write / Create Excel
```
1. Define structure:
   - Sheet name(s)
   - Column headers
   - Data rows
   
2. Formatting standards:
   - Header row: bold, background color (if styling requested)
   - Alternating row colors for readability
   - Column widths: auto-fit to content
   - Number formats: appropriate for data type (currency, date, integer, decimal)
   
3. Save to specified path (default: workspace/output/[name].xlsx)
4. Confirm: "Saved [N rows × N columns] to [path]"
```

### Update Excel (add/modify rows or columns)
```
1. Read existing file first
2. Identify target sheet and range
3. Apply changes
4. Save (overwrite original, or save-as new name if safer)
5. Confirm what changed
```

### CSV to Excel
```
1. Read CSV (detect delimiter: comma, semicolon, tab)
2. Infer column types from data
3. Create formatted Excel with:
   - Header row styled
   - Appropriate column widths
   - Data type formatting applied
4. Save as .xlsx in same directory or specified path
```

### Excel to CSV
```
1. Read specified sheet
2. Write as UTF-8 CSV with comma delimiter
3. Save to specified path
4. Confirm: "[N] rows exported to [path]"
```

---

## RULES

1. **Confirm path before writing** — never overwrite without confirming the target
2. **Read before write** — always understand current state before modifying
3. **Headers always on row 1** — standard Excel convention
4. **Preserve existing data** — when updating, only change what was specified
5. **Save to output/** by default — never save to an unclear path

---

## OUTPUT FORMAT

- Read: Markdown table preview + metadata (rows, columns, sheets)
- Write: Saved file + path + row/column count
- Update: Summary of changes applied
- Convert: Saved file path + format details
