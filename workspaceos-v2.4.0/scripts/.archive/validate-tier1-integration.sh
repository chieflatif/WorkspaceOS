#!/bin/bash

################################################################################
# Validate Tier 1 Integration Script
################################################################################
# Verifies that Tier 1 and Tier 2 are properly separated and integrated
# Checks for conflicts, boundaries, and proper inheritance
# Returns: 0 (pass) or 1 (fail)
################################################################################

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WORKSPACE_DIR="$(dirname "$SCRIPT_DIR")"
CURSORRULES="$WORKSPACE_DIR/.cursorrules"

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

test_warn() {
    echo -e "${YELLOW}⚠${NC} $1"
}

################################################################################
# Main Tests
################################################################################

echo "════════════════════════════════════════════════════════════════════════════"
echo "TIER 1 INTEGRATION VALIDATION"
echo "════════════════════════════════════════════════════════════════════════════"
echo ""

# Test 1: Clear section boundaries
echo "1. Checking section boundaries..."
TIER1_START=$(grep -n "# TIER 1: GLOBAL OS FOUNDATION" "$CURSORRULES" | head -1 | cut -d: -f1)
TIER1_END=$(grep -n "# END OF TIER 1 SECTION" "$CURSORRULES" | head -1 | cut -d: -f1)
TIER2_START=$(grep -n "# TIER 2: WorkspaceOS-1 Specific" "$CURSORRULES" | head -1 | cut -d: -f1)

if [ -n "$TIER1_START" ] && [ -n "$TIER1_END" ] && [ -n "$TIER2_START" ]; then
    if [ "$TIER1_END" -lt "$TIER2_START" ]; then
        test_pass "Tier 1 ($TIER1_START-$TIER1_END) clearly separated from Tier 2 (starts $TIER2_START)"
    else
        test_fail "Tier 1 and Tier 2 sections overlap or out of order"
    fi
else
    test_fail "Cannot find Tier 1/Tier 2 boundary markers"
fi

# Test 2: No duplicate definitions
echo ""
echo "2. Checking for duplicate definitions..."
if grep -c "# TIER 1: GLOBAL OS FOUNDATION" "$CURSORRULES" | grep -q "^1$"; then
    test_pass "Tier 1 section appears exactly once"
else
    COUNT=$(grep -c "# TIER 1: GLOBAL OS FOUNDATION" "$CURSORRULES")
    test_fail "Tier 1 section appears $COUNT times (expected 1)"
fi

if grep -c "# TIER 2: WorkspaceOS-1 Specific" "$CURSORRULES" | grep -q "^1$"; then
    test_pass "Tier 2 section appears exactly once"
else
    COUNT=$(grep -c "# TIER 2: WorkspaceOS-1 Specific" "$CURSORRULES")
    test_fail "Tier 2 section appears $COUNT times (expected 1)"
fi

# Test 3: Tier 2 notes it builds on Tier 1
echo ""
echo "3. Checking Tier 2 inheritance..."
if grep -q "builds ON top of Tier 1" "$CURSORRULES" || grep -q "Tier 2 builds" "$CURSORRULES"; then
    test_pass "Tier 2 acknowledges it builds on Tier 1"
else
    test_warn "Tier 2 doesn't explicitly note it builds on Tier 1"
fi

# Test 4: No Tier 1 rules in Tier 2 section
echo ""
echo "4. Checking for Tier 1 contamination in Tier 2..."
# Extract Tier 2 section
TIER2_CONTENT=$(sed -n "${TIER2_START},\$p" "$CURSORRULES")

# Check if core Tier 1 phrases appear in Tier 2 (shouldn't be duplicated)
TIER1_UNIQUE_PHRASES=("Evidence-First Execution" "Tool-First Methodology" "7-Stage Processing Pipeline" "TIER 1: GLOBAL OS FOUNDATION")
CONTAMINATION_COUNT=0

for phrase in "${TIER1_UNIQUE_PHRASES[@]}"; do
    if echo "$TIER2_CONTENT" | grep -q "$phrase"; then
        test_warn "Found Tier 1 phrase in Tier 2: '$phrase'"
        ((CONTAMINATION_COUNT++))
    fi
