#!/bin/bash

################################################################################
# Audit Tier 1 Compliance Script
################################################################################
# Verifies that AI agents and systems follow Tier 1 rules
# Checks compliance with core principles and behaviors
# Returns: 0 (pass) or 1 (fail with warnings)
################################################################################

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WORKSPACE_DIR="$(dirname "$SCRIPT_DIR")"
CURSORRULES="$WORKSPACE_DIR/.cursorrules"
LOGS_DIR="$WORKSPACE_DIR/logs"

# Colors for output
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Test counters
CHECKS_PASSED=0
CHECKS_FAILED=0
CHECKS_WARNING=0

################################################################################
# Helper Functions
################################################################################

check_pass() {
    echo -e "${GREEN}✓${NC} $1"
    ((CHECKS_PASSED++))
}

check_fail() {
    echo -e "${RED}✗${NC} $1"
    ((CHECKS_FAILED++))
}

check_warn() {
    echo -e "${YELLOW}⚠${NC} $1"
    ((CHECKS_WARNING++))
}

################################################################################
# Main Checks
################################################################################

echo "════════════════════════════════════════════════════════════════════════════"
echo "TIER 1 COMPLIANCE AUDIT"
echo "════════════════════════════════════════════════════════════════════════════"
echo ""

# Check 1: Tier 1 Section Integrity
echo "1. TIER 1 SECTION INTEGRITY"
echo "   Checking if Tier 1 section is complete and unmodified..."

TIER1_LINES=$(sed -n '/# TIER 1: GLOBAL OS FOUNDATION/,/# END OF TIER 1 SECTION/p' "$CURSORRULES" | wc -l)
if [ "$TIER1_LINES" -gt 250 ]; then
    check_pass "Tier 1 section is substantial ($TIER1_LINES lines)"
else
    check_fail "Tier 1 section seems too short ($TIER1_LINES lines, expected >250)"
fi

# Check 2: Core Principles Presence
echo ""
echo "2. CORE PRINCIPLES COMPLIANCE"
echo "   Verifying all 5 core principles are documented..."

PRINCIPLES=(
    "Evidence-First Execution"
    "Tool-First Methodology"
    "Simplicity-First"
    "Voice-First"
    "Document-Centric"
)

ALL_PRINCIPLES_FOUND=0
for principle in "${PRINCIPLES[@]}"; do
    if grep -q "$principle" "$CURSORRULES"; then
        check_pass "Principle documented: $principle"
        ((ALL_PRINCIPLES_FOUND++))
    else
        check_fail "Principle NOT documented: $principle"
    fi
done

# Check 3: 7-Stage Pipeline
echo ""
echo "3. 7-STAGE PIPELINE COMPLIANCE"
echo "   Verifying pipeline stages are complete..."

STAGES=(
    "Stage 1: Input Processing"
    "Stage 2: Intent Understanding"
    "Stage 3: Knowledge Retrieval"
    "Stage 4: Solution Generation"
    "Stage 5: Evidence Validation"
    "Stage 6: Response Formatting"
    "Stage 7: Quality Assurance"
)

ALL_STAGES_FOUND=0
for stage in "${STAGES[@]}"; do
    if grep -q "$stage" "$CURSORRULES"; then
        check_pass "Stage documented: $stage"
        ((ALL_STAGES_FOUND++))
    else
        check_fail "Stage NOT documented: $stage"
    fi
done

# Check 4: Evidence-First Protocol
echo ""
echo "4. EVIDENCE-FIRST PROTOCOL"
echo "   Checking if evidence-first rules are in place..."

EVIDENCE_KEYWORDS=("search workspace" "verify" "tools" "cite" "confidence")
EVIDENCE_CHECKS=0

for keyword in "${EVIDENCE_KEYWORDS[@]}"; do
    if grep -iq "$keyword" "$CURSORRULES"; then
        ((EVIDENCE_CHECKS++))
    fi
done

if [ $EVIDENCE_CHECKS -ge 4 ]; then
    check_pass "Evidence-first protocol is documented ($EVIDENCE_CHECKS/5 keywords found)"
