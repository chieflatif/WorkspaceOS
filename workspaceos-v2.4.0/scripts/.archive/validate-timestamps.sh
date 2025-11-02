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

# Function to validate date/timestamp format
# Accepts: YYYY-MM-DD or YYYY-MM-DD HH:MM
validate_date_format() {
    local datetime="$1"
    
    # Check for timestamp format (YYYY-MM-DD HH:MM)
    if [[ "$datetime" =~ ^[0-9]{4}-[0-9]{2}-[0-9]{2}\ [0-9]{2}:[0-9]{2}$ ]]; then
        # Validate timestamp
        if date -j -f "%Y-%m-%d %H:%M" "$datetime" > /dev/null 2>&1; then
            return 0
        else
            return 1
        fi
    # Check for date-only format (YYYY-MM-DD) - backward compatibility
    elif [[ "$datetime" =~ ^[0-9]{4}-[0-9]{2}-[0-9]{2}$ ]]; then
        # Validate date
        if date -j -f "%Y-%m-%d" "$datetime" > /dev/null 2>&1; then
            return 0
        else
            return 1
        fi
    else
        return 1
    fi
}

# Function to compare dates/timestamps
date_is_before_or_equal() {
    local datetime1="$1"
    local datetime2="$2"
    
    local timestamp1
    local timestamp2
    
    # Parse datetime1
    if [[ "$datetime1" =~ ^[0-9]{4}-[0-9]{2}-[0-9]{2}\ [0-9]{2}:[0-9]{2}$ ]]; then
        timestamp1=$(date -j -f "%Y-%m-%d %H:%M" "$datetime1" "+%s" 2>/dev/null || echo "0")
    else
        timestamp1=$(date -j -f "%Y-%m-%d" "$datetime1" "+%s" 2>/dev/null || echo "0")
    fi
    
    # Parse datetime2
    if [[ "$datetime2" =~ ^[0-9]{4}-[0-9]{2}-[0-9]{2}\ [0-9]{2}:[0-9]{2}$ ]]; then
        timestamp2=$(date -j -f "%Y-%m-%d %H:%M" "$datetime2" "+%s" 2>/dev/null || echo "0")
    else
        timestamp2=$(date -j -f "%Y-%m-%d" "$datetime2" "+%s" 2>/dev/null || echo "0")
    fi
    
    [ "$timestamp1" -le "$timestamp2" ]
}

# Find all markdown files
while IFS= read -r -d '' file; do
    # Extract frontmatter
    if ! grep -q "^---$" "$file" 2>/dev/null; then
        continue
    fi
    
    # Extract dates/timestamps from frontmatter (preserve spaces for timestamp format)
    CREATED=$(sed -n '/^---$/,/^---$/p' "$file" | grep "^created:" | sed 's/created: *//')
    UPDATED=$(sed -n '/^---$/,/^---$/p' "$file" | grep "^updated:" | sed 's/updated: *//')
    
    if [ -z "$CREATED" ] && [ -z "$UPDATED" ]; then
        continue
    fi
    
    FILE_HAS_ERROR=false
    
    # Validate created date/timestamp format
    if [ -n "$CREATED" ]; then
        if ! validate_date_format "$CREATED"; then
            echo -e "${RED}✗ $file${NC}"
            echo "  Invalid 'created' format: $CREATED"
            echo "  Expected: YYYY-MM-DD or YYYY-MM-DD HH:MM"
            FILE_HAS_ERROR=true
            ((ERRORS++))
        fi
    fi
    
    # Validate updated date/timestamp format
    if [ -n "$UPDATED" ]; then
        if ! validate_date_format "$UPDATED"; then
            echo -e "${RED}✗ $file${NC}"
            echo "  Invalid 'updated' format: $UPDATED"
            echo "  Expected: YYYY-MM-DD or YYYY-MM-DD HH:MM"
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
    
    # Check if updated timestamp is in the future
    if [ -n "$UPDATED" ]; then
        if validate_date_format "$UPDATED"; then
            NOW=$(date "+%Y-%m-%d %H:%M")
            if ! date_is_before_or_equal "$UPDATED" "$NOW"; then
                echo -e "${YELLOW}⚠ $file${NC}"
                echo "  'updated' timestamp ($UPDATED) is in the future"
                echo "  Warning: Timestamp should not be in the future"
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
