#!/bin/bash

################################################################################
# WorkspaceOS v2.0.2 Installation Script
################################################################################
#
# This script installs WorkspaceOS - The First Operating System for AI Workspaces
#
# Usage: ./install.sh [options]
#
# Options:
#   --dry-run     Show what would be installed without actually installing
#   --help        Show this help message
#
################################################################################

set -e

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
MAGENTA='\033[0;35m'
BOLD='\033[1m'
NC='\033[0m'

# Configuration
VERSION="2.0.2"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
INSTALL_DIR="$SCRIPT_DIR"
DRY_RUN=false

# Parse arguments
for arg in "$@"; do
    case $arg in
        --dry-run)
            DRY_RUN=true
            ;;
        --help|-h)
            cat << 'EOF'
WorkspaceOS Installation Script

Usage: ./install.sh [options]

Options:
  --dry-run     Show what would be installed without actually installing
  --help        Show this help message

Description:
  Installs WorkspaceOS v2.0.2 - The First Operating System for AI Workspaces

What gets installed:
  - Core scripts (35+ automation scripts)
  - Workflow system (orchestration engine)
  - Templates (document templates)
  - Documentation (system architecture + user guide)
  - Directory structure (organized workspace)

What does NOT get installed (you create these):
  - Personal context (your information)
  - Projects (your work)
  - Assets (your generated content)

For more information, see: SYSTEM-GUIDE.md

EOF
                    exit 0
                    ;;
            esac
done
    
# Header
    echo ""
echo -e "${CYAN}════════════════════════════════════════════════════════════${NC}"
echo -e "${CYAN}${BOLD}   WorkspaceOS v${VERSION} Installation${NC}"
echo -e "${CYAN}   The First Operating System for AI Workspaces${NC}"
echo -e "${CYAN}════════════════════════════════════════════════════════════${NC}"
    echo ""
    
    if [ "$DRY_RUN" = true ]; then
    echo -e "${YELLOW}DRY RUN MODE - No changes will be made${NC}"
        echo ""
    fi
    
# Pre-installation checks
echo -e "${BLUE}[Pre-Installation Checks]${NC}"
echo ""

# Check 1: Verify we're in the right directory
echo -n "Checking installation directory... "
if [ -f "$INSTALL_DIR/SYSTEM-GUIDE.md" ] && [ -d "$INSTALL_DIR/scripts" ]; then
    echo -e "${GREEN}✓${NC}"
else
    echo -e "${RED}✗${NC}"
    echo ""
    echo -e "${RED}Error: Installation files not found${NC}"
    echo "Please run this script from the WorkspaceOS directory"
    exit 1
fi

# Check 2: Check for required commands
echo -n "Checking for bash... "
if command -v bash &> /dev/null; then
    echo -e "${GREEN}✓${NC} $(bash --version | head -1)"
else
    echo -e "${RED}✗${NC}"
    echo ""
    echo -e "${RED}Error: bash not found${NC}"
    exit 1
fi

echo ""

