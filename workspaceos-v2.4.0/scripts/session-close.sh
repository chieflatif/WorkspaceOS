#!/bin/bash
# session-close.sh - Master session wrap-up orchestrator
# Purpose: Complete audit trail for conversation session
# Usage: ./scripts/session-close.sh
# Run at end of every conversation to ensure compliance and documentation

set -e

# Colors
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

WORKSPACE_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$WORKSPACE_ROOT"

echo ""
echo -e "${BLUE}════════════════════════════════════════════════════════${NC}"
echo -e "${BLUE}   SESSION WRAP-UP - Conversation Audit Trail${NC}"
echo -e "${BLUE}════════════════════════════════════════════════════════${NC}"
echo ""
echo "This will create a complete audit trail for this conversation:"
echo "  1. Document compliance validation"
echo "  2. Agent behavior compliance audit"
echo "  3. Conversation summary/archive"
echo "  4. OS changes audit log"
echo "  5. Git backup"
echo ""

# Track overall status
TOTAL_CHECKS=5
PASSED_CHECKS=0
FAILED_CHECKS=0

# ============================================================================
# STEP 1: Session Document Health Check
# ============================================================================

echo -e "${BLUE}[1/5] Session Document Health Check${NC}"
echo "Validating all documents created/modified in this session..."
echo ""

if [ -f "./scripts/session-health-check.sh" ]; then
    if ./scripts/session-health-check.sh; then
        echo -e "${GREEN}✓ Session documents validated${NC}"
        ((PASSED_CHECKS++))
    else
        echo -e "${YELLOW}⚠ Session health check found issues (review above)${NC}"
        ((FAILED_CHECKS++))
    fi
else
    echo -e "${YELLOW}⚠ session-health-check.sh not found (skipping)${NC}"
fi

echo ""

# ============================================================================
# STEP 2: Agent Behavior Compliance Audit
# ============================================================================

echo -e "${BLUE}[2/5] Agent Behavior Compliance Audit${NC}"
echo "Analyzing how well the agent followed WorkspaceOS rules..."
echo ""

if [ -f "./scripts/analyze-session-compliance.sh" ]; then
    if ./scripts/analyze-session-compliance.sh; then
        echo -e "${GREEN}✓ Compliance audit generated${NC}"
        ((PASSED_CHECKS++))
    else
        echo -e "${YELLOW}⚠ Compliance audit completed with warnings${NC}"
        ((FAILED_CHECKS++))
    fi
else
    echo -e "${YELLOW}⚠ analyze-session-compliance.sh not found (skipping)${NC}"
fi

echo ""

# ============================================================================
# STEP 3: Conversation Summary & Archive
# ============================================================================

echo -e "${BLUE}[3/5] Conversation Summary & Archive${NC}"
echo "Creating/appending conversation audit trail..."
echo ""

if [ -f "./scripts/process-cursor-conversations.sh" ]; then
    if ./scripts/process-cursor-conversations.sh; then
        echo -e "${GREEN}✓ Conversation archived${NC}"
        ((PASSED_CHECKS++))
    else
        echo -e "${YELLOW}⚠ Conversation archival had issues${NC}"
        ((FAILED_CHECKS++))
    fi
else
    echo -e "${YELLOW}⚠ process-cursor-conversations.sh not found (skipping)${NC}"
fi

echo ""

# ============================================================================
# STEP 4: OS Changes Audit Log
# ============================================================================

echo -e "${BLUE}[4/5] OS Changes Audit Log${NC}"
echo "Checking for changes to rules, memories, .mdc files..."
echo ""

if [ -f "./scripts/check-os-changes.sh" ]; then
    if ./scripts/check-os-changes.sh; then
        echo -e "${GREEN}✓ OS changes logged${NC}"
        ((PASSED_CHECKS++))
    else
        echo -e "${YELLOW}⚠ OS changes check had issues${NC}"
        ((FAILED_CHECKS++))
    fi
else
    echo -e "${YELLOW}⚠ check-os-changes.sh not found (skipping)${NC}"
fi

echo ""

# ============================================================================
# STEP 5: Git Backup
# ============================================================================

echo -e "${BLUE}[5/5] Git Backup${NC}"
echo "Creating git backup of all session changes..."
echo ""

if [ -f "./scripts/auto-backup.sh" ]; then
    if ./scripts/auto-backup.sh; then
        echo -e "${GREEN}✓ Git backup complete${NC}"
        ((PASSED_CHECKS++))
    else
        echo -e "${RED}✗ Git backup failed${NC}"
        ((FAILED_CHECKS++))
    fi
else
    echo -e "${RED}✗ auto-backup.sh not found${NC}"
    ((FAILED_CHECKS++))
fi

echo ""

# ============================================================================
# SUMMARY
# ============================================================================

echo -e "${BLUE}════════════════════════════════════════════════════════${NC}"
echo -e "${BLUE}   SESSION WRAP-UP COMPLETE${NC}"
echo -e "${BLUE}════════════════════════════════════════════════════════${NC}"
echo ""
echo "Checks Run: $TOTAL_CHECKS"
echo -e "Passed: ${GREEN}$PASSED_CHECKS${NC}"
if [ $FAILED_CHECKS -gt 0 ]; then
    echo -e "Issues: ${YELLOW}$FAILED_CHECKS${NC}"
fi
echo ""

if [ $FAILED_CHECKS -eq 0 ]; then
    echo -e "${GREEN}✅ All session checks passed${NC}"
    echo ""
    echo "Audit trail complete. This conversation is fully documented."
    echo ""
else
    echo -e "${YELLOW}⚠️  Some checks had issues (review above)${NC}"
    echo ""
    echo "Session documented, but review warnings above."
    echo ""
fi

echo "Session wrap-up artifacts saved to:"
echo "  - logs/session-compliance/ (compliance audits)"
echo "  - docs/cursor-conversations/ (conversation archives)"
echo "  - logs/os-changes-audit.log (OS change log)"
echo ""

exit 0





