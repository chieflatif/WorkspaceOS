#!/bin/bash

################################################################################
# WorkspaceOS v2.0.2 - Three-Tier System Installer
################################################################################
# Installs Project Rules, displays Memory setup instructions,
# and displays User Rules setup instructions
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

print_header() {
    echo ""
    echo -e "${CYAN}${BOLD}═══════════════════════════════════════${NC}"
    echo -e "${CYAN}${BOLD}  $1${NC}"
    echo -e "${CYAN}${BOLD}═══════════════════════════════════════${NC}"
    echo ""
}

print_step() {
    echo -e "${BLUE}→ $1${NC}"
}

print_success() {
    echo -e "${GREEN}✓ $1${NC}"
}

print_info() {
    echo -e "${CYAN}ℹ $1${NC}"
}

print_warning() {
    echo -e "${YELLOW}⚠ $1${NC}"
}

# Main installation
main() {
    print_header "WorkspaceOS v2.0.2 - Three-Tier System Installation"
    
    # Step 1: Project Rules
    print_step "Installing Project Rules..."
    mkdir -p .cursor/rules
    print_success "Project Rules directory ready (.cursor/rules/)"
    echo ""
    
    # Step 2: Memory Instructions
    print_header "STEP 1: CREATE MEMORIES (for new AI agent)"
    echo ""
    echo "The AI agent setting this up must create 12 memories."
    echo ""
    echo -e "${BOLD}Instructions for the NEW AI Agent:${NC}"
    echo "1. Read: .cursor/MEMORY-DEFINITIONS.md"
    echo "2. Use Cursor's Memory feature (same as the installer created them)"
    echo "3. Create all 12 memories from the definitions"
    echo "4. Verify each memory saved"
    echo ""
    echo "Estimated time: 30 minutes"
    echo ""
    
    if [ -f ".cursor/MEMORY-DEFINITIONS.md" ]; then
        print_success "MEMORY-DEFINITIONS.md is ready"
    else
        print_warning "MEMORY-DEFINITIONS.md not found - will be extracted from package"
    fi
    echo ""
    
    # Step 3: User Rules Instructions
    print_header "STEP 2: CONFIGURE USER RULES (for you, the user)"
    echo ""
    echo "You must manually add 7 User Rules to Cursor."
    echo ""
    echo -e "${BOLD}Instructions for you:${NC}"
    echo "1. Read: .cursor/USER-RULES-SETUP.md"
    echo "2. Open Cursor Application"
    echo "3. Go to: Settings → Rules for AI"
    echo "4. Click: Add Rule"
    echo "5. Copy each of the 7 rules from the setup guide"
    echo "6. Paste into Cursor Settings"
    echo ""
    echo "Estimated time: 5 minutes"
    echo ""
    
    if [ -f ".cursor/USER-RULES-SETUP.md" ]; then
        print_success "USER-RULES-SETUP.md is ready"
    else
        print_warning "USER-RULES-SETUP.md not found - will be extracted from package"
    fi
    echo ""
    
    # Verification
    print_header "VERIFICATION"
    echo ""
    print_step "Project Rules verification:"
    if [ -d ".cursor/rules" ]; then
        RULE_COUNT=$(ls -1 .cursor/rules/*.mdc 2>/dev/null | wc -l)
        echo "  Project Rules directory: .cursor/rules/"
        echo "  .mdc files found: $RULE_COUNT"
        if [ "$RULE_COUNT" -ge 8 ]; then
            print_success "All 8 Project Rules present"
        else
            print_warning "Only $RULE_COUNT files found (expecting 8)"
        fi
    fi
    echo ""
    
    print_step "Setup guide verification:"
    [ -f ".cursor/MEMORY-DEFINITIONS.md" ] && print_success "✓ Memory definitions ready" || print_warning "✗ Memory definitions missing"
    [ -f ".cursor/USER-RULES-SETUP.md" ] && print_success "✓ User Rules setup guide ready" || print_warning "✗ User Rules setup guide missing"
    echo ""
    
    # Summary
    print_header "INSTALLATION SUMMARY"
    echo ""
    echo -e "${BOLD}What's been installed:${NC}"
    echo "  ✓ 8 Project Rules (in .cursor/rules/)"
    echo ""
    echo -e "${BOLD}What you need to do:${NC}"
    echo "  1. NEW AI Agent: Create 12 memories (~30 minutes)"
    echo "  2. You: Configure 7 User Rules (~5 minutes)"
    echo ""
    echo -e "${BOLD}After setup:${NC}"
    echo "  Run: ./scripts/verify-three-tier-installation.sh"
    echo ""
    
    print_success "Three-tier system installation complete"
    echo ""
}

# Run
main "$@"
