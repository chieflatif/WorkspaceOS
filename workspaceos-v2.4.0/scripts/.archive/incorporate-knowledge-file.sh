#!/bin/bash

# Knowledge Incorporation Workflow Script
# Purpose: Mark a raw intake file as incorporated and archive it
# Usage: ./incorporate-knowledge-file.sh <filename-in-raw>

set -e

WORKSPACE_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
RAW_DIR="$WORKSPACE_ROOT/knowledge-intake/raw"
ARCHIVE_DIR="$WORKSPACE_ROOT/knowledge-intake/archive"
TIMESTAMP=$(date +"%Y-%m-%d")

# Check if filename provided
if [ -z "$1" ]; then
    echo "❌ Error: No filename provided"
    echo ""
    echo "Usage: ./incorporate-knowledge-file.sh <filename>"
    echo "Example: ./incorporate-knowledge-file.sh pickaxe_strategic_analysis.md"
    echo ""
    echo "Available files in raw intake:"
    ls -1 "$RAW_DIR"/*.md 2>/dev/null | xargs -n 1 basename || echo "  (none)"
    exit 1
fi

FILENAME="$1"
SOURCE_FILE="$RAW_DIR/$FILENAME"

# Check if file exists
if [ ! -f "$SOURCE_FILE" ]; then
    echo "❌ Error: File not found: $SOURCE_FILE"
    echo ""
    echo "Available files:"
    ls -1 "$RAW_DIR"/*.md 2>/dev/null | xargs -n 1 basename || echo "  (none)"
    exit 1
fi

# Create archive directory if it doesn't exist
mkdir -p "$ARCHIVE_DIR"

# Archive filename with timestamp
ARCHIVE_FILENAME="${TIMESTAMP}-${FILENAME}"
ARCHIVE_FILE="$ARCHIVE_DIR/$ARCHIVE_FILENAME"

echo "📦 Knowledge File Incorporation Workflow"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "📄 Source: $FILENAME"
echo "📁 Archive: $ARCHIVE_FILENAME"
echo ""

# Move file to archive
mv "$SOURCE_FILE" "$ARCHIVE_FILE"

echo "✅ File archived successfully!"
echo ""
echo "📊 Archive Summary:"
echo "   Original: knowledge-intake/raw/$FILENAME"
echo "   Archived: knowledge-intake/archive/$ARCHIVE_FILENAME"
echo ""
echo "🗂️  Archive now contains:"
ARCHIVE_COUNT=$(find "$ARCHIVE_DIR" -name "*.md" | wc -l | tr -d ' ')
echo "   $ARCHIVE_COUNT incorporated files"
echo ""

# Create incorporation log if it doesn't exist
LOG_FILE="$WORKSPACE_ROOT/knowledge-intake/INCORPORATION-LOG.md"
if [ ! -f "$LOG_FILE" ]; then
    cat > "$LOG_FILE" <<'EOF'
---
type: log
status: active
created: 2025-10-26
updated: 2025-10-26
tags: [knowledge-intake, incorporation-log, file-tracking]
summary: "Log of all knowledge files incorporated into workspace"
---

# Knowledge Incorporation Log

**Purpose:** Track which raw intake files have been incorporated and where they were filed.

**Workflow:**
1. File dropped into `knowledge-intake/raw/`
2. AI processes and incorporates content
3. File archived to `knowledge-intake/archive/[date]-[filename]`
4. Log entry created below

---

## Incorporation Records

EOF
fi

# Add log entry
cat >> "$LOG_FILE" <<EOF
### $ARCHIVE_FILENAME

**Date Incorporated:** $TIMESTAMP  
**Original Filename:** $FILENAME  
**Archived To:** \`knowledge-intake/archive/$ARCHIVE_FILENAME\`  
**Incorporated Into:** [AI should fill this in or user can add manually]  
**Notes:** [Add notes about how content was used]

---

EOF

echo "📝 Log entry created in:"
echo "   knowledge-intake/INCORPORATION-LOG.md"
echo ""
echo "⚠️  NEXT STEP: Update log entry with where content was filed"
echo ""

