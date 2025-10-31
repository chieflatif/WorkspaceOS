---
type: workflow
status: active
created: 2025-10-26 14:45
updated: 2025-10-26 14:45
tags: [workflow, document-export, formatting, professional-output]
relations:
  - ../docs/system-guide.md
  - ../scripts/export-document.sh
summary: "Workflow for converting markdown documents to professional formats (Word, HTML, PDF)"
---

# Export Professional Document Workflow

**Purpose:** Convert markdown documents to professional formats for printing, sharing, or client delivery

**Supported Formats:**
- Word (.docx) - Fully editable
- HTML - Browser-ready with modern styling
- PDF - Print-ready via browser

---

## When to Use This Workflow

- Converting letters to printable PDFs
- Creating Word documents for client editing
- Generating professional proposals
- Exporting reports for non-markdown users
- Creating client deliverables

---

## Workflow Steps

### Step 1: Prepare Your Markdown Document

Ensure your document is:
- Saved in appropriate location (usually `/assets/`)
- Has clean markdown formatting
- Contains all necessary content
- Validated with `quick-validate.sh` (if applicable)

**Example location:**
```
assets/letters/reference-letter-2025-10-26.md
assets/proposals/client-proposal-2025-10-26.md
assets/reports/quarterly-review-2025-10-26.md
```

---

### Step 2: Run Export Script

**Export to all formats (recommended):**
```bash
./scripts/export-document.sh path/to/your-file.md all
```

**Export to specific format:**
```bash
# Word only
./scripts/export-document.sh path/to/your-file.md docx

# HTML only
./scripts/export-document.sh path/to/your-file.md html

# PDF only (opens in browser)
./scripts/export-document.sh path/to/your-file.md pdf
```

---

### Step 3: Access Your Exported Files

Files are created in the same directory as your source markdown:

**Example:**
```
Input:  assets/letters/reference-letter.md

Output:
  assets/letters/reference-letter.docx  ← Edit in Word/Pages
  assets/letters/reference-letter.html  ← View in browser
  Browser opens automatically for PDF export
```

---

### Step 4: For PDF - Save from Browser

When the script runs with `pdf` or `all`:
1. Browser opens automatically with styled HTML
2. Press `Cmd+P` (Print)
3. Click PDF dropdown (bottom left)
4. Select "Save as PDF"
5. Choose location and save

**Result:** Professional, print-ready PDF

---

## Common Use Cases

### Use Case 1: Reference Letter
```bash
# You created: assets/letters/thomas-reference-2025-10-26.md
./scripts/export-document.sh assets/letters/thomas-reference-2025-10-26.md all

# Result: Word doc to edit, HTML to preview, PDF to print and sign
```

### Use Case 2: Client Proposal
```bash
# You created: assets/proposals/website-redesign-proposal.md
./scripts/export-document.sh assets/proposals/website-redesign-proposal.md docx

# Result: Word doc client can review and edit
```

### Use Case 3: Quarterly Report
```bash
# You created: assets/reports/q4-2025-report.md
./scripts/export-document.sh assets/reports/q4-2025-report.md pdf

# Result: Opens in browser for PDF export
```

---

## Natural Language Triggers

The AI recognizes these requests:

- "Export this to Word"
- "Convert this to PDF"
- "Create a printable version"
- "Make this into a professional document"
- "I need this in Word format"
- "Generate PDF from this"

**AI will:**
1. Identify the document you're referring to
2. Run the export script with appropriate format
3. Show you where the files were created
4. Guide you through PDF save if needed

---

## Technical Details

**Dependencies:**
- Pandoc (auto-installed via Homebrew if missing)
- Modern web browser (for PDF export)

**Styling:**
- HTML uses Water.css for professional, clean formatting
- Word documents use standard professional formatting
- PDFs inherit HTML styling via browser print

**File Sizes:**
- Word (.docx): ~10-15KB for typical letter
- HTML: ~3-5KB
- PDF: Varies based on content (typically 50-200KB)

---

## Troubleshooting

### "Pandoc not found"
**Solution:** Script auto-installs Pandoc via Homebrew. Wait for installation to complete.

### "File not found"
**Solution:** Verify file path is correct. Use tab completion or copy path from file explorer.

### PDF looks different than expected
**Solution:** Use browser print preview to adjust:
- Margins (via print dialog)
- Headers/footers (disable if not needed)
- Page orientation (portrait vs landscape)

### Want custom styling
**Solution:** Edit the script's CSS reference or create custom HTML template

---

## Integration with WorkspaceOS

This workflow integrates seamlessly:

**Document Creation → Export:**
```
1. AI creates markdown in /assets/
2. You say "export this to Word"
3. AI runs export-document.sh
4. You get professional formats
```

**Workflow Chain:**
```
Create content → Validate → Export → Deliver
```

---

## Best Practices

1. **Always export from final markdown**
   - Don't edit exported files, edit markdown source
   - Re-export after changes

2. **Use 'all' format for important documents**
   - Word for client editing
   - HTML for quick preview
   - PDF for final delivery

3. **Keep exports with source**
   - Files stay in same directory
   - Easy to find and update

4. **Version control**
   - Archive markdown source before major edits
   - Re-export to keep formats in sync

---

## Related Workflows

- `draft-professional-content.md` - Creating the source document
- `validate-document-quality.md` - Pre-export validation
- `archive-document-version.md` - Version control before export

---

## Quick Reference

```bash
# Most common usage
./scripts/export-document.sh <file.md> all

# Creates:
# - file.docx (edit in Word/Pages)
# - file.html (preview in browser)
# - Opens browser for PDF export
```

**That's it!** Professional documents from markdown in seconds.