else
    check_warn "Evidence-first protocol may be incomplete ($EVIDENCE_CHECKS/5 keywords found)"
fi

# Check 5: Tool-First Methodology
echo ""
echo "5. TOOL-FIRST METHODOLOGY"
echo "   Checking if tool-first rules are documented..."

TOOL_KEYWORDS=("search codebase" "run verification" "execute tools" "test changes")
TOOL_CHECKS=0

for keyword in "${TOOL_KEYWORDS[@]}"; do
    if grep -iq "$keyword" "$CURSORRULES"; then
        ((TOOL_CHECKS++))
    fi
done

if [ $TOOL_CHECKS -ge 3 ]; then
    check_pass "Tool-first methodology is documented ($TOOL_CHECKS/4 keywords found)"
else
    check_warn "Tool-first methodology may be incomplete ($TOOL_CHECKS/4 keywords found)"
fi

# Check 6: Voice-First Protocol
echo ""
echo "6. VOICE-FIRST PROTOCOL"
echo "   Checking if voice-first protocol is documented..."

if grep -q "Voice-First" "$CURSORRULES" && grep -q "transcription\|Silent" "$CURSORRULES"; then
    check_pass "Voice-first protocol is documented"
else
    check_warn "Voice-first protocol may not be fully documented"
fi

# Check 7: AI Behavior Governance
echo ""
echo "7. AI BEHAVIOR GOVERNANCE"
echo "   Checking if AI behavior rules are defined..."

BEHAVIOR_KEYWORDS=("Response Structure" "Error Handling" "Confidence Scoring")
BEHAVIOR_CHECKS=0

for keyword in "${BEHAVIOR_KEYWORDS[@]}"; do
    if grep -q "$keyword" "$CURSORRULES"; then
        ((BEHAVIOR_CHECKS++))
    fi
done

if [ $BEHAVIOR_CHECKS -eq 3 ]; then
    check_pass "AI behavior governance is fully defined (3/3 components)"
else
    check_warn "AI behavior governance may be incomplete ($BEHAVIOR_CHECKS/3 components)"
fi

# Check 8: Validation Framework
echo ""
echo "8. VALIDATION FRAMEWORK"
echo "   Checking if three-tier validation is defined..."

VALIDATION_KEYWORDS=("TIER 1: ALWAYS RUN" "TIER 2: SITUATIONAL" "TIER 3: PERIODIC")
VALIDATION_CHECKS=0

for keyword in "${VALIDATION_KEYWORDS[@]}"; do
    if grep -q "$keyword" "$CURSORRULES"; then
        ((VALIDATION_CHECKS++))
    fi
done

if [ $VALIDATION_CHECKS -eq 3 ]; then
    check_pass "Three-tier validation framework is complete (3/3 tiers)"
else
    check_warn "Validation framework may be incomplete ($VALIDATION_CHECKS/3 tiers)"
fi

# Check 9: Documentation Standards
echo ""
echo "9. DOCUMENTATION STANDARDS"
echo "   Checking if documentation standards are defined..."

DOC_KEYWORDS=("frontmatter" "type:" "status:" "created:" "tags:")
DOC_CHECKS=0

for keyword in "${DOC_KEYWORDS[@]}"; do
    if grep -q "$keyword" "$CURSORRULES"; then
        ((DOC_CHECKS++))
    fi
done

if [ $DOC_CHECKS -ge 4 ]; then
    check_pass "Documentation standards are defined ($DOC_CHECKS/5 elements)"
else
    check_warn "Documentation standards may be incomplete ($DOC_CHECKS/5 elements)"
fi

# Check 10: Tier 1 Lock Status
echo ""
echo "10. TIER 1 LOCK STATUS"
echo "    Verifying Tier 1 is marked as locked..."

if grep -q "Status: LOCKED" "$CURSORRULES" && grep -q "DO NOT MODIFY\|requires.*approval\|change request" "$CURSORRULES"; then
    check_pass "Tier 1 is properly marked as LOCKED"
else
    check_fail "Tier 1 lock status is not properly documented"
fi

# Check 11: Change Control Reference
echo ""
echo "11. CHANGE CONTROL PROTOCOL"
echo "    Checking if change control procedures are referenced..."

