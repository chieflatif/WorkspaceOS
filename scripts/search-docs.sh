#!/bin/bash
# search-docs.sh - Search documents with relevance ranking
# Version: 1.0.0
# Created: 2025-01-09

set -euo pipefail

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m'

# Configuration
WORKSPACE_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
MAX_RESULTS=50
CONTEXT_LINES=2

# Usage
usage() {
    cat << EOF
Usage: $0 [OPTIONS] <search-term>

Search all markdown documents with relevance ranking.

OPTIONS:
    -t, --tag TAG          Filter by tag
    -s, --status STATUS    Filter by status
    -type TYPE            Filter by type
    -h, --help            Show this help

EXAMPLES:
    $0 "validation"                    # Search for "validation"
    $0 -t linkedin "content strategy"  # Search in linkedin-tagged docs
    $0 --status active "protocol"      # Search in active documents
    $0 --type protocol "frontmatter"   # Search in protocol documents

RELEVANCE RANKING:
    1. Title matches (highest)
    2. Tag matches
    3. Summary matches
    4. Content matches (lowest)

EOF
    exit 0
}

# Parse arguments
FILTER_TAG=""
FILTER_STATUS=""
FILTER_TYPE=""
SEARCH_TERM=""

while [[ $# -gt 0 ]]; do
    case $1 in
        -t|--tag)
            FILTER_TAG="$2"
            shift 2
            ;;
        -s|--status)
            FILTER_STATUS="$2"
            shift 2
            ;;
        --type)
            FILTER_TYPE="$2"
            shift 2
            ;;
        -h|--help)
            usage
            ;;
        *)
            SEARCH_TERM="$1"
            shift
            ;;
    esac
done

# Check if search term provided
if [ -z "$SEARCH_TERM" ]; then
    echo -e "${RED}Error: No search term provided${NC}"
    echo "Usage: $0 [OPTIONS] <search-term>"
    echo "Run '$0 --help' for more information"
    exit 1
fi

# Check if ripgrep is available
if ! command -v rg &> /dev/null; then
    echo -e "${YELLOW}Warning: ripgrep not found, using grep (slower)${NC}"
    USE_GREP=true
else
    USE_GREP=false
fi

echo "========================================="
echo "Document Search"
echo "========================================="
echo "Search term: \"$SEARCH_TERM\""
[ -n "$FILTER_TAG" ] && echo "Filter tag: $FILTER_TAG"
[ -n "$FILTER_STATUS" ] && echo "Filter status: $FILTER_STATUS"
[ -n "$FILTER_TYPE" ] && echo "Filter type: $FILTER_TYPE"
echo ""

# Results arrays
declare -A TITLE_MATCHES
declare -A TAG_MATCHES
declare -A SUMMARY_MATCHES
declare -A CONTENT_MATCHES

# Search function
search_documents() {
    local search_term="$1"
    
    # Find all markdown files
    while IFS= read -r file; do
        # Skip certain directories
        if [[ "$file" =~ \.archive/ ]] || [[ "$file" =~ node_modules/ ]] || [[ "$file" =~ \.git/ ]]; then
            continue
        fi
        
        # Extract frontmatter
        if ! head -n 1 "$file" | grep -q "^---$"; then
            continue
        fi
        
        FRONTMATTER=$(sed -n '/^---$/,/^---$/p' "$file" | sed '1d;$d')
        
        # Apply filters
        if [ -n "$FILTER_TAG" ]; then
            if ! echo "$FRONTMATTER" | grep -q "tags:.*$FILTER_TAG"; then
                continue
            fi
        fi
        
        if [ -n "$FILTER_STATUS" ]; then
            if ! echo "$FRONTMATTER" | grep -q "status:.*$FILTER_STATUS"; then
                continue
            fi
        fi
        
        if [ -n "$FILTER_TYPE" ]; then
            if ! echo "$FRONTMATTER" | grep -q "type:.*$FILTER_TYPE"; then
                continue
            fi
        fi
        
        # Extract fields
        TITLE=$(echo "$FRONTMATTER" | grep "^title:" | sed 's/title: *//' | tr -d '"')
        if [ -z "$TITLE" ]; then
            # Try to get title from first H1
            TITLE=$(grep "^# " "$file" | head -1 | sed 's/^# *//')
        fi
        TAGS=$(echo "$FRONTMATTER" | grep "^tags:" | sed 's/tags: *//')
        SUMMARY=$(echo "$FRONTMATTER" | grep "^summary:" | sed 's/summary: *//' | tr -d '"')
        
        # Check for matches
        RELEVANCE=0
        MATCH_TYPE=""
        
        # Title match (highest relevance)
        if echo "$TITLE" | grep -qi "$search_term"; then
            RELEVANCE=4
            MATCH_TYPE="title"
            TITLE_MATCHES["$file"]="$TITLE"
        # Tag match
        elif echo "$TAGS" | grep -qi "$search_term"; then
            RELEVANCE=3
            MATCH_TYPE="tag"
            TAG_MATCHES["$file"]="$TAGS"
        # Summary match
        elif echo "$SUMMARY" | grep -qi "$search_term"; then
            RELEVANCE=2
            MATCH_TYPE="summary"
            SUMMARY_MATCHES["$file"]="$SUMMARY"
        # Content match (lowest relevance)
        elif grep -qi "$search_term" "$file"; then
            RELEVANCE=1
            MATCH_TYPE="content"
            # Get context
            CONTEXT=$(grep -i -C $CONTEXT_LINES "$search_term" "$file" | head -5)
            CONTENT_MATCHES["$file"]="$CONTEXT"
        fi
        
    done < <(find "$WORKSPACE_ROOT" -name "*.md" -type f)
}

