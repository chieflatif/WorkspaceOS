#!/bin/bash

# Knowledge Intake Audit Script
# Purpose: Identify which raw intake files have been incorporated into workspace
# Usage: ./audit-knowledge-intake.sh

set -e

WORKSPACE_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
RAW_DIR="$WORKSPACE_ROOT/knowledge-intake/raw"
TIMESTAMP=$(date +"%Y-%m-%d-%H%M%S")
REPORT_FILE="$WORKSPACE_ROOT/logs/knowledge-intake-audit-$TIMESTAMP.md"

mkdir -p "$WORKSPACE_ROOT/logs"

echo "🔍 Knowledge Intake Audit"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

# Start report
cat > "$REPORT_FILE" <<EOF
---
type: audit-report
status: complete
created: $(date +"%Y-%m-%d %H:%M")
updated: $(date +"%Y-%m-%d %H:%M")
tags: [knowledge-intake, audit, file-management]
summary: "Audit of knowledge-intake/raw/ files to identify what's been incorporated"
---

# Knowledge Intake Audit Report

**Date:** $(date +"%Y-%m-%d %H:%M")  
**Raw Files Checked:** $RAW_DIR  
**Target Locations:** knowledge/, projects/, personal-context/

---

## FILES FOUND IN RAW INTAKE

EOF

# Count files
TOTAL_FILES=$(find "$RAW_DIR" -name "*.md" | wc -l | tr -d ' ')
echo "📁 Found $TOTAL_FILES markdown files in raw intake folder"
echo ""

# Check each file
INCORPORATED=0
NOT_INCORPORATED=0

echo "| File | Status | Location (if incorporated) |" >> "$REPORT_FILE"
echo "|------|--------|---------------------------|" >> "$REPORT_FILE"

for file in "$RAW_DIR"/*.md; do
    if [ -f "$file" ]; then
        filename=$(basename "$file")
        filesize=$(ls -lh "$file" | awk '{print $5}')
        
        echo "Checking: $filename ($filesize)"
        
        # Extract first unique line of content (skip common headers)
        CONTENT_SAMPLE=$(grep -v "^#" "$file" | grep -v "^---" | grep -v "^\*\*" | grep -E "^.{20,}" | head -1 | cut -c 1-100)
        
        # Search for similar content in workspace
        if [ -n "$CONTENT_SAMPLE" ]; then
            MATCHES=$(grep -r "$CONTENT_SAMPLE" "$WORKSPACE_ROOT/knowledge/" "$WORKSPACE_ROOT/projects/" "$WORKSPACE_ROOT/personal-context/" --include="*.md" -l 2>/dev/null | grep -v "knowledge-intake" | head -1)
            
            if [ -n "$MATCHES" ]; then
                RELATIVE_PATH=$(echo "$MATCHES" | sed "s|$WORKSPACE_ROOT/||")
                echo "  ✅ INCORPORATED → $RELATIVE_PATH"
                echo "| $filename | ✅ Incorporated | \`$RELATIVE_PATH\` |" >> "$REPORT_FILE"
                ((INCORPORATED++))
            else
                echo "  ❌ NOT INCORPORATED"
                echo "| $filename | ❌ Not Incorporated | - |" >> "$REPORT_FILE"
                ((NOT_INCORPORATED++))
            fi
        else
            echo "  ⚠️  EMPTY OR NO CONTENT"
            echo "| $filename | ⚠️ Empty/No Content | - |" >> "$REPORT_FILE"
        fi
    fi
done

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "📊 SUMMARY:"
echo "   Total Files: $TOTAL_FILES"
echo "   ✅ Incorporated: $INCORPORATED"
echo "   ❌ Not Incorporated: $NOT_INCORPORATED"
echo ""

# Add summary to report
cat >> "$REPORT_FILE" <<EOF

---

## SUMMARY

**Total Raw Files:** $TOTAL_FILES  
**✅ Incorporated:** $INCORPORATED  
**❌ Not Incorporated:** $NOT_INCORPORATED  

---

## RECOMMENDED ACTIONS

### Files to Incorporate

EOF

# List not incorporated files
for file in "$RAW_DIR"/*.md; do
    if [ -f "$file" ]; then
        filename=$(basename "$file")
        CONTENT_SAMPLE=$(grep -v "^#" "$file" | grep -v "^---" | grep -v "^\*\*" | grep -E "^.{20,}" | head -1 | cut -c 1-100)
        
        if [ -n "$CONTENT_SAMPLE" ]; then
            MATCHES=$(grep -r "$CONTENT_SAMPLE" "$WORKSPACE_ROOT/knowledge/" "$WORKSPACE_ROOT/projects/" "$WORKSPACE_ROOT/personal-context/" --include="*.md" -l 2>/dev/null | grep -v "knowledge-intake" | head -1)
            
            if [ -z "$MATCHES" ]; then
                echo "- [ ] **$filename** - Needs review and filing" >> "$REPORT_FILE"
            fi
        fi
    fi
done

cat >> "$REPORT_FILE" <<EOF

### Files Already Incorporated (Safe to Archive)

EOF

# List incorporated files
for file in "$RAW_DIR"/*.md; do
    if [ -f "$file" ]; then
        filename=$(basename "$file")
        CONTENT_SAMPLE=$(grep -v "^#" "$file" | grep -v "^---" | grep -v "^\*\*" | grep -E "^.{20,}" | head -1 | cut -c 1-100)
        
        if [ -n "$CONTENT_SAMPLE" ]; then
            MATCHES=$(grep -r "$CONTENT_SAMPLE" "$WORKSPACE_ROOT/knowledge/" "$WORKSPACE_ROOT/projects/" "$WORKSPACE_ROOT/personal-context/" --include="*.md" -l 2>/dev/null | grep -v "knowledge-intake" | head -1)
            
            if [ -n "$MATCHES" ]; then
                RELATIVE_PATH=$(echo "$MATCHES" | sed "s|$WORKSPACE_ROOT/||")
                echo "- [x] **$filename** → Filed at \`$RELATIVE_PATH\`" >> "$REPORT_FILE"
            fi
        fi
    fi
done

cat >> "$REPORT_FILE" <<EOF

---

## NEXT STEPS

1. Review files marked "Not Incorporated"
2. Classify and file them appropriately
3. Move incorporated files from \`raw/\` to archive
4. Update knowledge graph with new content

EOF

echo "✅ Audit complete!"
echo "📄 Report saved to:"
echo "   $REPORT_FILE"
echo ""

