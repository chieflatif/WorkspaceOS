#!/bin/bash
# post-creation-validation.sh - Validate after document creation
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

# Check if file argument provided
if [ $# -eq 0 ]; then
    echo -e "${RED}Error: No file specified${NC}"
    echo "Usage: $0 <file-path>"
    exit 1
fi

FILE="$1"

if [ ! -f "$FILE" ]; then
    echo -e "${RED}Error: File not found: $FILE${NC}"
    exit 1
fi

echo "========================================="
echo "Post-Creation Validation"
echo "========================================="
echo "File: $FILE"
echo ""

ERRORS=0

# 1. Validate frontmatter
echo "[1/4] Validating frontmatter..."
if "$SCRIPT_DIR/validate-frontmatter.sh" "$FILE" > /dev/null 2>&1; then
    echo -e "${GREEN}✓ Frontmatter valid${NC}"
else
    echo -e "${RED}✗ Frontmatter validation failed${NC}"
    "$SCRIPT_DIR/validate-frontmatter.sh" "$FILE"
    ((ERRORS++))
fi

# 2. Check for broken links
echo "[2/4] Checking for broken links..."
if "$SCRIPT_DIR/check-broken-links.sh" "$FILE" > /dev/null 2>&1; then
    echo -e "${GREEN}✓ No broken links${NC}"
else
    echo -e "${YELLOW}⚠ Broken links found${NC}"
    "$SCRIPT_DIR/check-broken-links.sh" "$FILE"
    ((ERRORS++))
fi

# 3. Check if document is orphaned
echo "[3/4] Checking for orphan status..."
if "$SCRIPT_DIR/check-orphans.sh" | grep -q "$FILE"; then
    echo -e "${YELLOW}⚠ Document is orphaned (no incoming links)${NC}"
    echo "  Consider linking from relevant documents"
else
    echo -e "${GREEN}✓ Document is linked${NC}"
fi

# 4. Rebuild document graph
echo "[4/4] Rebuilding document graph..."
if "$SCRIPT_DIR/rebuild-document-graph.sh" > /dev/null 2>&1; then
    echo -e "${GREEN}✓ Document graph updated${NC}"
else
    echo -e "${YELLOW}⚠ Failed to rebuild document graph${NC}"
fi

echo ""
echo "========================================="
if [ $ERRORS -eq 0 ]; then
    echo -e "${GREEN}✓ Post-creation validation passed${NC}"
    exit 0
else
    echo -e "${RED}✗ Post-creation validation failed with $ERRORS error(s)${NC}"
    exit 1
fi
