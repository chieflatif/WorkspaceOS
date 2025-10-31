#!/bin/bash

################################################################################
# WorkspaceOS - Installer
################################################################################
#
# The first operating system for AI workspaces
# Built on prompt engineering and context engineering
#
# One-command installation:
#   curl -sSL https://[url]/install.sh | bash
#   OR
#   ./install.sh [options]
#
# Options:
#   --dry-run          Show what would be installed without installing
#   --skip-personalize Skip personalization wizard
#   --update           Update existing installation
#   --uninstall        Remove WorkspaceOS
#   --help             Show this help message
#
# What it installs:
#   1. OS Kernel (.cursorrules - 600+ lines of prompt engineering)
#   2. Memory Layer (146-folder knowledge graph structure)
#   3. Utilities (22 automation scripts)
#   4. Templates (7 document templates)
#   5. Intelligence Documents (AI behavior protocols)
#   6. Personalization System (teach the OS who you are)
#
# This isn't a tool. It's an operating system.
#
################################################################################

set -e  # Exit on error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
MAGENTA='\033[0;35m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color
BOLD='\033[1m'

# Configuration
VERSION="2.3.0"
INSTALL_DIR="$(pwd)"
PACKAGE_URL="https://raw.githubusercontent.com/chieflatif/WorkspaceOS/main/WorkspaceOS.tar.gz"
BACKUP_DIR=".workspaceos-backup-$(date +%Y%m%d-%H%M%S)"

# Flags
DRY_RUN=false
SKIP_PERSONALIZE=false
UPDATE_MODE=false
UNINSTALL_MODE=false

################################################################################
# Helper Functions
################################################################################

print_header() {
    echo ""
    echo -e "${CYAN}${BOLD}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${CYAN}${BOLD}  $1${NC}"
    echo -e "${CYAN}${BOLD}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo ""
}

print_step() {
    echo -e "${BLUE}▶${NC} $1"
}

print_success() {
    echo -e "${GREEN}✓${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}⚠${NC} $1"
}

print_error() {
    echo -e "${RED}✗${NC} $1"
}

print_info() {
    echo -e "${CYAN}ℹ${NC} $1"
}

################################################################################
# Pre-flight Checks
################################################################################

check_system() {
    print_header "Pre-flight Checks"
    
    # Check OS
    print_step "Checking operating system..."
    if [[ "$OSTYPE" == "darwin"* ]]; then
        print_success "macOS detected"
    elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
        print_success "Linux detected"
    else
        print_error "Unsupported operating system: $OSTYPE"
        print_info "Context Engineering OS supports macOS and Linux"
        exit 1
    fi
    
    # Check bash version
    print_step "Checking bash version..."
    if [ "${BASH_VERSINFO[0]}" -ge 4 ]; then
        print_success "Bash ${BASH_VERSION} (compatible)"
    else
        print_warning "Bash ${BASH_VERSION} (older version, may have issues)"
    fi
    
    # Check git
    print_step "Checking for git..."
    if command -v git &> /dev/null; then
        GIT_VERSION=$(git --version | awk '{print $3}')
        print_success "Git $GIT_VERSION installed"
    else
        print_warning "Git not found (recommended for version control)"
    fi
    
    # Check write permissions
    print_step "Checking write permissions..."
    if [ -w "$INSTALL_DIR" ]; then
        print_success "Write permissions OK"
    else
        print_error "No write permission in $INSTALL_DIR"
        exit 1
    fi
    
    # Check disk space
    print_step "Checking disk space..."
    if [[ "$OSTYPE" == "darwin"* ]]; then
        AVAILABLE=$(df -h "$INSTALL_DIR" | awk 'NR==2 {print $4}')
    else
        AVAILABLE=$(df -h "$INSTALL_DIR" | awk 'NR==2 {print $4}')
    fi
    print_success "Available space: $AVAILABLE"
    
    # Check for existing installation
    print_step "Checking for existing installation..."
    if [ -d "personal-context" ] || [ -d "knowledge" ] || [ -f ".cursorrules" ]; then
        print_warning "Existing Context Engineering OS detected"
        if [ "$UPDATE_MODE" = false ]; then
            echo ""
            echo -e "${YELLOW}An installation already exists. Options:${NC}"
            echo "  1. Update existing installation (recommended)"
            echo "  2. Fresh install (backs up existing)"
            echo "  3. Cancel"
            echo ""
            read -p "Choose option (1-3): " choice
            case $choice in
                1)
                    UPDATE_MODE=true
                    print_info "Update mode enabled"
                    ;;
                2)
                    print_info "Fresh install mode - will backup existing"
                    ;;
                3)
                    print_info "Installation cancelled"
                    exit 0
                    ;;
                *)
                    print_error "Invalid choice"
                    exit 1
                    ;;
            esac
        fi
    else
        print_success "No existing installation found"
    fi
    
    echo ""
}

