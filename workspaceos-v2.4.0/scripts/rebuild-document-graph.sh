#!/bin/bash
#
# rebuild-document-graph.sh - Build relationship graph of all documents
# Version: 1.0.0
# Created: 2025-01-08
#
# This script:
# - Scans all documents
# - Extracts cross-references
# - Builds relationship graph
# - Exports to JSON format
# - Generates statistics
#

set -euo pipefail

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

# Get directory to check
CHECK_DIR="${1:-.}"
OUTPUT_FILE="${2:-document-graph.json}"

if [ ! -d "$CHECK_DIR" ]; then
    echo -e "${RED}Error: Directory not found: $CHECK_DIR${NC}"
    exit 1
fi

echo "Building document graph for: $CHECK_DIR"
echo "Output file: $OUTPUT_FILE"
echo ""

# Counters
TOTAL_DOCS=0
TOTAL_RELATIONSHIPS=0

# Start JSON output
echo "{" > "$OUTPUT_FILE"
echo '  "generated": "'$(date -u +"%Y-%m-%dT%H:%M:%SZ")'",' >> "$OUTPUT_FILE"
echo '  "source_directory": "'"$CHECK_DIR"'",' >> "$OUTPUT_FILE"
echo '  "documents": [' >> "$OUTPUT_FILE"

FIRST_DOC=true

# Process all markdown files
while IFS= read -r file; do
    # Skip certain directories
    if [[ "$file" =~ \.archive/ ]] || [[ "$file" =~ node_modules/ ]] || [[ "$file" =~ \.git/ ]]; then
        continue
    fi
    
    TOTAL_DOCS=$((TOTAL_DOCS + 1))
    
    # Get relative path
    REL_PATH=${file#$CHECK_DIR/}
    
    # Extract metadata from frontmatter
    TYPE=""
    STATUS=""
    CREATED=""
    UPDATED=""
    TAGS=""
    
    if head -n 1 "$file" | grep -q "^---$"; then
        FRONTMATTER=$(sed -n '/^---$/,/^---$/p' "$file" | sed '1d;$d')
        
        TYPE=$(echo "$FRONTMATTER" | grep "^type:" | sed 's/^type:[[:space:]]*//' | tr -d '"' || echo "")
        STATUS=$(echo "$FRONTMATTER" | grep "^status:" | sed 's/^status:[[:space:]]*//' | tr -d '"' || echo "")
        # Preserve spaces in timestamps (YYYY-MM-DD HH:MM format)
        CREATED=$(echo "$FRONTMATTER" | grep "^created:" | sed 's/^created:[[:space:]]*//' | tr -d '"' || echo "")
        UPDATED=$(echo "$FRONTMATTER" | grep "^updated:" | sed 's/^updated:[[:space:]]*//' | tr -d '"' || echo "")
        TAGS=$(echo "$FRONTMATTER" | grep "^tags:" | sed 's/^tags:[[:space:]]*//' | tr -d '[]' || echo "")
    fi
    
    # Extract outgoing links
    OUTGOING_LINKS=()
    
    # From frontmatter (related field)
    if head -n 1 "$file" | grep -q "^---$"; then
        while IFS= read -r link; do
            if [ -n "$link" ]; then
                OUTGOING_LINKS+=("$link")
                TOTAL_RELATIONSHIPS=$((TOTAL_RELATIONSHIPS + 1))
            fi
        done < <(echo "$FRONTMATTER" | sed -n '/^related:/,/^[a-z]/p' | grep -E '^\s*-\s*' | sed 's/^\s*-\s*//' | tr -d ' "')
    fi
    
    # From markdown links in content
    while IFS= read -r link; do
        if [ -n "$link" ] && [[ ! "$link" =~ ^http ]] && [[ ! "$link" =~ ^mailto ]] && [[ ! "$link" =~ ^# ]]; then
            OUTGOING_LINKS+=("$link")
            TOTAL_RELATIONSHIPS=$((TOTAL_RELATIONSHIPS + 1))
        fi
    done < <(grep -oE '\[([^\]]+)\]\(([^)]+)\)' "$file" 2>/dev/null | sed 's/.*(\(.*\))/\1/' || true)
    
    # Add comma if not first document
    if [ "$FIRST_DOC" = false ]; then
        echo "    }," >> "$OUTPUT_FILE"
    fi
    FIRST_DOC=false
    
    # Write document entry to JSON
    echo "    {" >> "$OUTPUT_FILE"
    echo '      "path": "'"$REL_PATH"'",' >> "$OUTPUT_FILE"
    echo '      "type": "'"$TYPE"'",' >> "$OUTPUT_FILE"
    echo '      "status": "'"$STATUS"'",' >> "$OUTPUT_FILE"
    echo '      "created": "'"$CREATED"'",' >> "$OUTPUT_FILE"
    echo '      "updated": "'"$UPDATED"'",' >> "$OUTPUT_FILE"
    echo '      "tags": "'"$TAGS"'",' >> "$OUTPUT_FILE"
    echo '      "outgoing_links": [' >> "$OUTPUT_FILE"
    
    # Write outgoing links
    FIRST_LINK=true
    for link in "${OUTGOING_LINKS[@]}"; do
        if [ "$FIRST_LINK" = false ]; then
            echo "," >> "$OUTPUT_FILE"
        fi
        echo -n '        "'"$link"'"' >> "$OUTPUT_FILE"
        FIRST_LINK=false
    done
    
    echo "" >> "$OUTPUT_FILE"
    echo "      ]" >> "$OUTPUT_FILE"
    
    # Progress indicator
    if [ $((TOTAL_DOCS % 10)) -eq 0 ]; then
        echo -e "${BLUE}Processed $TOTAL_DOCS documents...${NC}"
    fi
    
done < <(find "$CHECK_DIR" -name "*.md" -type f)

# Close JSON
echo "    }" >> "$OUTPUT_FILE"
echo "  ]," >> "$OUTPUT_FILE"
echo '  "statistics": {' >> "$OUTPUT_FILE"
echo '    "total_documents": '"$TOTAL_DOCS"',' >> "$OUTPUT_FILE"
echo '    "total_relationships": '"$TOTAL_RELATIONSHIPS"',' >> "$OUTPUT_FILE"
echo '    "average_links_per_document": '$(echo "scale=2; $TOTAL_RELATIONSHIPS / $TOTAL_DOCS" | bc 2>/dev/null || echo "0")'' >> "$OUTPUT_FILE"
echo "  }" >> "$OUTPUT_FILE"
echo "}" >> "$OUTPUT_FILE"

# Summary
echo ""
echo "========================================="
echo "Document Graph Complete"
echo "========================================="
echo ""
echo "Total documents: $TOTAL_DOCS"
echo "Total relationships: $TOTAL_RELATIONSHIPS"
echo "Average links per document: $(echo "scale=2; $TOTAL_RELATIONSHIPS / $TOTAL_DOCS" | bc 2>/dev/null || echo "0")"
echo ""
echo -e "${GREEN}Graph exported to: $OUTPUT_FILE${NC}"
echo ""
echo "You can use this graph to:"
echo "- Visualize document relationships"
echo "- Find orphan documents"
echo "- Analyze document clusters"
echo "- Track document dependencies"
echo ""

exit 0