done

if [ $CONTAMINATION_COUNT -eq 0 ]; then
    test_pass "No Tier 1 core content duplicated in Tier 2"
fi

# Test 5: Change control reference
echo ""
echo "5. Checking change control protocol reference..."
if grep -q "os-change-control-policy.md" "$CURSORRULES"; then
    test_pass "Change control protocol is referenced in Tier 1"
else
    test_warn "Change control protocol not referenced in .cursorrules"
fi

# Test 6: Validation framework present in Tier 1
echo ""
echo "6. Checking validation framework in Tier 1..."
VALIDATION_REFS=("quick-validate.sh" "Three-Tier" "validation")
FOUND_VALIDATION=0

for ref in "${VALIDATION_REFS[@]}"; do
    if sed -n "1,${TIER1_END}p" "$CURSORRULES" | grep -iq "$ref"; then
        ((FOUND_VALIDATION++))
    fi
done

if [ $FOUND_VALIDATION -gt 0 ]; then
    test_pass "Validation framework found in Tier 1"
else
    test_fail "Validation framework not found in Tier 1"
fi

# Test 7: Documentation standards in Tier 1
echo ""
echo "7. Checking documentation standards in Tier 1..."
if sed -n "1,${TIER1_END}p" "$CURSORRULES" | grep -q "DOCUMENTATION STANDARDS\|frontmatter"; then
    test_pass "Documentation standards defined in Tier 1"
else
    test_warn "Documentation standards not explicitly in Tier 1"
fi

# Test 8: AI Behavior Governance in Tier 1
echo ""
echo "8. Checking AI Behavior Governance in Tier 1..."
if sed -n "1,${TIER1_END}p" "$CURSORRULES" | grep -q "AI BEHAVIOR GOVERNANCE"; then
    test_pass "AI Behavior Governance found in Tier 1"
else
    test_fail "AI Behavior Governance not found in Tier 1"
fi

# Test 9: Tier 2 has WorkspaceOS-specific content
echo ""
echo "9. Checking Tier 2 has customization content..."
TIER2_SPECIFIC=("VOICE DICTATION" "KNOWLEDGE BASE INTELLIGENCE" "PERSONALIZATION")
TIER2_CONTENT_COUNT=0

for keyword in "${TIER2_SPECIFIC[@]}"; do
    if sed -n "${TIER2_START},\$p" "$CURSORRULES" | grep -q "$keyword"; then
        ((TIER2_CONTENT_COUNT++))
    fi
done

if [ $TIER2_CONTENT_COUNT -gt 0 ]; then
    test_pass "Tier 2 has WorkspaceOS-specific customization content"
else
    test_warn "Tier 2 may not have enough WorkspaceOS-specific content"
fi

# Test 10: File size reasonable
echo ""
echo "10. Checking file structure..."
FILE_SIZE=$(wc -l < "$CURSORRULES")
if [ "$FILE_SIZE" -gt 600 ]; then
    test_pass ".cursorrules is comprehensive ($FILE_SIZE lines)"
else
    test_warn ".cursorrules may be too short ($FILE_SIZE lines)"
fi

# Test 11: Integration documentation exists
echo ""
echo "11. Checking integration documentation..."
INTEGRATION_DOCS="$WORKSPACE_DIR/knowledge/governance/TIER-INTEGRATION-MANUAL.md"
if [ -f "$INTEGRATION_DOCS" ]; then
    test_pass "Integration manual exists"
else
    test_warn "Integration manual not found: $INTEGRATION_DOCS (optional)"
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
    echo -e "${GREEN}✓ TIER 1 INTEGRATION VALIDATION: PASS${NC}"
    echo ""
    echo "Tier 1 and Tier 2 are properly integrated and separated."
    exit 0
else
    echo -e "${RED}✗ TIER 1 INTEGRATION VALIDATION: FAIL${NC}"
    echo ""
    echo "Integration validation failed. Please fix the issues above."
    exit 1
fi
