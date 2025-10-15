#!/bin/bash
# check-dependencies.sh - Check what depends on a document
# Version: 1.0.0
# Created: 2025-01-09

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WORKSPACE_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

# Check if file argument provided
if [ $# -eq 0 ]; then
    echo -e "${RED}Error: No file specified${NC}"
    echo "Usage: $0 <file-path>"
    exit 1
fi

TARGET_FILE="$1"
TARGET_BASENAME="$(basename "$TARGET_FILE")"

if [ ! -f "$TARGET_FILE" ]; then
    echo -e "${RED}Error: File not found: $TARGET_FILE${NC}"
    exit 1
fi

echo "========================================="
echo "Dependency Check"
echo "========================================="
echo "Target: $TARGET_FILE"
echo ""

# Find all markdown files that reference this file
echo "Searching for references..."
echo ""

REFERENCES=()

# Search in all markdown files
while IFS= read -r -d '' file; do
    if [ "$file" != "$TARGET_FILE" ]; then
        # Check frontmatter for related-docs
        if grep -q "related-docs:" "$file" 2>/dev/null; then
            if grep -A 10 "related-docs:" "$file" | grep -q "$TARGET_BASENAME"; then
                REFERENCES+=("$file")
            fi
        fi
        
        # Check content for markdown links
        if grep -q "\[.*\]($TARGET_BASENAME)" "$file" 2>/dev/null; then
            if [[ ! " ${REFERENCES[@]} " =~ " ${file} " ]]; then
                REFERENCES+=("$file")
            fi
        fi
        
        # Check content for wiki-style links
        if grep -q "\[\[$TARGET_BASENAME\]\]" "$file" 2>/dev/null; then
            if [[ ! " ${REFERENCES[@]} " =~ " ${file} " ]]; then
                REFERENCES+=("$file")
            fi
        fi
    fi
done < <(find "$WORKSPACE_ROOT" -name "*.md" -type f -print0)

# Display results
if [ ${#REFERENCES[@]} -eq 0 ]; then
    echo -e "${YELLOW}⚠ No dependencies found${NC}"
    echo "This document is not referenced by any other documents."
    echo ""
    echo "Impact: This document can be modified or deleted without affecting other documents."
else
    echo -e "${BLUE}Found ${#REFERENCES[@]} document(s) that depend on this file:${NC}"
    echo ""
    
    for ref in "${REFERENCES[@]}"; do
        echo -e "${GREEN}→${NC} $ref"
        
        # Show context of the reference
        if grep -n "$TARGET_BASENAME" "$ref" > /dev/null 2>&1; then
            grep -n "$TARGET_BASENAME" "$ref" | head -3 | while IFS=: read -r line_num line_content; do
                echo "  Line $line_num: ${line_content:0:80}"
            done
        fi
        echo ""
    done
    
    echo "========================================="
    echo -e "${YELLOW}Impact Assessment:${NC}"
    echo "- ${#REFERENCES[@]} document(s) reference this file"
    echo "- Modifying this file may affect these documents"
    echo "- Deleting this file will create broken links"
    echo "- Consider updating dependent documents after changes"
fi

echo ""
echo "========================================="
echo "Dependency check complete"
echo "========================================="
