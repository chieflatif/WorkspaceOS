#!/bin/bash
# validate-timestamps.sh - Validate timestamp formats and logic
# Version: 1.0.0
# Created: 2025-01-09

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WORKSPACE_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo "========================================="
echo "Timestamp Validation"
echo "========================================="
echo ""

ERRORS=0
WARNINGS=0

# Function to validate date format
validate_date_format() {
    local date="$1"
    if [[ ! "$date" =~ ^[0-9]{4}-[0-9]{2}-[0-9]{2}$ ]]; then
        return 1
    fi
    
    # Check if date is valid
    if date -j -f "%Y-%m-%d" "$date" > /dev/null 2>&1; then
        return 0
    else
        return 1
    fi
}

# Function to compare dates
date_is_before_or_equal() {
    local date1="$1"
    local date2="$2"
    
    local timestamp1=$(date -j -f "%Y-%m-%d" "$date1" "+%s" 2>/dev/null || echo "0")
    local timestamp2=$(date -j -f "%Y-%m-%d" "$date2" "+%s" 2>/dev/null || echo "0")
    
    [ "$timestamp1" -le "$timestamp2" ]
}

# Find all markdown files
while IFS= read -r -d '' file; do
    # Extract frontmatter
    if ! grep -q "^---$" "$file" 2>/dev/null; then
        continue
    fi
    
    # Extract dates from frontmatter
    CREATED=$(sed -n '/^---$/,/^---$/p' "$file" | grep "^created:" | sed 's/created: *//' | tr -d ' ')
    UPDATED=$(sed -n '/^---$/,/^---$/p' "$file" | grep "^updated:" | sed 's/updated: *//' | tr -d ' ')
    
    if [ -z "$CREATED" ] && [ -z "$UPDATED" ]; then
        continue
    fi
    
    FILE_HAS_ERROR=false
    
    # Validate created date format
    if [ -n "$CREATED" ]; then
        if ! validate_date_format "$CREATED"; then
            echo -e "${RED}✗ $file${NC}"
            echo "  Invalid 'created' date format: $CREATED"
            echo "  Expected: YYYY-MM-DD"
            FILE_HAS_ERROR=true
            ((ERRORS++))
        fi
    fi
    
    # Validate updated date format
    if [ -n "$UPDATED" ]; then
        if ! validate_date_format "$UPDATED"; then
            echo -e "${RED}✗ $file${NC}"
            echo "  Invalid 'updated' date format: $UPDATED"
            echo "  Expected: YYYY-MM-DD"
            FILE_HAS_ERROR=true
            ((ERRORS++))
        fi
    fi
    
    # Check logical progression: created <= updated
    if [ -n "$CREATED" ] && [ -n "$UPDATED" ]; then
        if validate_date_format "$CREATED" && validate_date_format "$UPDATED"; then
            if ! date_is_before_or_equal "$CREATED" "$UPDATED"; then
                echo -e "${RED}✗ $file${NC}"
                echo "  'created' date ($CREATED) is after 'updated' date ($UPDATED)"
                echo "  Logic error: created must be <= updated"
                FILE_HAS_ERROR=true
                ((ERRORS++))
            fi
        fi
    fi
    
    # Check if updated date is in the future
    if [ -n "$UPDATED" ]; then
        if validate_date_format "$UPDATED"; then
            TODAY=$(date "+%Y-%m-%d")
            if ! date_is_before_or_equal "$UPDATED" "$TODAY"; then
                echo -e "${YELLOW}⚠ $file${NC}"
                echo "  'updated' date ($UPDATED) is in the future"
                echo "  Warning: Date should not be in the future"
                ((WARNINGS++))
            fi
        fi
    fi
    
done < <(find "$WORKSPACE_ROOT" -name "*.md" -type f -print0)

echo ""
echo "========================================="
echo "Validation Summary"
echo "========================================="
echo -e "Errors: ${RED}$ERRORS${NC}"
echo -e "Warnings: ${YELLOW}$WARNINGS${NC}"
echo ""

if [ $ERRORS -eq 0 ] && [ $WARNINGS -eq 0 ]; then
    echo -e "${GREEN}✓ All timestamps are valid${NC}"
    exit 0
elif [ $ERRORS -eq 0 ]; then
    echo -e "${YELLOW}⚠ Validation passed with warnings${NC}"
    exit 0
else
    echo -e "${RED}✗ Validation failed${NC}"
    exit 1
fi