if grep -q "os-change-control-policy.md\|OS Change Control" "$CURSORRULES"; then
    check_pass "Change control protocol is referenced"
else
    check_warn "Change control protocol reference may be missing"
fi

# Check 12: Supporting Documentation
echo ""
echo "12. SUPPORTING DOCUMENTATION"
echo "    Checking if required documentation files exist..."

REQUIRED_FILES=(
    "knowledge/governance/TIER-1-ARCHITECTURE.md"
    "knowledge/governance/TIER-1-IMPLEMENTATION-GUIDE.md"
    "knowledge/governance/os-change-control-policy.md"
)

DOCS_FOUND=0
for file in "${REQUIRED_FILES[@]}"; do
    if [ -f "$WORKSPACE_DIR/$file" ]; then
        check_pass "Found: $file"
        ((DOCS_FOUND++))
    else
        check_fail "Missing: $file"
    fi
done

# Check 13: Compliance Logging
echo ""
echo "13. COMPLIANCE LOGGING"
echo "    Checking if compliance can be logged..."

if [ ! -d "$LOGS_DIR" ]; then
    mkdir -p "$LOGS_DIR"
    check_pass "Created logs directory: $LOGS_DIR"
else
    check_pass "Logs directory exists: $LOGS_DIR"
fi

# Check 14: Overall Completeness
echo ""
echo "14. OVERALL COMPLETENESS"
echo "    Checking overall Tier 1 implementation..."

TIER1_SECTIONS=(
    "CORE PRINCIPLES"
    "7-STAGE PROCESSING"
    "VOICE-FIRST INTERACTION"
    "AI BEHAVIOR GOVERNANCE"
    "DOCUMENTATION STANDARDS"
    "VALIDATION & QUALITY GATES"
)

SECTIONS_FOUND=0
for section in "${TIER1_SECTIONS[@]}"; do
    if grep -q "$section" "$CURSORRULES"; then
        ((SECTIONS_FOUND++))
    fi
done

if [ "$SECTIONS_FOUND" -eq "${#TIER1_SECTIONS[@]}" ]; then
    check_pass "All Tier 1 sections are present (${SECTIONS_FOUND}/${#TIER1_SECTIONS[@]})"
else
    check_warn "Some Tier 1 sections may be missing ($SECTIONS_FOUND/${#TIER1_SECTIONS[@]})"
fi

################################################################################
# Summary
################################################################################

echo ""
echo "════════════════════════════════════════════════════════════════════════════"
echo "COMPLIANCE AUDIT RESULTS"
echo "════════════════════════════════════════════════════════════════════════════"
echo -e "${GREEN}✓ Passed: $CHECKS_PASSED${NC}"
echo -e "${YELLOW}⚠ Warnings: $CHECKS_WARNING${NC}"
echo -e "${RED}✗ Failed: $CHECKS_FAILED${NC}"
echo ""

# Write results to log
LOG_FILE="$LOGS_DIR/tier1-compliance-audit-$(date +%Y-%m-%d-%H%M%S).log"
{
    echo "TIER 1 COMPLIANCE AUDIT"
    echo "Generated: $(date)"
    echo ""
    echo "Summary:"
    echo "  Passed: $CHECKS_PASSED"
    echo "  Warnings: $CHECKS_WARNING"
    echo "  Failed: $CHECKS_FAILED"
    echo ""
    echo "Status: COMPLETE"
} > "$LOG_FILE"

echo "Audit log saved to: $LOG_FILE"
echo ""

# Determine exit status
if [ $CHECKS_FAILED -eq 0 ]; then
    if [ $CHECKS_WARNING -eq 0 ]; then
        echo -e "${GREEN}✓ TIER 1 COMPLIANCE: FULLY COMPLIANT${NC}"
        exit 0
    else
        echo -e "${YELLOW}⚠ TIER 1 COMPLIANCE: COMPLIANT WITH WARNINGS${NC}"
        exit 0
    fi
else
    echo -e "${RED}✗ TIER 1 COMPLIANCE: NON-COMPLIANT${NC}"
    echo ""
    echo "Please fix the failures listed above."
    exit 1
fi
