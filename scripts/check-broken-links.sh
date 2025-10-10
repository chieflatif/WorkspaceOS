#!/bin/bash
#
# check-broken-links.sh - Check for broken internal links in markdown files
# Version: 1.0.0
# Created: 2025-01-08
#
# This script:
# - Scans all markdown files
# - Extracts internal links from frontmatter (related field)
# - Extracts internal links from content ([text](path))
# - Verifies target files exist
# - Reports broken links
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

echo "Checking for broken links in: $CHECK_DIR"
echo ""

# Counters
TOTAL_FILES=0
FILES_WITH_BROKEN_LINKS=0
TOTAL_BROKEN_LINKS=0

# Function to check if link target exists
check_link() {
    local source_file="$1"
    local link="$2"
    local source_dir=$(dirname "$source_file")
    
    # Skip external links (http://, https://, mailto:, etc.)
    if [[ "$link" =~ ^https?:// ]] || [[ "$link" =~ ^mailto: ]] || [[ "$link" =~ ^#  ]]; then
        return 0
    fi
    
    # Handle absolute paths from project root
    if [[ "$link" =~ ^/ ]]; then
        local target="$CHECK_DIR$link"
    else
        # Handle relative paths
        local target="$source_dir/$link"
    fi
    
    # Normalize path (remove ./ and ../)
    target=$(cd "$(dirname "$target")" 2>/dev/null && pwd)/$(basename "$target") 2>/dev/null || echo "$target"
    
    # Check if target exists
    if [ -f "$target" ] || [ -d "$target" ]; then
        return 0
    else
        return 1
    fi
}

# Process all markdown files
while IFS= read -r file; do
    # Skip certain directories
    if [[ "$file" =~ \.archive/ ]] || [[ "$file" =~ node_modules/ ]] || [[ "$file" =~ \.git/ ]]; then
        continue
    fi
    
    TOTAL_FILES=$((TOTAL_FILES + 1))
    BROKEN_LINKS=()
    
    # Extract links from frontmatter (related field)
    if head -n 1 "$file" | grep -q "^---$"; then
        FRONTMATTER=$(sed -n '/^---$/,/^---$/p' "$file" | sed '1d;$d')
        
        # Look for related field
        if echo "$FRONTMATTER" | grep -q "^related:"; then
            # Extract links from related field (handles both list and inline formats)
            RELATED_LINKS=$(echo "$FRONTMATTER" | sed -n '/^related:/,/^[a-z]/p' | grep -E '^\s*-\s*' | sed 's/^\s*-\s*//' | tr -d ' "')
            
            while IFS= read -r link; do
                if [ -n "$link" ]; then
                    if ! check_link "$file" "$link"; then
                        BROKEN_LINKS+=("$link (from frontmatter)")
                        TOTAL_BROKEN_LINKS=$((TOTAL_BROKEN_LINKS + 1))
                    fi
                fi
            done <<< "$RELATED_LINKS"
        fi
    fi
    
    # Extract markdown links from content [text](path)
    CONTENT_LINKS=$(grep -oE '\[([^\]]+)\]\(([^)]+)\)' "$file" | sed 's/.*(\(.*\))/\1/' || true)
    
    while IFS= read -r link; do
        if [ -n "$link" ]; then
            if ! check_link "$file" "$link"; then
                BROKEN_LINKS+=("$link (from content)")
                TOTAL_BROKEN_LINKS=$((TOTAL_BROKEN_LINKS + 1))
            fi
        fi
    done <<< "$CONTENT_LINKS"
    
    # Report results for this file
    if [ ${#BROKEN_LINKS[@]} -eq 0 ]; then
        echo -e "${GREEN}✓${NC} $file"
    else
        echo -e "${RED}✗${NC} $file"
        for link in "${BROKEN_LINKS[@]}"; do
            echo "    → $link"
        done
        FILES_WITH_BROKEN_LINKS=$((FILES_WITH_BROKEN_LINKS + 1))
    fi
    
done < <(find "$CHECK_DIR" -name "*.md" -type f)

# Summary
echo ""
echo "========================================="
echo "Broken Link Check Complete"
echo "========================================="
echo ""
echo "Total files checked: $TOTAL_FILES"
echo "Files with broken links: $FILES_WITH_BROKEN_LINKS"
echo "Total broken links: $TOTAL_BROKEN_LINKS"
echo ""

if [ $TOTAL_BROKEN_LINKS -gt 0 ]; then
    echo -e "${RED}Found broken links. Please fix them.${NC}"
    exit 1
else
    echo -e "${GREEN}No broken links found!${NC}"
fi
echo ""

exit 0
