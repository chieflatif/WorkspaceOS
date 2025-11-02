#!/bin/bash
#
# verify-installation.sh - Verify WorkspaceOS Installation
# Purpose: Validate WorkspaceOS installation is complete and functional
# Updated: 2025-10-31 for current memory architecture
#
# This script verifies:
# - Required folders exist
# - Essential scripts exist and are executable
# - .cursor structure is complete
# - Documentation is present
#

set -euo pipefail

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

# Get directories
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

echo "Verifying installation..."
echo "Project Root: $PROJECT_ROOT"
echo ""

# Counters
CHECKS_PASSED=0
CHECKS_FAILED=0

# Function to check and report
check_exists() {
    if [ -e "$1" ]; then
        echo -e "  ${GREEN}✓${NC} $2"
        CHECKS_PASSED=$((CHECKS_PASSED + 1))
        return 0
    else
        echo -e "  ${RED}✗${NC} $2 - NOT FOUND"
        CHECKS_FAILED=$((CHECKS_FAILED + 1))
        return 1
    fi
}

# Check required folders
echo "[1/4] Checking required folders..."
required_folders=(
    "personal-context"
    "knowledge"
    "projects"
    "templates"
    "assets"
    "logs"
    "scripts"
)

for folder in "${required_folders[@]}"; do
    check_exists "$PROJECT_ROOT/$folder" "$folder/"
done
echo ""

# Check key subfolders
echo "[2/4] Checking key subfolders..."
key_subfolders=(
    "knowledge/research/content-matrix/verticals"
    "knowledge/research/content-matrix/horizontals"
    "knowledge/expert-systems"
    "knowledge/governance"
)

for folder in "${key_subfolders[@]}"; do
    check_exists "$PROJECT_ROOT/$folder" "$folder/"
done
echo ""

# Check required scripts
echo "[3/4] Checking required scripts..."
required_scripts=(
    "automated-maintenance.sh"
    "deploy.sh"
    "create-folders.sh"
    "install-scripts.sh"
    "verify-installation.sh"
)

for script in "${required_scripts[@]}"; do
    if [ -f "$SCRIPT_DIR/$script" ] && [ -x "$SCRIPT_DIR/$script" ]; then
        echo -e "  ${GREEN}✓${NC} $script (executable)"
        CHECKS_PASSED=$((CHECKS_PASSED + 1))
    elif [ -f "$SCRIPT_DIR/$script" ]; then
        echo -e "  ${YELLOW}⚠${NC} $script (not executable)"
        CHECKS_PASSED=$((CHECKS_PASSED + 1))
    else
        echo -e "  ${RED}✗${NC} $script - NOT FOUND"
        CHECKS_FAILED=$((CHECKS_FAILED + 1))
    fi
done
echo ""

# Check critical files
echo "[4/4] Checking critical files..."

# Check .cursorrules in workspace root
if [ -f "$PROJECT_ROOT/../.cursorrules" ]; then
    echo -e "  ${GREEN}✓${NC} .cursorrules deployed to workspace root"
    CHECKS_PASSED=$((CHECKS_PASSED + 1))
else
    echo -e "  ${YELLOW}⚠${NC} .cursorrules not found in workspace root"
    CHECKS_FAILED=$((CHECKS_FAILED + 1))
fi

# Check learned-patterns.md
if [ -f "$PROJECT_ROOT/knowledge/governance/learned-patterns.md" ]; then
    echo -e "  ${GREEN}✓${NC} learned-patterns.md exists"
    CHECKS_PASSED=$((CHECKS_PASSED + 1))
else
    echo -e "  ${RED}✗${NC} learned-patterns.md - NOT FOUND"
    CHECKS_FAILED=$((CHECKS_FAILED + 1))
fi

echo ""

# Summary
echo "========================================="
echo "Verification Complete"
echo "========================================="
echo ""
echo -e "${GREEN}Checks passed: $CHECKS_PASSED${NC}"
if [ $CHECKS_FAILED -gt 0 ]; then
    echo -e "${RED}Checks failed: $CHECKS_FAILED${NC}"
    echo ""
    echo "Installation incomplete. Please review errors above."
    exit 1
else
    echo -e "${GREEN}All checks passed!${NC}"
    echo ""
    echo "Context Engineering OS is ready to use!"
fi
echo ""

exit 0
