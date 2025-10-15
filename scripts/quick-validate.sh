#!/bin/bash
# quick-validate.sh - Lightning-fast critical checks only
# Version: 1.0.0
# Created: 2025-10-10
#
# Purpose: Run ONLY the most critical validations
# Use: After every content creation/edit
# Time: <2 seconds

set -euo pipefail

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

FILE="${1:-.}"

echo "⚡ Quick Validation"

ERRORS=0

# 1. Frontmatter exists?
if [ -f "$FILE" ]; then
    if ! head -n 1 "$FILE" | grep -q "^---$"; then
        echo -e "${RED}✗ No frontmatter${NC}"
        ((ERRORS++))
    else
        # 2. Has required fields? (type, status, created, updated, tags)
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
    fi
fi

if [ $ERRORS -eq 0 ]; then
    echo -e "${GREEN}✓ Pass${NC}"
    exit 0
else
    echo -e "${RED}✗ $ERRORS critical errors${NC}"
    exit 1
fi

