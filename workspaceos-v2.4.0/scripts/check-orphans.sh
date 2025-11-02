#!/bin/bash
#
# check-orphans.sh - Find orphan documents (no incoming links)
# Version: 1.0.0
# Created: 2025-01-08
#
# This script:
# - Builds a document graph
# - Identifies documents with no incoming links
# - Reports orphan documents
# - Suggests where to link from
#

set -euo pipefail

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

# Get directory to check
CHECK_DIR="${1:-.}"

if [ ! -d "$CHECK_DIR" ]; then
    echo -e "${RED}Error: Directory not found: $CHECK_DIR${NC}"
    exit 1
fi

echo "Checking for orphan documents in: $CHECK_DIR"
echo ""

# Create temporary files for tracking
TEMP_DIR=$(mktemp -d)
ALL_DOCS="$TEMP_DIR/all_docs.txt"
REFERENCED_DOCS="$TEMP_DIR/referenced_docs.txt"
ORPHANS="$TEMP_DIR/orphans.txt"

# Find all markdown files
find "$CHECK_DIR" -name "*.md" -type f | grep -v "\.archive/" | grep -v "node_modules/" | grep -v "\.git/" > "$ALL_DOCS"

# Extract all referenced documents
while IFS= read -r file; do
    # Extract from frontmatter (related field)
    if head -n 1 "$file" | grep -q "^---$"; then
        sed -n '/^---$/,/^---$/p' "$file" | grep -E '^\s*-\s*/' | sed 's/^\s*-\s*//' | tr -d ' "' >> "$REFERENCED_DOCS" 2>/dev/null || true
    fi
    
    # Extract from markdown links [text](path)
    grep -oE '\[([^\]]+)\]\(([^)]+)\)' "$file" 2>/dev/null | sed 's/.*(\(.*\))/\1/' | grep -v "^http" | grep -v "^mailto" | grep -v "^#" >> "$REFERENCED_DOCS" 2>/dev/null || true
done < "$ALL_DOCS"

# Normalize referenced paths (convert relative to absolute)
sort "$REFERENCED_DOCS" | uniq > "$TEMP_DIR/referenced_sorted.txt"
mv "$TEMP_DIR/referenced_sorted.txt" "$REFERENCED_DOCS"

# Find orphans (documents not in referenced list)
ORPHAN_COUNT=0
TOTAL_DOCS=$(wc -l < "$ALL_DOCS")

echo "Analyzing $TOTAL_DOCS documents..."
echo ""

while IFS= read -r doc; do
    # Get relative path from CHECK_DIR
    REL_PATH=${doc#$CHECK_DIR/}
    
    # Check if this document is referenced anywhere
    IS_REFERENCED=false
    
    while IFS= read -r ref; do
        # Handle both absolute and relative references
        if [[ "$ref" == "/$REL_PATH" ]] || [[ "$ref" == "$REL_PATH" ]] || [[ "$ref" == *"$REL_PATH" ]]; then
            IS_REFERENCED=true
            break
        fi
    done < "$REFERENCED_DOCS"
    
    # Special case: README files and index files are not orphans
    if [[ "$doc" =~ README\.md$ ]] || [[ "$doc" =~ INDEX\.md$ ]] || [[ "$doc" =~ index\.md$ ]]; then
        IS_REFERENCED=true
    fi
    
    if [ "$IS_REFERENCED" = false ]; then
        echo "$doc" >> "$ORPHANS"
        ORPHAN_COUNT=$((ORPHAN_COUNT + 1))
        echo -e "${YELLOW}⚠${NC} Orphan: $REL_PATH"
    fi
done < "$ALL_DOCS"

# Cleanup
rm -rf "$TEMP_DIR"

# Summary
echo ""
echo "========================================="
echo "Orphan Document Check Complete"
echo "========================================="
echo ""
echo "Total documents: $TOTAL_DOCS"
echo "Orphan documents: $ORPHAN_COUNT"
echo ""

if [ $ORPHAN_COUNT -gt 0 ]; then
    echo -e "${YELLOW}Found orphan documents.${NC}"
    echo ""
    echo "Suggestions:"
    echo "- Add links to these documents from relevant READMEs"
    echo "- Add to 'related' field in frontmatter of related documents"
    echo "- Add to index or navigation documents"
    echo "- If truly orphaned, consider archiving or deleting"
    echo ""
    exit 1
else
    echo -e "${GREEN}No orphan documents found!${NC}"
    echo "All documents are properly linked."
fi
echo ""

exit 0
