#!/bin/bash

# process-legacy-txt.sh
# Process legacy .txt files: summarize, create governed docs, archive originals

set -euo pipefail

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

# Usage
usage() {
    echo "Usage: $0 <directory-with-txt-files>"
    echo ""
    echo "This script will:"
    echo "  1. Scan all .txt files in the directory"
    echo "  2. Analyze content and identify themes"
    echo "  3. Create summary markdown documents with frontmatter"
    echo "  4. Archive original .txt files"
    echo ""
    echo "Example:"
    echo "  $0 cursor-workspace/pipeline-rebel/clients/Ian\ Koniak/CHATBOT/"
    exit 1
}

# Check arguments
if [ $# -eq 0 ]; then
    usage
fi

DIRECTORY="$1"

if [ ! -d "$DIRECTORY" ]; then
    echo -e "${RED}Error: Directory not found: $DIRECTORY${NC}"
    exit 1
fi

# Find all .txt files
TXT_FILES=$(find "$DIRECTORY" -name "*.txt" -type f)
TXT_COUNT=$(echo "$TXT_FILES" | wc -l | tr -d ' ')

if [ "$TXT_COUNT" -eq 0 ]; then
    echo -e "${YELLOW}No .txt files found in: $DIRECTORY${NC}"
    exit 0
fi

echo -e "${BLUE}=========================================${NC}"
echo -e "${BLUE}Legacy .txt File Processing${NC}"
echo -e "${BLUE}=========================================${NC}"
echo "Directory: $DIRECTORY"
echo "Found: $TXT_COUNT .txt files"
echo ""

# Create archive directory
ARCHIVE_DIR="$DIRECTORY/.archive/txt-files-$(date +%Y%m%d-%H%M%S)"
mkdir -p "$ARCHIVE_DIR"

echo -e "${GREEN}Created archive directory: $ARCHIVE_DIR${NC}"
echo ""

# Analyze files and create summaries
echo -e "${BLUE}Analyzing content...${NC}"
echo ""

# Create summary documents directory
SUMMARY_DIR="$DIRECTORY/summaries"
mkdir -p "$SUMMARY_DIR"

# Categories for grouping
declare -A categories
categories["learnings"]="Learnings and Insights"
categories["patterns"]="Patterns and Methodologies"
categories["conversations"]="Conversation Logs"
categories["technical"]="Technical Documentation"
categories["misc"]="Miscellaneous"

# Initialize category files
for cat in "${!categories[@]}"; do
    cat_file="$SUMMARY_DIR/${cat}-summary.md"
    
    # Create with frontmatter
    cat > "$cat_file" << EOF
\`\`\`json frontmatter
{
  "schema": "cursor-workspace/context-engineering/critical-always/document-frontmatter.schema.json",
  "title": "${categories[$cat]} - Legacy Content Summary",
  "type": "doc",
  "project": "$(basename $(dirname $DIRECTORY))",
  "owner": "Latif Horst",
  "created": "$(date +%Y-%m-%d)",
  "updated": "$(date +%Y-%m-%d)",
  "status": "in_progress",
  "tags": ["legacy", "summary", "$cat"],
  "related": ["cursor-workspace/context-engineering/master-context.md"],
  "externalLinks": [],
  "summary": "Summary of ${categories[$cat]} extracted from legacy .txt files",
  "canonical": true
}
\`\`\`

# ${categories[$cat]} - Legacy Content Summary

This document summarizes valuable content extracted from legacy .txt files.

**Source:** $DIRECTORY
**Processed:** $(date +%Y-%m-%d)
**Original Files:** $TXT_COUNT .txt files

---

## Content

EOF
done

# Process each .txt file
count=0
for file in $TXT_FILES; do
    ((count++))
    filename=$(basename "$file")
    
    echo -e "${YELLOW}[$count/$TXT_COUNT] Processing: $filename${NC}"
    
    # Determine category based on filename and content
    category="misc"
    if [[ "$filename" =~ [Ll]earning ]]; then
        category="learnings"
    elif [[ "$filename" =~ [Pp]attern ]]; then
        category="patterns"
    elif [[ "$filename" =~ [Cc]onversation|[Cc]hat|[Ll]og ]]; then
        category="conversations"
    elif [[ "$filename" =~ [Tt]echnical|[Cc]ode|[Aa]pi ]]; then
        category="technical"
    fi
    
    # Get file size
    if [[ "$OSTYPE" == "darwin"* ]]; then
        filesize=$(stat -f%z "$file")
    else
        filesize=$(stat -c%s "$file")
    fi
    
    # Extract first few lines as preview
    preview=$(head -n 10 "$file" | tr '\n' ' ' | cut -c1-200)
    
    # Add to appropriate summary document
    cat_file="$SUMMARY_DIR/${category}-summary.md"
    
    cat >> "$cat_file" << EOF

### $filename

**Original Path:** \`$file\`
**Size:** $filesize bytes
**Archived:** $(date +%Y-%m-%d)

**Preview:**
\`\`\`
$preview
\`\`\`

**Notes:**
- [Add manual notes about valuable content here]
- [Extract key insights, patterns, or learnings]
- [Reference specific sections if needed]

---

EOF
    
    # Move to archive
    mv "$file" "$ARCHIVE_DIR/"
    echo -e "${GREEN}  ✓ Archived to: $ARCHIVE_DIR/$filename${NC}"
done

echo ""
echo -e "${BLUE}=========================================${NC}"
echo -e "${GREEN}Processing Complete${NC}"
echo -e "${BLUE}=========================================${NC}"
echo ""
echo "Summary:"
echo "  Processed: $TXT_COUNT .txt files"
echo "  Archived to: $ARCHIVE_DIR"
echo "  Summaries created in: $SUMMARY_DIR"
echo ""
echo "Summary documents created:"
for cat in "${!categories[@]}"; do
    cat_file="$SUMMARY_DIR/${cat}-summary.md"
    if [ -f "$cat_file" ]; then
        line_count=$(wc -l < "$cat_file")
        echo "  - ${categories[$cat]}: $cat_file ($line_count lines)"
    fi
done
echo ""
echo -e "${YELLOW}Next Steps:${NC}"
echo "1. Review summary documents in: $SUMMARY_DIR"
echo "2. Extract valuable insights and add to [Notes] sections"
echo "3. Update frontmatter (especially summaries and tags)"
echo "4. Move summaries to appropriate project locations"
echo "5. Run validation: ./scripts/validate-frontmatter.sh"
echo "6. Build graph: ./scripts/build-doc-graph.sh"
echo ""
echo -e "${GREEN}Original .txt files safely archived in: $ARCHIVE_DIR${NC}"
