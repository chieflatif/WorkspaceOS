#!/bin/bash

################################################################################
# Check Tier 1 Health Script
################################################################################
# Verifies that Tier 1 foundation is present and intact in .cursorrules
# Checks for all required components of Tier 1
# Returns: 0 (pass) or 1 (fail)
################################################################################

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WORKSPACE_DIR="$(dirname "$SCRIPT_DIR")"
CURSORRULES="$WORKSPACE_DIR/.cursorrules"
TIER1_ARCH="$WORKSPACE_DIR/knowledge/governance/TIER-1-ARCHITECTURE.md"

# Colors for output
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Test counters
TESTS_PASSED=0
TESTS_FAILED=0

################################################################################
# Helper Functions
################################################################################

test_pass() {
    echo -e "${GREEN}✓${NC} $1"
    ((TESTS_PASSED++))
}

test_fail() {
    echo -e "${RED}✗${NC} $1"
    ((TESTS_FAILED++))
}

test_info() {
    echo -e "${YELLOW}ℹ${NC} $1"
}

################################################################################
# Main Tests
################################################################################

echo "════════════════════════════════════════════════════════════════════════════"
echo "TIER 1 HEALTH CHECK"
echo "════════════════════════════════════════════════════════════════════════════"
echo ""

# Test 1: .cursorrules exists
echo "1. Checking .cursorrules file..."
if [ -f "$CURSORRULES" ]; then
    test_pass ".cursorrules file exists"
else
    test_fail ".cursorrules file not found"
    echo "Expected: $CURSORRULES"
    exit 1
fi

# Test 2: Tier 1 section header exists
echo ""
echo "2. Checking Tier 1 section marker..."
if grep -q "# TIER 1: GLOBAL OS FOUNDATION (LOCKED)" "$CURSORRULES"; then
    test_pass "Tier 1 header found"
else
    test_fail "Tier 1 header not found"
fi

# Test 3: Version marker exists
echo ""
echo "3. Checking Tier 1 version..."
if grep -q "Version: 1.0.0" "$CURSORRULES"; then
    test_pass "Tier 1 version 1.0.0 found"
else
    test_fail "Tier 1 version marker not found"
fi

# Test 4: Status marker (LOCKED)
echo ""
echo "4. Checking Tier 1 status..."
if grep -q "Status: LOCKED" "$CURSORRULES"; then
    test_pass "Tier 1 marked as LOCKED"
else
    test_fail "Tier 1 not marked as LOCKED"
fi

# Test 5: All 5 core principles present
echo ""
echo "5. Checking 5 Core Principles..."
PRINCIPLES=("Evidence-First Execution" "Tool-First Methodology" "Simplicity-First" "Voice-First by Default" "Document-Centric Knowledge")
for principle in "${PRINCIPLES[@]}"; do
    if grep -q "# Principle.*$principle" "$CURSORRULES" || grep -q "$principle" "$CURSORRULES"; then
        test_pass "Principle found: $principle"
    else
        test_fail "Principle NOT found: $principle"
    fi
done

# Test 6: 7-Stage Pipeline present
echo ""
echo "6. Checking 7-Stage Pipeline..."
STAGES=("Stage 1: Input Processing" "Stage 2: Intent Understanding" "Stage 3: Knowledge Retrieval" "Stage 4: Solution Generation" "Stage 5: Evidence Validation" "Stage 6: Response Formatting" "Stage 7: Quality Assurance")
for stage in "${STAGES[@]}"; do
    if grep -q "$stage" "$CURSORRULES"; then
        test_pass "Stage found: $stage"
    else
        test_fail "Stage NOT found: $stage"
    fi
done

# Test 7: Tier 1/Tier 2 separation marker
echo ""
echo "7. Checking Tier 1/Tier 2 separation..."
if grep -q "# END OF TIER 1 SECTION" "$CURSORRULES" && grep -q "# TIER 2: WorkspaceOS-1 Specific" "$CURSORRULES"; then
    test_pass "Clear Tier 1/Tier 2 separation found"
else
    test_fail "Tier 1/Tier 2 separation markers not found"
fi

# Test 8: Tier 1 Architecture specification file
echo ""
echo "8. Checking Tier 1 Architecture specification..."
if [ -f "$TIER1_ARCH" ]; then
    if grep -q "TIER 1 ARCHITECTURE" "$TIER1_ARCH"; then
        test_pass "Tier 1 Architecture specification file exists and valid"
    else
        test_fail "Tier 1 Architecture file found but content seems invalid"
    fi
else
    test_fail "Tier 1 Architecture specification file not found: $TIER1_ARCH"
fi

# Test 9: Implementation Guide exists
echo ""
echo "9. Checking Tier 1 Implementation Guide..."
IMPL_GUIDE="$WORKSPACE_DIR/knowledge/governance/TIER-1-IMPLEMENTATION-GUIDE.md"
if [ -f "$IMPL_GUIDE" ]; then
    test_pass "Tier 1 Implementation Guide exists"
else
    test_fail "Tier 1 Implementation Guide not found: $IMPL_GUIDE"
fi

# Test 10: Change control policy exists
echo ""
echo "10. Checking OS Change Control Policy..."
CHANGE_POLICY="$WORKSPACE_DIR/knowledge/governance/os-change-control-policy.md"
if [ -f "$CHANGE_POLICY" ]; then
    test_pass "OS Change Control Policy exists"
else
    test_fail "OS Change Control Policy not found: $CHANGE_POLICY"
fi

################################################################################
# Summary
################################################################################

echo ""
echo "════════════════════════════════════════════════════════════════════════════"
echo "RESULTS"
echo "════════════════════════════════════════════════════════════════════════════"
echo -e "${GREEN}✓ Passed: $TESTS_PASSED${NC}"
echo -e "${RED}✗ Failed: $TESTS_FAILED${NC}"
echo ""

if [ $TESTS_FAILED -eq 0 ]; then
    echo -e "${GREEN}✓ Tier 1 HEALTH CHECK: PASS${NC}"
    echo ""
    echo "Tier 1 foundation is intact and ready."
    exit 0
else
    echo -e "${RED}✗ Tier 1 HEALTH CHECK: FAIL${NC}"
    echo ""
    echo "Tier 1 health check failed. Please fix the issues above."
    exit 1
fi