# Perform search
echo "Searching..."
START_TIME=$(date +%s)
search_documents "$SEARCH_TERM"
END_TIME=$(date +%s)
SEARCH_TIME=$((END_TIME - START_TIME))

# Count results
TOTAL_RESULTS=$((${#TITLE_MATCHES[@]} + ${#TAG_MATCHES[@]} + ${#SUMMARY_MATCHES[@]} + ${#CONTENT_MATCHES[@]}))

echo ""
echo "========================================="
echo "Search Results"
echo "========================================="
echo "Found: $TOTAL_RESULTS matches in ${SEARCH_TIME}s"
echo ""

# Display results by relevance
if [ ${#TITLE_MATCHES[@]} -gt 0 ]; then
    echo -e "${GREEN}━━━ Title Matches (${#TITLE_MATCHES[@]}) ━━━${NC}"
    echo ""
    for file in "${!TITLE_MATCHES[@]}"; do
        echo -e "${CYAN}📄 $file${NC}"
        echo -e "   ${YELLOW}Title:${NC} ${TITLE_MATCHES[$file]}"
        echo ""
    done
fi

if [ ${#TAG_MATCHES[@]} -gt 0 ]; then
    echo -e "${GREEN}━━━ Tag Matches (${#TAG_MATCHES[@]}) ━━━${NC}"
    echo ""
    for file in "${!TAG_MATCHES[@]}"; do
        echo -e "${CYAN}📄 $file${NC}"
        echo -e "   ${YELLOW}Tags:${NC} ${TAG_MATCHES[$file]}"
        echo ""
    done
fi

if [ ${#SUMMARY_MATCHES[@]} -gt 0 ]; then
    echo -e "${GREEN}━━━ Summary Matches (${#SUMMARY_MATCHES[@]}) ━━━${NC}"
    echo ""
    for file in "${!SUMMARY_MATCHES[@]}"; do
        echo -e "${CYAN}📄 $file${NC}"
        echo -e "   ${YELLOW}Summary:${NC} ${SUMMARY_MATCHES[$file]}"
        echo ""
    done
fi

if [ ${#CONTENT_MATCHES[@]} -gt 0 ]; then
    echo -e "${GREEN}━━━ Content Matches (${#CONTENT_MATCHES[@]}) ━━━${NC}"
    echo ""
    for file in "${!CONTENT_MATCHES[@]}"; do
        echo -e "${CYAN}📄 $file${NC}"
        echo -e "${YELLOW}Context:${NC}"
        echo "${CONTENT_MATCHES[$file]}" | sed 's/^/   /'
        echo ""
    done
fi

if [ $TOTAL_RESULTS -eq 0 ]; then
    echo -e "${YELLOW}No matches found for \"$SEARCH_TERM\"${NC}"
    echo ""
    echo "Try:"
    echo "  - Different search terms"
    echo "  - Removing filters"
    echo "  - Checking spelling"
fi

echo "========================================="
echo "Search complete"
echo "========================================="

exit 0
