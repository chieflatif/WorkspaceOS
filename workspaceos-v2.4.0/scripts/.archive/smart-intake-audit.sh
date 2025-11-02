#!/bin/bash

# Smart Knowledge Intake Audit
# Purpose: Intelligently check if raw files have been incorporated by analyzing topics/keywords
# Usage: ./smart-intake-audit.sh

set -e

WORKSPACE_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
RAW_DIR="$WORKSPACE_ROOT/knowledge-intake/raw"
TIMESTAMP=$(date +"%Y-%m-%d-%H%M%S")

echo "🔍 Smart Knowledge Intake Audit"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

# Generate audit prompt for AI
AUDIT_PROMPT="$WORKSPACE_ROOT/knowledge-intake/audit-prompt-$TIMESTAMP.md"

cat > "$AUDIT_PROMPT" <<EOF
---
type: audit-prompt
status: active
created: $(date +"%Y-%m-%d %H:%M")
updated: $(date +"%Y-%m-%d %H:%M")
tags: [knowledge-intake, audit, ai-analysis]
summary: "AI-assisted audit to determine which raw intake files have been incorporated"
---

# Knowledge Intake Smart Audit

**Purpose:** Determine which files in \`knowledge-intake/raw/\` have already been incorporated into the workspace.

---

## FILES TO AUDIT

EOF

# List all files with sizes
echo "| File | Size | Key Topics |" >> "$AUDIT_PROMPT"
echo "|------|------|------------|" >> "$AUDIT_PROMPT"

for file in "$RAW_DIR"/*.md; do
    if [ -f "$file" ]; then
        filename=$(basename "$file")
        filesize=$(ls -lh "$file" | awk '{print $5}')
        
        # Extract key topics from first 50 lines
        TOPICS=$(head -50 "$file" | grep -E "^#|^\*\*" | head -5 | sed 's/^#* //' | sed 's/^\*\*//' | sed 's/\*\*$//' | tr '\n' ' ')
        
        echo "| \`$filename\` | $filesize | $TOPICS |" >> "$AUDIT_PROMPT"
    fi
done

cat >> "$AUDIT_PROMPT" <<'EOF'

---

## ANALYSIS INSTRUCTIONS

For EACH file above:

1. **Read the file** from \`knowledge-intake/raw/[filename]\`

2. **Identify key topics** (what is this file about?)
   - Main subject matter
   - Key concepts covered
   - Specific tools/platforms mentioned

3. **Search workspace** for related content:
   - Search \`projects/active/\` for project folders with similar topics
   - Search \`knowledge/\` for related knowledge documents
   - Check file sizes and content depth

4. **Determine incorporation status:**
   - ✅ **INCORPORATED:** Content exists in workspace (even if restructured/rewritten)
   - ❌ **NOT INCORPORATED:** Content is unique and missing from workspace
   - 🤔 **PARTIAL:** Some content incorporated, some missing
   - 🗑️ **DUPLICATE:** Exact duplicate of another raw file

5. **If incorporated, identify WHERE:**
   - Specific project folder path
   - Knowledge document path
   - OR multiple locations if content was split

---

## OUTPUT FORMAT

\`\`\`markdown
### [filename]

**Size:** [filesize]  
**Topics:** [list key topics]  
**Status:** ✅ Incorporated / ❌ Not Incorporated / 🤔 Partial / 🗑️ Duplicate

**Incorporated Into:**
- \`path/to/project/file.md\` (if incorporated)
- \`path/to/knowledge/file.md\` (if incorporated)

**Evidence:**
- [explain how you determined this]
- [show topic overlap or content similarity]

**Recommendation:**
- ✅ ARCHIVE (move to knowledge-intake/archive/)
- ⚠️ REVIEW (needs manual check)
- ❌ INCORPORATE (needs to be filed)

**Filing Suggestion (if not incorporated):**
- Recommended location: \`path/to/correct/location/\`
- Reason: [why this location]

---
\`\`\`

Repeat for ALL files in the audit list.

---

## FINAL SUMMARY

At the end, provide:

**Archivable (Incorporated):**
- List of files safe to archive with commands

**Needs Incorporation:**
- List of files that need to be filed
- Suggested locations for each

**Needs Review:**
- Files where status is unclear

---

## OUTPUT LOCATION

Save audit report to:
\`/knowledge-intake/audit-report-$TIMESTAMP.md\`

Include frontmatter:
\`\`\`yaml
---
type: audit-report
status: complete
created: [timestamp]
updated: [timestamp]
tags: [knowledge-intake, audit, filing]
summary: "Smart audit of raw intake files with incorporation status and recommendations"
---
\`\`\`

---

**Be thorough.** This audit determines which files can be safely archived vs. which still need work.
EOF

echo "✅ Generated smart audit prompt:"
echo "   $AUDIT_PROMPT"
echo ""
echo "📋 Next Steps:"
echo "   1. AI reads this prompt"
echo "   2. AI analyzes each raw file by topic"
echo "   3. AI determines incorporation status"
echo "   4. AI generates audit report with recommendations"
echo "   5. Report saved to: knowledge-intake/audit-report-$TIMESTAMP.md"
echo ""
echo "🤖 Starting AI analysis now..."
echo ""