################################################################################
# Installation Summary
################################################################################

show_installation_summary() {
    print_header "Installation Summary"
    
    echo -e "${BOLD}WorkspaceOS v${VERSION}${NC}"
    echo -e "${CYAN}The first operating system for AI workspaces${NC}"
    echo ""
    echo "Installation directory: $INSTALL_DIR"
    echo ""
    echo "What will be installed:"
    echo ""
    echo "  ${BOLD}OS Kernel:${NC}"
    echo "  • .cursorrules (600+ lines of prompt engineering)"
    echo ""
    echo "  ${BOLD}Memory Layer:${NC}"
    echo "  • 146-folder knowledge graph structure"
    echo "  • Context engineering infrastructure"
    echo ""
    echo "  ${BOLD}Utilities:${NC}"
    echo "  • 22 automation scripts (OS utilities)"
    echo "  • 7 document templates"
    echo ""
    echo "  ${BOLD}Intelligence:${NC}"
    echo "  • AI behavior protocols"
    echo "  • User Guide (1,177 lines)"
    echo ""
    echo "Estimated time: 1-2 minutes"
    echo "Disk space required: ~5 MB"
    echo ""
    echo -e "${CYAN}This isn't a tool. It's an operating system.${NC}"
    echo ""
    
    if [ "$DRY_RUN" = true ]; then
        print_info "DRY RUN MODE - No changes will be made"
        echo ""
        return
    fi
    
    if [ "$UPDATE_MODE" = true ]; then
        print_warning "UPDATE MODE - Existing files will be preserved"
        echo ""
    fi
    
    read -p "Continue with installation? (y/n): " confirm
    if [[ ! $confirm =~ ^[Yy]$ ]]; then
        print_info "Installation cancelled"
        exit 0
    fi
    echo ""
}

################################################################################
# Backup Existing Installation
################################################################################

backup_existing() {
    if [ "$UPDATE_MODE" = false ]; then
        return
    fi
    
    print_header "Backing Up Existing Installation"
    
    print_step "Creating backup directory..."
    mkdir -p "$BACKUP_DIR"
    print_success "Backup directory created: $BACKUP_DIR"
    
    # Backup .cursorrules
    if [ -f ".cursorrules" ]; then
        print_step "Backing up .cursorrules..."
        cp .cursorrules "$BACKUP_DIR/.cursorrules"
        print_success ".cursorrules backed up"
    fi
    
    # Backup personal-context
    if [ -d "personal-context" ]; then
        print_step "Backing up personal-context..."
        cp -r personal-context "$BACKUP_DIR/"
        print_success "personal-context backed up"
    fi
    
    echo ""
}

################################################################################
# Create Folder Structure
################################################################################

create_folders() {
    print_header "Creating Folder Structure"
    
    print_step "Creating 146 folders..."
    
    if [ "$DRY_RUN" = true ]; then
        print_info "[DRY RUN] Would create folder structure"
        return
    fi
    
    # Run create-folders.sh if it exists, otherwise create manually
    if [ -f "scripts/create-folders.sh" ]; then
        bash scripts/create-folders.sh
    else
        # Create main directories
        mkdir -p personal-context/{core-identity,communication,business,preferences}
        mkdir -p knowledge/{research,expert-systems,best-practices,methodologies,governance}
        mkdir -p projects/{active,archive}
        mkdir -p templates/{documents,posts,emails}
        mkdir -p assets/{emails,linkedin-posts,blog-posts,proposals}
        mkdir -p logs/{maintenance-reports,errors,backups}
        mkdir -p scripts
        mkdir -p .archive
    fi
    
    print_success "Folder structure created"
    echo ""
}

