#!/bin/bash

################################################################################
# WorkspaceOS v2.0.2 - Three-Tier Installation Verification
################################################################################
# Checks that all three tiers are properly installed and provides a checklist
################################################################################

set -e

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m'
BOLD='\033[1m'

PASS_COUNT=0
WARN_COUNT=0
FAIL_COUNT=0

print_header() {
    echo ""
    echo -e "${CYAN}${BOLD}═══════════════════════════════════════${NC}"
    echo -e "${CYAN}${BOLD}  $1${NC}"
    echo -e "${CYAN}${BOLD}═══════════════════════════════════════${NC}"
    echo ""
}

print_pass() {
    echo -e "${GREEN}✓ PASS${NC}: $1"
    ((PASS_COUNT++))
}

print_warn() {
    echo -e "${YELLOW}⚠ WARN${NC}: $1"
    ((WARN_COUNT++))
}

print_fail() {
    echo -e "${RED}✗ FAIL${NC}: $1"
    ((FAIL_COUNT++))
}

print_info() {
    echo -e "${CYAN}ℹ${NC} $1"
}

# Tier 1: User Rules
check_user_rules() {
    print_header "TIER 1: User Rules (Global)"
    
    echo "User Rules live in Cursor Settings, not in files."
    echo "Manual verification needed."
    echo ""
    
    echo -e "${BOLD}Checklist - Have you configured all 7 User Rules?${NC}"
    echo "  [ ] 1. You are a workspace assistant, not an AI coding assistant"
    echo "  [ ] 2. Create artifacts as primary output"
    echo "  [ ] 3. Validate every file operation"
    echo "  [ ] 4. Organize files by strict location rules"
    echo "  [ ] 5. Execute immediately <2min, ask questions >2min"
    echo "  [ ] 6. Frame actions as operations"
    echo "  [ ] 7. Maintain workspace intelligence"
    echo ""
    
    read -p "Have you configured all 7 User Rules in Cursor Settings? (y/n): " confirm
    if [[ $confirm =~ ^[Yy]$ ]]; then
        print_pass "User Rules configured"
    else
        print_warn "User Rules not yet configured - see .cursor/USER-RULES-SETUP.md"
    fi
    echo ""
}

# Tier 2: Project Rules
check_project_rules() {
    print_header "TIER 2: Project Rules (Specific)"
    
    print_info "Checking .cursor/rules/ directory..."
    echo ""
    
    if [ ! -d ".cursor/rules" ]; then
        print_fail ".cursor/rules directory not found"
        return
    fi
    
    print_pass ".cursor/rules/ directory exists"
    
    # Check for .mdc files
    MDC_COUNT=$(find .cursor/rules -name "*.mdc" 2>/dev/null | wc -l)
    
    if [ "$MDC_COUNT" -eq 0 ]; then
        print_fail "No .mdc files found in .cursor/rules/"
        return
    fi
    
    print_pass "Found $MDC_COUNT .mdc files"
    
    # List them
    echo ""
    echo "Project Rules files:"
    find .cursor/rules -name "*.mdc" -type f | while read file; do
        filename=$(basename "$file")
        echo "  ✓ $filename"
    done
    echo ""
    
    # Check each expected file
    EXPECTED_FILES=(
        "core-behavior.mdc"
        "documentation-protocol.mdc"
        "file-operations.mdc"
        "file-organization.mdc"
        "os-protection.mdc"
        "project-organization.mdc"
        "workspace-intelligence.mdc"
        "specialized-workflows.mdc"
    )
    
    MISSING=0
    for file in "${EXPECTED_FILES[@]}"; do
        if [ ! -f ".cursor/rules/$file" ]; then
            print_warn "Missing: $file"
            ((MISSING++))
        fi
    done
    
    if [ "$MISSING" -eq 0 ]; then
        print_pass "All 8 expected Project Rules present"
    else
        print_warn "$MISSING Project Rules missing"
    fi
    
    echo ""
}

# Tier 3: Memories
check_memories() {
    print_header "TIER 3: Memories (Just-in-Time)"
    
    echo "Memories live in Cursor's Memory system, not in files."
    echo "Manual verification needed."
    echo ""
    
    echo -e "${BOLD}Checklist - Have you created all 12 Memories?${NC}"
    echo "  [ ] 1. File Organization Rules"
    echo "  [ ] 2. Document Creation Protocol"
    echo "  [ ] 3. Research and Project Organization Pattern"
    echo "  [ ] 4. Validation Requirements"
    echo "  [ ] 5. Safety Protocols and Tier 1 Protection"
    echo "  [ ] 6. Implementation Patterns"
    echo "  [ ] 7. Error Handling Guidelines"
    echo "  [ ] 8. Performance and Speed Optimization"
    echo "  [ ] 9. Context Engineering Principles"
    echo "  [ ] 10. Current Project Status"
    echo "  [ ] 11. Known Limitations"
    echo "  [ ] 12. User Communication Style"
    echo ""
    
    read -p "Have you created all 12 memories? (y/n): " confirm
    if [[ $confirm =~ ^[Yy]$ ]]; then
        print_pass "All 12 Memories created"
    else
        print_warn "Memories not yet created - see .cursor/MEMORY-DEFINITIONS.md"
    fi
    echo ""
}

# Test activation
test_system() {
    print_header "SYSTEM TEST"
    
    echo "Testing if the system is working:"
    echo ""
    print_info "1. Ask the AI a file organization question"
    print_info "2. File should be saved in the correct location"
    print_info "3. Validation script should run automatically"
    echo ""
    
    print_info "If all three tiers are working:"
    print_info "- Files go to correct locations"
    print_info "- Validation runs after operations"
    print_info "- Responses are concise and action-focused"
    echo ""
}

# Summary
print_summary() {
    print_header "VERIFICATION SUMMARY"
    
    TOTAL=$((PASS_COUNT + WARN_COUNT + FAIL_COUNT))
    
    echo "Results:"
    echo -e "  ${GREEN}✓ Passed: $PASS_COUNT${NC}"
    echo -e "  ${YELLOW}⚠ Warnings: $WARN_COUNT${NC}"
    echo -e "  ${RED}✗ Failed: $FAIL_COUNT${NC}"
    echo ""
    
    if [ "$FAIL_COUNT" -eq 0 ]; then
        print_pass "Three-tier system verification complete"
    else
        print_fail "Some items need attention - see checklist above"
    fi
    echo ""
    
    echo "Next steps:"
    echo "  1. Review any warnings above"
    echo "  2. Create any missing components"
    echo "  3. Run this script again to verify"
    echo ""
}

# Main
main() {
    echo ""
    echo -e "${CYAN}${BOLD}"
    echo "╔═══════════════════════════════════════════════════════════════╗"
    echo "║                                                               ║"
    echo "║    WorkspaceOS v2.0.2 - Three-Tier Installation Check        ║"
    echo "║                                                               ║"
    echo "╚═══════════════════════════════════════════════════════════════╝"
    echo -e "${NC}"
    
    check_project_rules
    check_memories
    check_user_rules
    test_system
    print_summary
}

main "$@"
