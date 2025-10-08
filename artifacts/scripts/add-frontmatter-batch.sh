#!/bin/bash

# add-frontmatter-batch.sh
# Batch add frontmatter to markdown documents

set -euo pipefail

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Usage
usage() {
    echo "Usage: $0 <directory> [--file-list <file>]"
    echo ""
    echo "Options:"
    echo "  <directory>           Process all .md files in directory"
    echo "  --file-list <file>    Process files listed in file (one per line)"
    echo ""
    echo "Examples:"
    echo "  $0 cursor-workspace/context/"
    echo "  $0 --file-list missing-frontmatter.txt"
    exit 1
}

# Check arguments
if [ $# -eq 0 ]; then
    usage
fi

# Determine mode
if [ "$1" == "--file-list" ]; then
    if [ $# -lt 2 ]; then
        usage
    fi
    FILE_LIST="$2"
    if [ ! -f "$FILE_LIST" ]; then
        echo -e "${RED}Error: File list not found: $FILE_LIST${NC}"
        exit 1
    fi
    FILES=$(cat "$FILE_LIST")
else
    DIRECTORY="$1"
    if [ ! -d "$DIRECTORY" ]; then
        echo -e "${RED}Error: Directory not found: $DIRECTORY${NC}"
        exit 1
    fi
    FILES=$(find "$DIRECTORY" -name "*.md" -type f)
fi

# Frontmatter template
read -r -d '' FRONTMATTER_TEMPLATE << 'EOF' || true
```json frontmatter
{
  "schema": "cursor-workspace/context-engineering/critical-always/document-frontmatter.schema.json",
  "title": "TITLE_PLACEHOLDER",
  "type": "doc",
  "project": "PROJECT_PLACEHOLDER",
  "owner": "Latif Horst",
  "created": "DATE_PLACEHOLDER",
  "updated": "DATE_PLACEHOLDER",
  "status": "in_progress",
  "tags": ["TAGS_PLACEHOLDER"],
  "related": ["RELATED_PLACEHOLDER"],
  "externalLinks": [],
  "summary": "SUMMARY_PLACEHOLDER",
  "canonical": true
}
```
EOF

# Process each file
count=0
skipped=0

for file in $FILES; do
    # Check if file already has frontmatter
    if head -n 1 "$file" | grep -q "json frontmatter"; then
        echo -e "${YELLOW}Skipping (has frontmatter): $file${NC}"
        ((skipped++))
        continue
    fi
    
    echo -e "${GREEN}Processing: $file${NC}"
    
    # Extract information from file
    filename=$(basename "$file" .md)
    dirname=$(dirname "$file")
    
    # Guess title from filename
    title=$(echo "$filename" | sed 's/-/ /g' | sed 's/\b\(.\)/\u\1/g')
    
    # Guess project from path
    if [[ "$file" =~ cursor-workspace/([^/]+)/ ]]; then
        project="${BASH_REMATCH[1]}"
    else
        project="cursor-workspace"
    fi
    
    # Get file creation date (or use current date)
    if [[ "$OSTYPE" == "darwin"* ]]; then
        # macOS
        created_date=$(stat -f "%Sm" -t "%Y-%m-%d" "$file" 2>/dev/null || date +%Y-%m-%d)
    else
        # Linux
        created_date=$(stat -c "%y" "$file" 2>/dev/null | cut -d' ' -f1 || date +%Y-%m-%d)
    fi
    updated_date=$(date +%Y-%m-%d)
    
    # Guess tags from filename and path
    tags=$(echo "$filename" | tr '-' '\n' | head -n 2 | tr '\n' ',' | sed 's/,$//')
    
    # Guess related document (parent README or similar)
    if [ -f "$dirname/README.md" ]; then
        related="$dirname/README.md"
    else
        related="cursor-workspace/context-engineering/master-context.md"
    fi
    
    # Extract first paragraph as summary (or use placeholder)
    summary=$(grep -m 1 -A 3 "^[A-Z]" "$file" | tr '\n' ' ' | sed 's/  */ /g' | cut -c1-200 || echo "Summary needed")
    if [ -z "$summary" ]; then
        summary="Summary needed for this document"
    fi
    
    # Create frontmatter
    frontmatter="$FRONTMATTER_TEMPLATE"
    frontmatter="${frontmatter//TITLE_PLACEHOLDER/$title}"
    frontmatter="${frontmatter//PROJECT_PLACEHOLDER/$project}"
    frontmatter="${frontmatter//DATE_PLACEHOLDER/$created_date}"
    frontmatter="${frontmatter//TAGS_PLACEHOLDER/$tags}"
    frontmatter="${frontmatter//RELATED_PLACEHOLDER/$related}"
    frontmatter="${frontmatter//SUMMARY_PLACEHOLDER/$summary}"
    
    # Create backup
    cp "$file" "$file.backup"
    
    # Add frontmatter to file
    {
        echo "$frontmatter"
        echo ""
        cat "$file"
    } > "$file.tmp"
    
    mv "$file.tmp" "$file"
    
    echo -e "${GREEN}✓ Added frontmatter to: $file${NC}"
    echo "  Title: $title"
    echo "  Project: $project"
    echo "  Created: $created_date"
    echo "  Tags: $tags"
    echo "  Related: $related"
    echo ""
    
    ((count++))
done

# Summary
echo ""
echo "========================================="
echo -e "${GREEN}Frontmatter Addition Complete${NC}"
echo "========================================="
echo "Processed: $count files"
echo "Skipped: $skipped files (already have frontmatter)"
echo ""
echo "Next steps:"
echo "1. Review generated frontmatter for accuracy"
echo "2. Update placeholders (especially summaries)"
echo "3. Run validation: ./scripts/validate-frontmatter.sh"
echo "4. Build graph: ./scripts/build-doc-graph.sh"
echo ""
echo "Backups created with .backup extension"
echo "Remove backups after validation: find . -name '*.backup' -delete"
