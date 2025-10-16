#!/bin/bash
#
# install-scripts.sh - Install and validate all automation scripts
# Version: 1.0.0
# Created: 2025-01-08
#
# This script:
# - Makes all .sh files executable
# - Validates syntax of all scripts
# - Reports any errors
#

set -euo pipefail

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

# Get script directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Installing scripts from: $SCRIPT_DIR"
echo ""

# Counter
TOTAL=0
VALID=0
INVALID=0

# Make all scripts executable
echo "[1/2] Making scripts executable..."
for script in "$SCRIPT_DIR"/*.sh; do
    if [ -f "$script" ]; then
        chmod +x "$script"
        TOTAL=$((TOTAL + 1))
        echo "  ✓ $(basename "$script")"
    fi
done
echo ""

# Validate syntax
echo "[2/2] Validating script syntax..."
for script in "$SCRIPT_DIR"/*.sh; do
    if [ -f "$script" ]; then
        if bash -n "$script" 2>/dev/null; then
            echo -e "  ${GREEN}✓${NC} $(basename "$script") - syntax valid"
            VALID=$((VALID + 1))
        else
            echo -e "  ${RED}✗${NC} $(basename "$script") - syntax errors"
            INVALID=$((INVALID + 1))
            # Show the error
            bash -n "$script" 2>&1 | sed 's/^/    /'
        fi
    fi
done
echo ""

# Summary
echo "========================================="
echo "Script Installation Complete"
echo "========================================="
echo ""
echo "Total scripts: $TOTAL"
echo -e "${GREEN}Valid: $VALID${NC}"
if [ $INVALID -gt 0 ]; then
    echo -e "${RED}Invalid: $INVALID${NC}"
    echo ""
    echo "Please fix syntax errors before proceeding"
    exit 1
else
    echo -e "${GREEN}All scripts validated successfully!${NC}"
fi
echo ""

exit 0
