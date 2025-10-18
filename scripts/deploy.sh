#!/bin/bash
#
# deploy.sh - Deploy Context Engineering OS
# Version: 1.0.0
# Created: 2025-01-08
#
# This script deploys the complete Context Engineering OS including:
# - Folder structure (120+ folders)
# - Scripts installation
# - Templates installation
# - .cursorrules deployment
# - Initial files creation
#

set -euo pipefail

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Get script directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

echo ""
echo "========================================="
echo "Context Engineering OS Deployment"
echo "========================================="
echo ""
echo "Project Root: $PROJECT_ROOT"
echo ""

# Check if we're in the right directory
if [ ! -f "$PROJECT_ROOT/CURSORRULES-MEGALITH.md" ]; then
    echo -e "${RED}Error: CURSORRULES-MEGALITH.md not found${NC}"
    echo "Please run this script from the context-engineering-os directory"
    exit 1
fi

# Step 1: Create folder structure
echo -e "${BLUE}[1/5] Creating folder structure...${NC}"
if [ -f "$SCRIPT_DIR/create-folders.sh" ]; then
    bash "$SCRIPT_DIR/create-folders.sh"
    echo -e "${GREEN}✓ Folder structure created${NC}"
else
    echo -e "${YELLOW}⚠ create-folders.sh not found, skipping${NC}"
fi
echo ""

# Step 2: Install scripts
echo -e "${BLUE}[2/5] Installing scripts...${NC}"
if [ -f "$SCRIPT_DIR/install-scripts.sh" ]; then
    bash "$SCRIPT_DIR/install-scripts.sh"
    echo -e "${GREEN}✓ Scripts installed${NC}"
else
    echo -e "${YELLOW}⚠ install-scripts.sh not found, skipping${NC}"
fi
echo ""

# Step 3: Install templates
echo -e "${BLUE}[3/5] Installing templates...${NC}"
if [ -f "$SCRIPT_DIR/install-templates.sh" ]; then
    bash "$SCRIPT_DIR/install-templates.sh"
    echo -e "${GREEN}✓ Templates installed${NC}"
else
    echo -e "${YELLOW}⚠ install-templates.sh not found, skipping${NC}"
fi
echo ""

# Step 4: Deploy .cursorrules
echo -e "${BLUE}[4/5] Deploying .cursorrules...${NC}"
if [ -f "$PROJECT_ROOT/CURSORRULES-MEGALITH.md" ]; then
    # Deploy to workspace root (.kiro directory)
    WORKSPACE_ROOT="$(cd "$PROJECT_ROOT/../.." && pwd)"
    cp "$PROJECT_ROOT/CURSORRULES-MEGALITH.md" "$WORKSPACE_ROOT/.cursorrules"
    echo -e "${GREEN}✓ .cursorrules deployed to $WORKSPACE_ROOT/.cursorrules${NC}"
else
    echo -e "${RED}✗ CURSORRULES-MEGALITH.md not found${NC}"
    exit 1
fi
echo ""

# Step 5: Verify installation
echo -e "${BLUE}[5/5] Verifying installation...${NC}"
if [ -f "$SCRIPT_DIR/verify-installation.sh" ]; then
    bash "$SCRIPT_DIR/verify-installation.sh"
else
    echo -e "${YELLOW}⚠ verify-installation.sh not found, skipping verification${NC}"
fi
echo ""

echo "========================================="
echo -e "${GREEN}Deployment Complete!${NC}"
echo "========================================="
echo ""
echo "Next steps:"
echo "1. Review .cursorrules in workspace root"
echo "2. Run automated-maintenance.sh to check system health"
echo "3. Start using the system!"
echo ""
echo "For help, see: START-HERE-IMPLEMENTATION.md"
echo ""

exit 0