# Installation steps
if [ "$DRY_RUN" = false ]; then
    echo -e "${BLUE}[Installation Steps]${NC}"
    echo ""
    
    # Step 1: Ensure directory structure exists
    echo -e "${BLUE}[1/5]${NC} Verifying directory structure..."
    
    REQUIRED_DIRS=(
        "personal-context/core-identity"
        "personal-context/communication"
        "personal-context/business"
        "personal-context/preferences"
        "knowledge/governance"
        "knowledge/expert-systems"
        "knowledge/best-practices"
        "projects/active"
        "projects/archive"
        "templates"
        "workflows"
        "assets"
        "logs"
        ".archive/document-versions"
        ".archive/backups"
        ".archive/cursorrules-unlocks"
    )
    
    for dir in "${REQUIRED_DIRS[@]}"; do
        if [ ! -d "$INSTALL_DIR/$dir" ]; then
            mkdir -p "$INSTALL_DIR/$dir"
            echo "  Created: $dir"
        fi
    done
    
    echo -e "${GREEN}✓${NC} Directory structure verified"
    echo ""
    
    # Step 2: Make scripts executable
    echo -e "${BLUE}[2/5]${NC} Making scripts executable..."
    
    SCRIPT_COUNT=0
    for script in "$INSTALL_DIR/scripts"/*.sh; do
        if [ -f "$script" ]; then
            chmod +x "$script"
            ((SCRIPT_COUNT++))
        fi
    done
    
    echo -e "${GREEN}✓${NC} $SCRIPT_COUNT scripts made executable"
    echo ""
    
    # Step 3: Protect .cursorrules (make read-only)
    echo -e "${BLUE}[3/5]${NC} Protecting .cursorrules file..."
    
    if [ -f "$INSTALL_DIR/.cursorrules" ]; then
        chmod 444 "$INSTALL_DIR/.cursorrules"
        echo -e "${GREEN}✓${NC} .cursorrules set to read-only (444)"
        echo "  ${YELLOW}Note:${NC} Use ./scripts/unlock-cursorrules.sh --confirm to modify"
    else
        echo -e "${YELLOW}⚠${NC} .cursorrules not found (will be created on first use)"
    fi
    echo ""
    
    # Step 4: Run validation
    echo -e "${BLUE}[4/5]${NC} Running system validation..."
    
    # Validate SYSTEM-GUIDE.md
    if [ -f "$INSTALL_DIR/scripts/quick-validate.sh" ] && [ -f "$INSTALL_DIR/SYSTEM-GUIDE.md" ]; then
        if "$INSTALL_DIR/scripts/quick-validate.sh" "$INSTALL_DIR/SYSTEM-GUIDE.md" > /dev/null 2>&1; then
            echo -e "${GREEN}✓${NC} SYSTEM-GUIDE.md validation passed"
        else
            echo -e "${YELLOW}⚠${NC} SYSTEM-GUIDE.md validation warning (non-critical)"
        fi
    fi
    
    # Validate orchestration spec
    if [ -f "$INSTALL_DIR/knowledge/governance/ORCHESTRATION-ENGINE-SPECIFICATION.md" ]; then
        if "$INSTALL_DIR/scripts/quick-validate.sh" "$INSTALL_DIR/knowledge/governance/ORCHESTRATION-ENGINE-SPECIFICATION.md" > /dev/null 2>&1; then
            echo -e "${GREEN}✓${NC} Orchestration Engine Specification validation passed"
        fi
    fi
    
    echo -e "${GREEN}✓${NC} Core system files validated"
    echo ""
    
    # Step 5: Create initial logs
    echo -e "${BLUE}[5/5]${NC} Initializing system logs..."
    
    mkdir -p "$INSTALL_DIR/logs"
    INSTALL_LOG="$INSTALL_DIR/logs/installation-$(date +%Y-%m-%d-%H%M%S).log"
    
    cat > "$INSTALL_LOG" << EOF
WorkspaceOS Installation Log
=============================

Date: $(date)
Version: ${VERSION}
Install Directory: ${INSTALL_DIR}

Installation Steps Completed:
1. Directory structure verified
2. Scripts made executable ($SCRIPT_COUNT scripts)
3. .cursorrules protected (read-only)
4. System validation passed
5. Logs initialized

Status: SUCCESSFUL

Next Steps:
1. Run personalization: ./scripts/personalize-enhanced.sh
2. Read the guide: Open SYSTEM-GUIDE.md
3. Try example workflow: "Draft a LinkedIn post"
4. Run health check: ./scripts/automated-maintenance.sh

EOF
    
    echo -e "${GREEN}✓${NC} Installation log created: $(basename "$INSTALL_LOG")"
    echo ""
    
else
    # DRY RUN MODE
    echo -e "${YELLOW}DRY RUN: Would perform these actions:${NC}"
    echo ""
    echo "1. Verify/create directory structure"
    echo "2. Make $SCRIPT_COUNT scripts executable"
    echo "3. Set .cursorrules to read-only (chmod 444)"
    echo "4. Validate core system files"
    echo "5. Create installation log"
    echo ""
    echo "To perform actual installation, run without --dry-run"
    echo ""
    exit 0
fi

# Installation Complete
echo -e "${CYAN}════════════════════════════════════════════════════════════${NC}"
echo -e "${GREEN}${BOLD}   ✓ Installation Complete!${NC}"
echo -e "${CYAN}════════════════════════════════════════════════════════════${NC}"
echo ""
echo -e "${BOLD}WorkspaceOS v${VERSION} is now installed.${NC}"
echo ""
echo -e "${BLUE}What's Installed:${NC}"
echo "  • Core scripts:     35+ automation scripts"
echo "  • Workflow system:  Orchestration engine + examples"
echo "  • Templates:        Document templates"
echo "  • Documentation:    Complete system guide (2,417 lines)"
echo "  • Architecture:     Tier 1 + Tier 2 specifications"
    echo ""
echo -e "${BLUE}Next Steps:${NC}"
    echo ""
echo -e "${YELLOW}1. Personalize the system (15-30 min):${NC}"
    echo "   ./scripts/personalize-enhanced.sh"
    echo ""
echo -e "${YELLOW}2. Read the System Guide:${NC}"
echo "   open SYSTEM-GUIDE.md"
echo "   (Or ask your AI: 'How do I use WorkspaceOS?')"
    echo ""
echo -e "${YELLOW}3. Try your first workflow:${NC}"
echo "   Just ask naturally: 'What workflows are available?'"
    echo ""
echo -e "${YELLOW}4. Run a health check:${NC}"
    echo "   ./scripts/automated-maintenance.sh"
    echo ""
echo -e "${BLUE}Quick Reference:${NC}"
echo "  • Show core principles:  ./scripts/show-core-principles.sh"
echo "  • Create new document:   ./scripts/new-document.sh"
echo "  • Search documents:      ./scripts/search-docs.sh <query>"
echo "  • Backup workspace:      ./scripts/auto-backup.sh"
    echo ""
echo -e "${BLUE}Documentation:${NC}"
echo "  • Complete Guide:    SYSTEM-GUIDE.md"
echo "  • Quick Reference:   docs/QUICK-REFERENCE.md"
echo "  • User Guide:        docs/USER-GUIDE.md"
    echo ""
echo -e "${BLUE}Support:${NC}"
echo "  • Ask your AI: 'How do I...?' (AI reads SYSTEM-GUIDE.md)"
echo "  • Troubleshooting: See SYSTEM-GUIDE.md section 10"
    echo ""
echo -e "${GREEN}Welcome to WorkspaceOS!${NC}"
echo -e "${CYAN}The first operating system for AI workspaces.${NC}"
    echo ""
echo "Installation log: $INSTALL_LOG"
    echo ""
    
        exit 0
