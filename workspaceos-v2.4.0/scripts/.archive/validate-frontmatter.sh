#!/bin/bash
#
# validate-frontmatter.sh - Validate frontmatter in markdown documents
# Version: 1.0.0
# Created: 2025-01-08
#
# This script validates that all markdown files have proper frontmatter with:
# - Required fields (type, status, created, updated, tags)
# - Valid YAML syntax
# - Correct date formats (YYYY-MM-DD)
# - Valid field values
#

set -euo pipefail

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

# Get directory to check (default to current directory)
CHECK_DIR="${1:-.}"

if [ ! -d "$CHECK_DIR" ]; then
    echo -e "${RED}Error: Directory not found: $CHECK_DIR${NC}"
    exit 1
fi

echo "Validating frontmatter in: $CHECK_DIR"
echo ""

# Counters
TOTAL_FILES=0
VALID_FILES=0
INVALID_FILES=0

# Required fields
REQUIRED_FIELDS=("type" "status" "created" "updated" "tags")

# Valid values for status field
VALID_STATUS=("draft" "in_progress" "review" "approved" "archived" "deprecated")

# Function to check if file has frontmatter
has_frontmatter() {
    local file="$1"
    head -n 1 "$file" | grep -q "^---$"
}

# Function to extract frontmatter
extract_frontmatter() {
    local file="$1"
    sed -n '/^---$/,/^---$/p' "$file" | sed '1d;$d'
}

# Function to check if field exists in frontmatter
field_exists() {
    local frontmatter="$1"
    local field="$2"
    echo "$frontmatter" | grep -q "^${field}:"
}

# Function to get field value
get_field_value() {
    local frontmatter="$1"
    local field="$2"
    echo "$frontmatter" | grep "^${field}:" | sed "s/^${field}:[[:space:]]*//" | tr -d '"'
}

# Function to validate date format (YYYY-MM-DD)
validate_date() {
    local date="$1"
    if [[ $date =~ ^[0-9]{4}-[0-9]{2}-[0-9]{2}$ ]]; then
        return 0
    else
        return 1
    fi
}

# Function to validate status value
validate_status() {
    local status="$1"
    for valid in "${VALID_STATUS[@]}"; do
        if [ "$status" = "$valid" ]; then
            return 0
        fi
    done
    return 1
}

# Process all markdown files
while IFS= read -r file; do
    # Skip certain directories
    if [[ "$file" =~ \.archive/ ]] || [[ "$file" =~ node_modules/ ]] || [[ "$file" =~ \.git/ ]]; then
        continue
    fi
    
    TOTAL_FILES=$((TOTAL_FILES + 1))
    ERRORS=()
    
    # Check if file has frontmatter
    if ! has_frontmatter "$file"; then
        ERRORS+=("Missing frontmatter")
    else
        # Extract frontmatter
        FRONTMATTER=$(extract_frontmatter "$file")
        
        # Check required fields
        for field in "${REQUIRED_FIELDS[@]}"; do
            if ! field_exists "$FRONTMATTER" "$field"; then
                ERRORS+=("Missing required field: $field")
            fi
        done
        
        # Validate date fields if they exist
        if field_exists "$FRONTMATTER" "created"; then
            created=$(get_field_value "$FRONTMATTER" "created")
            if ! validate_date "$created"; then
                ERRORS+=("Invalid date format for 'created': $created (should be YYYY-MM-DD)")
            fi
        fi
        
        if field_exists "$FRONTMATTER" "updated"; then
            updated=$(get_field_value "$FRONTMATTER" "updated")
            if ! validate_date "$updated"; then
                ERRORS+=("Invalid date format for 'updated': $updated (should be YYYY-MM-DD)")
            fi
        fi
        
        # Validate status field if it exists
        if field_exists "$FRONTMATTER" "status"; then
            status=$(get_field_value "$FRONTMATTER" "status")
            if ! validate_status "$status"; then
                ERRORS+=("Invalid status value: $status (valid: ${VALID_STATUS[*]})")
            fi
        fi
        
        # Check for tags field (should have at least one tag)
        if field_exists "$FRONTMATTER" "tags"; then
            tags=$(get_field_value "$FRONTMATTER" "tags")
            if [ -z "$tags" ] || [ "$tags" = "[]" ]; then
                ERRORS+=("Tags field is empty (should have at least one tag)")
            fi
        fi
    fi
    
    # Report results for this file
    if [ ${#ERRORS[@]} -eq 0 ]; then
        echo -e "${GREEN}✓${NC} $file"
        VALID_FILES=$((VALID_FILES + 1))
    else
        echo -e "${RED}✗${NC} $file"
        for error in "${ERRORS[@]}"; do
            echo "    - $error"
        done
        INVALID_FILES=$((INVALID_FILES + 1))
    fi
    
done < <(find "$CHECK_DIR" -name "*.md" -type f)

# Summary
echo ""
echo "========================================="
echo "Frontmatter Validation Complete"
echo "========================================="
echo ""
echo "Total files checked: $TOTAL_FILES"
echo -e "${GREEN}Valid: $VALID_FILES${NC}"
if [ $INVALID_FILES -gt 0 ]; then
    echo -e "${RED}Invalid: $INVALID_FILES${NC}"
    echo ""
    echo "Please fix frontmatter errors before proceeding"
    exit 1
else
    echo -e "${GREEN}All files have valid frontmatter!${NC}"
fi
echo ""

exit 0
