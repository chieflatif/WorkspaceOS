#!/bin/bash
# run-tests.sh - Run all tests for Context Engineering OS
# Version: 1.0.0
# Created: 2025-01-09

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WORKSPACE_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

echo "========================================="
echo "Context Engineering OS - Test Suite"
echo "========================================="
echo ""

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

echo "=== Script Syntax Tests ==="
echo ""

# Test all scripts for syntax errors
for script in "$SCRIPT_DIR"/*.sh; do
    script_name=$(basename "$script")
    run_test "Syntax: $script_name" "bash -n '$script'"
done

echo ""
echo "=== Folder Structure Tests ==="
echo ""

# Test that required folders exist
required_folders=(
    "personal-context"
    "knowledge"
    "projects"
    "scripts"
    "logs"
)

for folder in "${required_folders[@]}"; do
    run_test "Folder exists: $folder" "[ -d '$WORKSPACE_ROOT/$folder' ]"
done

echo ""
echo "=== Script Permissions Tests ==="
echo ""

# Test that all scripts are executable
for script in "$SCRIPT_DIR"/*.sh; do
    script_name=$(basename "$script")
    run_test "Executable: $script_name" "[ -x '$script' ]"
done

echo ""
echo "=== Integration Tests ==="
echo ""

# Test example documents exist
run_test "Example documents exist" "[ -d '$WORKSPACE_ROOT/examples' ]"
run_test "Sample document exists" "[ -f '$WORKSPACE_ROOT/examples/sample-document.md' ]"
run_test "Sample workflow exists" "[ -f '$WORKSPACE_ROOT/examples/sample-workflow.md' ]"
run_test "Sample protocol exists" "[ -f '$WORKSPACE_ROOT/examples/sample-protocol.md' ]"

echo ""
echo "========================================="
echo "Test Summary"
echo "========================================="
echo -e "Total Tests: ${BLUE}$TOTAL_TESTS${NC}"
echo -e "Passed: ${GREEN}$PASSED_TESTS${NC}"
echo -e "Failed: ${RED}$FAILED_TESTS${NC}"
echo ""

if [ $FAILED_TESTS -eq 0 ]; then
    echo -e "${GREEN}✓ All tests passed!${NC}"
    exit 0
else
    echo -e "${RED}✗ Some tests failed${NC}"
    exit 1
fi
