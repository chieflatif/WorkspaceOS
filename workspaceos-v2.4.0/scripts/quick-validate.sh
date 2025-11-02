#!/bin/bash
# quick-validate.sh - Lightning-fast critical checks only
# Version: 1.1.0
# Created: 2025-10-10
# Updated: 2025-10-21
#
# Purpose: Validate document after creation
# Checks: 1) File location, 2) Frontmatter completeness, 3) Naming conventions
# Use: After every content creation/edit - ./scripts/quick-validate.sh path/to/file.md
# Time: <2 seconds

set -euo pipefail

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

FILE="${1:-.}"
WORKSPACE_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

echo "⚡ Quick Validation: $FILE"

ERRORS=0

# ============================================================================
# CHECK 0: File Location Validation
# ============================================================================

if [ -f "$FILE" ]; then
    # Convert file path to absolute path
    if [[ "$FILE" = /* ]]; then
        FILE_ABS="$FILE"
    else
        FILE_ABS="$(cd "$(dirname "$FILE")" && pwd)/$(basename "$FILE")"
    fi
    
    # Check if file is within workspace
    if [[ "$FILE_ABS" != "$WORKSPACE_ROOT"* ]]; then
        echo -e "${RED}✗ File is outside workspace${NC}"
        ((ERRORS++))
    else
        # Get relative path from workspace root
        RELATIVE_PATH="${FILE_ABS#$WORKSPACE_ROOT/}"
        BASENAME=$(basename "$FILE")
        
        # Reserved files that CAN be in root
        RESERVED_FILES=("README.md" "LICENSE" "SYSTEM-GUIDE.md" "install.sh")
        
        # Check if file is in root and NOT reserved
        if [[ "$RELATIVE_PATH" != *"/"* ]]; then
            is_reserved=false
            for reserved in "${RESERVED_FILES[@]}"; do
                if [[ "$BASENAME" == "$reserved" ]]; then
                    is_reserved=true
                    break
                fi
            done
            
            if [[ "$is_reserved" == false ]]; then
                echo -e "${RED}✗ File in root directory - must be organized${NC}"
                echo -e "${YELLOW}  Location: $RELATIVE_PATH${NC}"
                echo -e "${YELLOW}  Use file-organization decision tree to find correct location${NC}"
                ((ERRORS++))
            fi
        else
            # File is in a subfolder - validate it's in a proper location
            FIRST_DIR=$(echo "$RELATIVE_PATH" | cut -d/ -f1)
            
            VALID_TOP_DIRS=(
                "docs" "knowledge" "projects" "templates" "scripts" "logs"
                "workflows" "assets" "personal-context" "enhancements"
                "tests" "dist" "document-intake" "knowledge-intake"
                "knowledge-new" "clients" ".cursor" ".archive" ".backups"
            )
            
            is_valid=false
            for valid_dir in "${VALID_TOP_DIRS[@]}"; do
                if [[ "$FIRST_DIR" == "$valid_dir" ]]; then
                    is_valid=true
                    break
                fi
            done
            
            if [[ "$is_valid" == false ]]; then
                echo -e "${RED}✗ File in unexpected location${NC}"
                echo -e "${YELLOW}  Location: $RELATIVE_PATH${NC}"
                echo -e "${YELLOW}  Valid top-level: docs/, knowledge/, projects/, templates/, etc${NC}"
                ((ERRORS++))
            fi
        fi
    fi
fi

# ============================================================================
# CHECK 1: Filename validation (check for bad naming)
# ============================================================================

if [ -f "$FILE" ]; then
    BASENAME=$(basename "$FILE")
    
    if [[ "$BASENAME" =~ FINAL|final- ]]; then
        echo -e "${RED}✗ Filename contains 'FINAL' - use version numbers (e.g., -v1.0.0)${NC}"
        ((ERRORS++))
    fi
    
    if [[ "$BASENAME" =~ COMPLETE|complete- ]]; then
        echo -e "${RED}✗ Filename contains 'COMPLETE' - use version numbers${NC}"
        ((ERRORS++))
    fi
    
    if [[ "$BASENAME" =~ DEFINITIVE|ULTIMATE ]]; then
        echo -e "${RED}✗ Filename contains 'DEFINITIVE/ULTIMATE' - use version numbers${NC}"
        ((ERRORS++))
    fi
fi

# ============================================================================
# CHECK 2: Frontmatter exists?
# ============================================================================

if [ -f "$FILE" ]; then
    if ! head -n 1 "$FILE" | grep -q "^---$"; then
        echo -e "${RED}✗ No frontmatter${NC}"
        ((ERRORS++))
    else
        # CHECK 3: Has required fields? (type, status, created, updated, tags, relations, summary)
        if ! grep -q "^type:" "$FILE"; then
            echo -e "${RED}✗ Missing: type${NC}"
            ((ERRORS++))
        fi
        if ! grep -q "^status:" "$FILE"; then
            echo -e "${RED}✗ Missing: status${NC}"
            ((ERRORS++))
        fi
        if ! grep -q "^created:" "$FILE"; then
            echo -e "${RED}✗ Missing: created${NC}"
            ((ERRORS++))
        fi
        if ! grep -q "^updated:" "$FILE"; then
            echo -e "${RED}✗ Missing: updated${NC}"
            ((ERRORS++))
        fi
        if ! grep -q "^tags:" "$FILE"; then
            echo -e "${RED}✗ Missing: tags${NC}"
            ((ERRORS++))
        fi
        if ! grep -q "^relations:" "$FILE"; then
            echo -e "${RED}✗ Missing: relations (knowledge graph)${NC}"
            ((ERRORS++))
        fi
        if ! grep -q "^summary:" "$FILE"; then
            echo -e "${RED}✗ Missing: summary${NC}"
            ((ERRORS++))
        fi
        
        # CHECK 4: Check timestamp format (must have HH:MM)
        CREATED_LINE=$(grep "^created:" "$FILE" | head -1)
        if [ -n "$CREATED_LINE" ]; then
            if ! echo "$CREATED_LINE" | grep -q "[0-9]\{2\}:[0-9]\{2\}"; then
                echo -e "${RED}✗ created missing HH:MM (use YYYY-MM-DD HH:MM)${NC}"
                ((ERRORS++))
            fi
        fi
        
        UPDATED_LINE=$(grep "^updated:" "$FILE" | head -1)
        if [ -n "$UPDATED_LINE" ]; then
            if ! echo "$UPDATED_LINE" | grep -q "[0-9]\{2\}:[0-9]\{2\}"; then
                echo -e "${RED}✗ updated missing HH:MM (use YYYY-MM-DD HH:MM)${NC}"
                ((ERRORS++))
            fi
        fi
    fi
fi

# ============================================================================
# RESULTS
# ============================================================================

if [ $ERRORS -eq 0 ]; then
    echo -e "${GREEN}✓ Pass - Document ready${NC}"
    echo -e "${GREEN}  ✓ Location: Correct${NC}"
    echo -e "${GREEN}  ✓ Frontmatter: Complete${NC}"
    echo -e "${GREEN}  ✓ Naming: Valid${NC}"
    exit 0
else
    echo -e "${RED}✗ $ERRORS validation errors${NC}"
    exit 1
fi