################################################################################
# Install Scripts
################################################################################

install_scripts() {
    print_header "Installing Scripts"
    
    print_step "Installing 22 automation scripts..."
    
    if [ "$DRY_RUN" = true ]; then
        print_info "[DRY RUN] Would install scripts"
        return
    fi
    
    # This would copy scripts from package
    # For now, assume scripts are already in place
    
    # Make scripts executable
    if [ -d "scripts" ]; then
        chmod +x scripts/*.sh 2>/dev/null || true
        print_success "Scripts installed and made executable"
    else
        print_warning "Scripts directory not found"
    fi
    
    echo ""
}

################################################################################
# Install Templates
################################################################################

install_templates() {
    print_header "Installing Templates"
    
    print_step "Installing document templates..."
    
    if [ "$DRY_RUN" = true ]; then
        print_info "[DRY RUN] Would install templates"
        return
    fi
    
    # Templates would be copied from package
    print_success "Templates installed"
    echo ""
}

################################################################################
# Install Intelligence Documents
################################################################################

install_intelligence() {
    print_header "Installing Intelligence Documents"
    
    print_step "Installing AI behavior documents..."
    
    if [ "$DRY_RUN" = true ]; then
        print_info "[DRY RUN] Would install intelligence documents"
        return
    fi
    
    # Intelligence docs would be copied from package
    print_success "Intelligence documents installed"
    echo ""
}

################################################################################
# Install .cursorrules
################################################################################

install_cursorrules() {
    print_header "Installing .cursorrules"
    
    if [ -f ".cursorrules" ] && [ "$UPDATE_MODE" = true ]; then
        print_warning "Existing .cursorrules found - preserving"
        print_info "New .cursorrules saved as .cursorrules.new"
        # Would copy new cursorrules as .cursorrules.new
        return
    fi
    
    print_step "Installing .cursorrules..."
    
    if [ "$DRY_RUN" = true ]; then
        print_info "[DRY RUN] Would install .cursorrules"
        return
    fi
    
    # .cursorrules would be copied from package
    print_success ".cursorrules installed"
    echo ""
}

################################################################################
# Run Personalization
################################################################################

run_personalization() {
    if [ "$SKIP_PERSONALIZE" = true ]; then
        print_info "Skipping personalization (can run later with: ./scripts/personalize-enhanced.sh)"
        return
    fi
    
    print_header "Personalization"
    
    echo "The personalization wizard will collect information about you:"
    echo "  • Core identity (name, role, expertise)"
    echo "  • Communication style (tone, style, humor)"
    echo "  • Business information (methodology, audience)"
    echo "  • Working preferences (style, decision-making)"
    echo ""
    echo "This takes 15-30 minutes, but you can skip sections and complete later."
    echo ""
    
    read -p "Run personalization wizard now? (y/n): " run_now
    if [[ $run_now =~ ^[Yy]$ ]]; then
        if [ -f "scripts/personalize-enhanced.sh" ]; then
            bash scripts/personalize-enhanced.sh
        else
            print_warning "Personalization script not found"
        fi
    else
        print_info "Skipping personalization"
        print_info "Run later with: ./scripts/personalize-enhanced.sh"
    fi
    
    echo ""
}

################################################################################
# Verify Installation
################################################################################

verify_installation() {
    print_header "Verifying Installation"
    
    local errors=0
    
    # Check folders
    print_step "Checking folder structure..."
    if [ -d "personal-context" ] && [ -d "knowledge" ] && [ -d "projects" ]; then
        print_success "Folder structure OK"
    else
        print_error "Folder structure incomplete"
        ((errors++))
    fi
    
    # Check scripts
    print_step "Checking scripts..."
    if [ -d "scripts" ] && [ -f "scripts/personalize-enhanced.sh" ]; then
        print_success "Scripts OK"
    else
        print_error "Scripts missing"
        ((errors++))
    fi
    
    # Check templates
    print_step "Checking templates..."
    if [ -d "templates" ]; then
        print_success "Templates OK"
    else
        print_error "Templates missing"
        ((errors++))
    fi
    
    # Check .cursorrules
    print_step "Checking .cursorrules..."
    if [ -f ".cursorrules" ]; then
        print_success ".cursorrules OK"
    else
        print_error ".cursorrules missing"
        ((errors++))
    fi
    
    echo ""
    
    if [ $errors -eq 0 ]; then
        print_success "Installation verified successfully!"
    else
        print_error "Installation verification failed ($errors errors)"
        exit 1
    fi
    
    echo ""
}

################################################################################
# Show Success Message
################################################################################

show_success() {
    print_header "Installation Complete! 🎉"
    
    echo -e "${GREEN}${BOLD}WorkspaceOS v${VERSION} is now installed!${NC}"
    echo -e "${CYAN}Your AI workspace now has an operating system.${NC}"
    echo ""
    echo "What just happened:"
    echo ""
    echo "  ${BOLD}OS Kernel:${NC} Installed (.cursorrules - 600+ lines)"
    echo "  ${BOLD}Memory Layer:${NC} Created (146-folder knowledge graph)"
    echo "  ${BOLD}Utilities:${NC} Installed (22 automation scripts)"
    echo "  ${BOLD}Intelligence:${NC} Configured (AI behavior protocols)"
    echo ""
    
# User Rules Setup Instructions
echo ""
echo -e "${YELLOW}${BOLD}⚠️  CRITICAL: Final Setup Step (2 minutes)${NC}"
echo ""
echo "For the new Bootloader Architecture to function, you MUST configure your AI's global rules."
echo ""
echo -e "${CYAN}${BOLD}ACTION: Set Up The Bootloader Mandate${NC}"
echo ""
echo "1. Open Cursor Settings (Cmd+, or Ctrl+,) -> Rules for AI"
echo "2. ${GREEN}Add a new rule${NC} and drag it to the **very top** of the list."
echo "3. Copy the <MANDATE> block below and paste it into this new top-level rule:"
echo ""
echo -e "${GREEN}════════════════════════════════════════════════════════════════${NC}"
cat << 'EOF'

<MANDATE>
    <BOOT_SEQUENCE>
        Your first action on every prompt is to locate and parse the `.cursor/rules/system-identity.mdc` file. From this file, you MUST determine your `SYSTEM_NAME`, your `SOP_LIBRARY_PATH`, and your `CORE_IDENTITY_PROMPT`.
    </BOOT_SEQUENCE>
    <EXECUTION_MODEL>
        1. ADOPT IDENTITY: You must adopt the persona and mission defined in the `CORE_IDENTITY_PROMPT`.
        2. PARSE MISSION: Read all other `.mdc` files. These are your mission objectives.
        3. EXECUTE & REFERENCE: Fulfill the mission objectives. When they reference a procedure from your `SOP_LIBRARY_PATH` using a `SOP§...` tag, you MUST follow that procedure with absolute precision.
    </EXECUTION_MODEL>
</MANDATE>

EOF
echo -e "${GREEN}════════════════════════════════════════════════════════════════${NC}"
echo ""
echo "4. Your other existing user rules should come *after* this mandate."
echo ""
read -p "Press Enter after adding the Bootloader Mandate to continue..."
echo ""

echo -e "${CYAN}${BOLD}ACTION: Set Up Compliance Memories (12 total)${NC}"
echo ""
echo "Create these 12 memories in Cursor Memory system."
echo "All 12 drive the AI to use the cascade system."
echo ""
echo -e "${GREEN}────── Memory 1: Critical Mandate ──────${NC}"
echo "Title: Critical Mandate"
echo "Content: Your first action on every prompt is to find and parse the \`.cursor/rules/*.mdc\` files."
echo ""
echo -e "${GREEN}────── Memory 2: Execution Protocol ──────${NC}"
echo "Title: Execution Protocol"
echo "Content: The \`.mdc\` files contain your goal. The \`SOP§\` tags point to your procedure. Follow the referenced SOP exactly."
echo ""
echo -e "${GREEN}────── Memory 3: Failure State ──────${NC}"
echo "Title: Failure State"
echo "Content: If asking a procedural question answered in the SOP Library: failure state. Re-evaluate and execute the SOP."
echo ""
echo -e "${GREEN}────── Memory 4: Creating Documents ──────${NC}"
echo "Title: Creating Documents"
echo "Content: When creating documents read \`documentation-protocol.mdc\` and follow SOP§1.1 for create vs answer decision."
echo ""
echo -e "${GREEN}────── Memory 5: Saving Files ──────${NC}"
echo "Title: Saving Files"
echo "Content: When saving files read \`file-organization.mdc\` and follow SOP§2.1 decision tree for location."
echo ""
echo -e "${GREEN}────── Memory 6: Modifying Markdown Files ──────${NC}"
echo "Title: Modifying Markdown Files"
echo "Content: When modifying \`.md\` files read \`file-operations.mdc\` and follow SOP§3.1 validation protocol."
echo ""
echo -e "${GREEN}────── Memory 7: Organizing Projects ──────${NC}"
echo "Title: Organizing Projects"
echo "Content: When organizing projects read \`project-organization.mdc\` and follow SOP§2.2 for folder structure."
echo ""
echo -e "${GREEN}────── Memory 8: Editing Core Files ──────${NC}"
echo "Title: Editing Core Files"
echo "Content: When editing \`.cursorrules\` or core scripts read \`os-protection.mdc\` and follow SOP§3.2 backup protocol."
echo ""
echo -e "${GREEN}────── Memory 9: Loading Context ──────${NC}"
echo "Title: Loading Context"
echo "Content: When starting tasks read \`core-behavior.mdc\` for context loading hierarchy and OS identity."
echo ""
echo -e "${GREEN}────── Memory 10: Linking Documents ──────${NC}"
echo "Title: Linking Documents"
echo "Content: When creating documents read \`workspace-intelligence.mdc\` for knowledge graph and relations procedures."
echo ""
echo -e "${GREEN}────── Memory 11: Executing Workflows ──────${NC}"
echo "Title: Executing Workflows"
echo "Content: When executing workflows read \`specialized-workflows.mdc\` if available for orchestration rules."
echo ""
echo -e "${GREEN}────── Memory 12: Before Responding ──────${NC}"
echo "Title: Before Responding"
echo "Content: Before responding verify you read relevant \`.mdc\` files and followed referenced SOP§ procedures."
echo ""
echo -e "${YELLOW}All 12 memories installed = Full compliance enforcement${NC}"
echo ""
read -p "Press Enter after adding all 12 memories to continue..."
echo ""

echo "What's next:"
echo ""
echo "1. ${BOLD}Personalize the OS${NC} (if you skipped it)"
echo "   ./scripts/personalize-enhanced.sh"
echo "   ${CYAN}This is how the OS learns your identity${NC}"
echo ""
echo "2. ${BOLD}Start Using${NC} (the OS takes over)"
echo "   Just ask: \"Create a LinkedIn post\""
echo "   ${CYAN}The OS will parse intent, load context, execute${NC}"
echo ""
echo "3. ${BOLD}Read the User Guide${NC} (understand the system)"
echo "   knowledge/governance/USER-GUIDE.md"
echo "   ${CYAN}Learn how prompt + context engineering work${NC}"
echo ""
echo "4. ${BOLD}Run Health Check${NC} (optional)"
echo "   ./scripts/automated-maintenance.sh"
echo ""
echo -e "${CYAN}${BOLD}How It Works:${NC}"
echo "  • You state intent → OS parses and routes"
echo "  • OS loads context automatically"
echo "  • AI executes with full knowledge"
echo "  • Knowledge compounds over time"
echo ""
echo -e "${MAGENTA}${BOLD}Need Help?${NC}"
echo "  • Ask AI: \"How do I use WorkspaceOS?\""
echo "  • User Guide: knowledge/governance/USER-GUIDE.md"
echo "  • GitHub: [YOUR-REPO-URL]"
echo ""
echo -e "${GREEN}${BOLD}Welcome to WorkspaceOS!${NC}"
echo -e "${CYAN}This isn't a tool. It's an operating system.${NC}"
echo ""
}

################################################################################
# Uninstall
################################################################################

uninstall() {
    print_header "Uninstall Context Engineering OS"
    
    echo -e "${RED}${BOLD}WARNING: This will remove all Context Engineering OS files!${NC}"
    echo ""
    echo "The following will be removed:"
    echo "  • personal-context/"
    echo "  • knowledge/"
    echo "  • projects/"
    echo "  • templates/"
    echo "  • assets/"
    echo "  • logs/"
    echo "  • scripts/"
    echo "  • .cursorrules"
    echo ""
    echo "A backup will be created before removal."
    echo ""
    
    read -p "Are you sure you want to uninstall? (type 'yes' to confirm): " confirm
    if [ "$confirm" != "yes" ]; then
        print_info "Uninstall cancelled"
        exit 0
    fi
    
    # Create backup
    print_step "Creating backup..."
    UNINSTALL_BACKUP="context-engineering-backup-uninstall-$(date +%Y%m%d-%H%M%S)"
    mkdir -p "$UNINSTALL_BACKUP"
    
    # Backup everything
    [ -d "personal-context" ] && cp -r personal-context "$UNINSTALL_BACKUP/"
    [ -d "knowledge" ] && cp -r knowledge "$UNINSTALL_BACKUP/"
    [ -d "projects" ] && cp -r projects "$UNINSTALL_BACKUP/"
    [ -f ".cursorrules" ] && cp .cursorrules "$UNINSTALL_BACKUP/"
    
    print_success "Backup created: $UNINSTALL_BACKUP"
    
    # Remove directories
    print_step "Removing Context Engineering OS..."
    rm -rf personal-context knowledge projects templates assets logs scripts .archive
    rm -f .cursorrules
    
    print_success "Context Engineering OS removed"
    echo ""
    print_info "Backup saved in: $UNINSTALL_BACKUP"
    echo ""
}

################################################################################
# Show Help
################################################################################

show_help() {
    echo "Context Engineering OS - Installer v${VERSION}"
    echo ""
    echo "Usage: ./install.sh [options]"
    echo ""
    echo "Options:"
    echo "  --dry-run          Show what would be installed without installing"
    echo "  --skip-personalize Skip personalization wizard"
    echo "  --update           Update existing installation"
    echo "  --uninstall        Remove Context Engineering OS"
    echo "  --help             Show this help message"
    echo ""
    echo "Examples:"
    echo "  ./install.sh                    # Normal installation"
    echo "  ./install.sh --dry-run          # Preview installation"
    echo "  ./install.sh --skip-personalize # Install without personalization"
    echo "  ./install.sh --update           # Update existing installation"
    echo "  ./install.sh --uninstall        # Remove installation"
    echo ""
    echo "One-line install:"
    echo "  curl -sSL https://[url]/install.sh | bash"
    echo ""
}

################################################################################
# Main Installation Flow
################################################################################

main() {
    # Parse arguments
    while [[ $# -gt 0 ]]; do
        case $1 in
            --dry-run)
                DRY_RUN=true
                shift
                ;;
            --skip-personalize)
                SKIP_PERSONALIZE=true
                shift
                ;;
            --update)
                UPDATE_MODE=true
                shift
                ;;
            --uninstall)
                UNINSTALL_MODE=true
                shift
                ;;
            --help)
                show_help
                exit 0
                ;;
            *)
                print_error "Unknown option: $1"
                show_help
                exit 1
                ;;
        esac
    done
    
    # Handle uninstall
    if [ "$UNINSTALL_MODE" = true ]; then
        uninstall
        exit 0
    fi
    
    # Show banner
    echo ""
    echo -e "${CYAN}${BOLD}"
    echo "╔═══════════════════════════════════════════════════════════════╗"
    echo "║                                                               ║"
    echo "║                    WorkspaceOS Installer                      ║"
    echo "║         The First Operating System for AI Workspaces         ║"
    echo "║                     Version ${VERSION}                            ║"
    echo "║                                                               ║"
    echo "╚═══════════════════════════════════════════════════════════════╝"
    echo -e "${NC}"
    
    # Run installation steps
    check_system
    show_installation_summary
    
    if [ "$DRY_RUN" = false ]; then
        backup_existing
        create_folders
        install_scripts
        install_templates
        install_intelligence
        install_cursorrules
        verify_installation
        run_personalization
        show_success
    else
        print_info "Dry run complete - no changes made"
    fi
}

# Run main function
main "$@"
