#!/bin/bash
# run-integration-tests.sh - Integration tests for workflows
# Version: 1.0.0
# Created: 2025-01-09

set -euo pipefail

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo "========================================="
echo "Integration Tests"
echo "========================================="
echo ""

# Create test directory
TEST_DIR=".test-workspace"
mkdir -p "$TEST_DIR"

# Track results
TOTAL_TESTS=0
PASSED_TESTS=0
FAILED_TESTS=0

# Function to run a test
run_test() {
    local test_name="$1"
    shift
    local test_command="$@"
    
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

# Test 1: Document Creation Workflow
echo "[1/4] Testing document creation workflow..."
echo ""

# Create test document
TEST_DOC="$TEST_DIR/test-document.md"
cat > "$TEST_DOC" << 'EOF'
---
type: document
category: test
status: active
created: 2025-01-09
updated: 2025-01-09
tags: [test]
---

# Test Document

This is a test document.

Related: [[another-document]]
EOF

run_test "Create test document" "[ -f $TEST_DOC ]"
run_test "Validate frontmatter" "./scripts/validate-frontmatter.sh $TEST_DOC"
run_test "Post-creation validation" "./scripts/post-creation-validation.sh $TEST_DOC"

echo ""

# Test 2: Document Modification Workflow
echo "[2/4] Testing document modification workflow..."
echo ""

# Modify document
echo "" >> "$TEST_DOC"
echo "## New Section" >> "$TEST_DOC"
echo "Added content" >> "$TEST_DOC"

run_test "Post-modification validation" "./scripts/post-modification-validation.sh $TEST_DOC"
run_test "Timestamp updated" "grep -q 'updated: $(date +\"%Y-%m-%d\")' $TEST_DOC"

echo ""

# Test 3: Validation Scripts
echo "[3/4] Testing validation scripts..."
echo ""

run_test "Validate timestamps" "./scripts/validate-timestamps.sh $TEST_DOC"
run_test "Check dependencies" "./scripts/check-dependencies.sh $TEST_DOC"
run_test "Check broken links" "./scripts/check-broken-links.sh $TEST_DOC"

echo ""

# Test 4: Backup and Restore
echo "[4/4] Testing backup and restore..."
echo ""

# Create critical document
CRITICAL_DOC="$TEST_DIR/critical-document.md"
cat > "$CRITICAL_DOC" << 'EOF'
---
type: document
category: test
status: CRITICAL
created: 2025-01-09
updated: 2025-01-09
tags: [test, critical]
---

# Critical Document

This is a critical document.
EOF

run_test "Backup critical document" "./scripts/backup-critical-docs.sh file $CRITICAL_DOC"
run_test "Backup file exists" "[ -f .archive/backups/critical-document_*.md ]"

echo ""

# Cleanup
echo "Cleaning up test workspace..."
rm -rf "$TEST_DIR"
echo -e "${GREEN}✓${NC} Cleanup complete"

# Summary
echo ""
echo "========================================="
echo "Integration Test Summary"
echo "========================================="
echo "Total tests: $TOTAL_TESTS"
echo -e "Passed: ${GREEN}$PASSED_TESTS${NC}"
echo -e "Failed: ${RED}$FAILED_TESTS${NC}"
echo ""

if [ "$FAILED_TESTS" -eq 0 ]; then
    echo -e "${GREEN}✓${NC} All integration tests passed!"
    exit 0
else
    echo -e "${RED}✗${NC} Some integration tests failed"
    exit 1
fi
