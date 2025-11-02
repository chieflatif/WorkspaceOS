#!/bin/bash
# post-modification-validation.sh - Validate after document modification
# Version: 1.0.0
# Created: 2025-01-09

set -euo pipefail

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo "========================================="
echo "Post-Modification Validation"
echo "========================================="
echo ""

# Check if file argument provided
if [ -z "${1:-}" ]; then
    echo -e "${RED}✗${NC} Error: Please specify a file to validate"
    echo "Usage: $0 <path/to/file.md>"
    exit 1
fi

FILE="$1"

if [ ! -f "$FILE" ]; then
    echo -e "${RED}✗${NC} Error: File not found: $FILE"
    exit 1
fi

echo "Validating: $FILE"
echo ""

# Track validation results
ERRORS=0
WARNINGS=0
UPDATED_TIMESTAMP=false

# 1. Update timestamp in frontmatter
echo "[1/6] Updating timestamp..."
CURRENT_TIMESTAMP=$(date +"%Y-%m-%d %H:%M")

if grep -q "^updated:" "$FILE"; then
    # Update existing timestamp
    sed -i.bak "s/^updated:.*/updated: $CURRENT_TIMESTAMP/" "$FILE"
    rm -f "${FILE}.bak"
    echo -e "${GREEN}✓${NC} Timestamp updated to $CURRENT_TIMESTAMP"
    UPDATED_TIMESTAMP=true
else
    echo -e "${YELLOW}⚠${NC} No 'updated' field in frontmatter"
    echo "    Consider adding: updated: $CURRENT_TIMESTAMP"
    ((WARNINGS++))
fi

# 2. Validate frontmatter
echo "[2/6] Validating frontmatter..."
if ./scripts/validate-frontmatter.sh "$FILE" > /dev/null 2>&1; then
    echo -e "${GREEN}✓${NC} Frontmatter valid"
else
    echo -e "${RED}✗${NC} Frontmatter validation failed"
    ./scripts/validate-frontmatter.sh "$FILE"
    ((ERRORS++))
fi

# 3. Check for broken links
echo "[3/6] Checking for broken links..."
if ./scripts/check-broken-links.sh "$FILE" > /dev/null 2>&1; then
    echo -e "${GREEN}✓${NC} No broken links"
else
    echo -e "${YELLOW}⚠${NC} Broken links found"
    ./scripts/check-broken-links.sh "$FILE"
    ((WARNINGS++))
fi

# 4. Check timestamp logic
echo "[4/6] Validating timestamp logic..."
CREATED=$(grep "^created:" "$FILE" | sed 's/created: //')
UPDATED=$(grep "^updated:" "$FILE" | sed 's/updated: //')

if [ -n "$CREATED" ] && [ -n "$UPDATED" ]; then
    if [[ "$CREATED" > "$UPDATED" ]]; then
        echo -e "${RED}✗${NC} Created timestamp ($CREATED) is after updated timestamp ($UPDATED)"
        ((ERRORS++))
    else
        echo -e "${GREEN}✓${NC} Timestamp logic valid"
    fi
else
    echo -e "${YELLOW}⚠${NC} Missing created or updated timestamp"
    ((WARNINGS++))
fi

# 5. Check if document graph needs rebuild
echo "[5/6] Checking if graph rebuild needed..."
if grep -q "related:" "$FILE" || grep -q "depends-on:" "$FILE" || grep -q "\[\[.*\]\]" "$FILE"; then
    echo -e "${YELLOW}⚠${NC} Document has cross-references"
    echo "    Consider running: ./scripts/rebuild-document-graph.sh"
    ((WARNINGS++))
else
    echo -e "${GREEN}✓${NC} No cross-references detected"
fi

# 6. Backup if critical
echo "[6/6] Checking if backup needed..."
if grep -q "^status:.*CRITICAL" "$FILE"; then
    echo -e "${YELLOW}⚠${NC} Document is CRITICAL - creating backup..."
    ./scripts/backup-critical-docs.sh file "$FILE"
else
    echo -e "${GREEN}✓${NC} Document is not critical"
fi

# Summary
echo ""
echo "========================================="
echo "Validation Summary"
echo "========================================="
echo "File: $FILE"
echo -e "Errors: ${RED}$ERRORS${NC}"
echo -e "Warnings: ${YELLOW}$WARNINGS${NC}"

if [ "$UPDATED_TIMESTAMP" = true ]; then
    echo -e "${GREEN}✓${NC} Timestamp updated"
fi

echo ""

if [ "$ERRORS" -eq 0 ] && [ "$WARNINGS" -eq 0 ]; then
    echo -e "${GREEN}✓${NC} All validations passed!"
    exit 0
elif [ "$ERRORS" -eq 0 ]; then
    echo -e "${YELLOW}⚠${NC} Validation passed with warnings"
    exit 0
else
    echo -e "${RED}✗${NC} Validation failed"
    exit 1
fi
