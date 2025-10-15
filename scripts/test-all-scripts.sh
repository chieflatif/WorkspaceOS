#!/bin/bash
# test-all-scripts.sh - Test all scripts in the system
# Version: 1.0.0
# Created: 2025-01-09

set -euo pipefail

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo "========================================="
echo "Context Engineering OS - Script Tests"
echo "========================================="
echo ""

# Track results
TOTAL_TESTS=0
PASSED_TESTS=0
FAILED_TESTS=0

# Function to run a test
run_test() {
    local test_name="$1"
    local test_command="$2"
    
    ((TOTAL_TESTS++))
    
    echo -n "Testing: $test_name... "
    
    if eval "$test_command" > /dev/null 2>&1; then
        echo -e "${GREEN}✓ PASS${NC}"
        ((PASSED_TESTS++))
        return 0
    else
        echo -e "${RED}✗ FAIL${NC}"
        ((FAILED_TESTS++))
        return 1
    fi
}

# 1. Test script syntax
echo "[1/5] Testing script syntax..."
echo ""

for script in scripts/*.sh; do
    run_test "$(basename "$script") syntax" "bash -n $script"
done

echo ""

# 2. Test script executability
echo "[2/5] Testing script executability..."
echo ""

for script in scripts/*.sh; do
    if [ -x "$script" ]; then
        echo -e "${GREEN}✓${NC} $(basename "$script") is executable"
        ((PASSED_TESTS++))
    else
        echo -e "${RED}✗${NC} $(basename "$script") is not executable"
        ((FAILED_TESTS++))
    fi
    ((TOTAL_TESTS++))
done

echo ""

# 3. Test help commands
echo "[3/5] Testing help commands..."
echo ""

for script in scripts/*.sh; do
    if grep -q "help\|--help\|-h" "$script"; then
        run_test "$(basename "$script") help" "$script help"
    fi
done

echo ""

# 4. Test folder structure
echo "[4/5] Testing folder structure..."
echo ""

required_folders=(
    "personal-context"
    "knowledge"
    "projects"
    "templates"
    "assets"
    "logs"
    "scripts"
    ".archive"
)

for folder in "${required_folders[@]}"; do
    ((TOTAL_TESTS++))
    if [ -d "$folder" ]; then
        echo -e "${GREEN}✓${NC} $folder exists"
        ((PASSED_TESTS++))
    else
        echo -e "${YELLOW}⚠${NC} $folder missing (run ./scripts/create-folders.sh)"
        ((FAILED_TESTS++))
    fi
done

echo ""

# 5. Test .cursorrules deployment
echo "[5/5] Testing .cursorrules deployment..."
echo ""

((TOTAL_TESTS++))
if [ -f ".kiro/.cursorrules" ]; then
    echo -e "${GREEN}✓${NC} .cursorrules deployed"
    ((PASSED_TESTS++))
else
    echo -e "${YELLOW}⚠${NC} .cursorrules not found (run deployment)"
    ((FAILED_TESTS++))
fi

# Summary
echo ""
echo "========================================="
echo "Test Summary"
echo "========================================="
echo "Total tests: $TOTAL_TESTS"
echo -e "Passed: ${GREEN}$PASSED_TESTS${NC}"
echo -e "Failed: ${RED}$FAILED_TESTS${NC}"
echo ""

if [ "$FAILED_TESTS" -eq 0 ]; then
    echo -e "${GREEN}✓${NC} All tests passed!"
    exit 0
else
    echo -e "${YELLOW}⚠${NC} Some tests failed"
    echo ""
    echo "To fix issues:"
    echo "1. Run: chmod +x scripts/*.sh"
    echo "2. Run: ./scripts/create-folders.sh"
    echo "3. Run: ./scripts/deploy.sh"
    exit 1
fi
