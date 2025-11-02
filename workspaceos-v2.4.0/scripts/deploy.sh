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
if [ ! -f "$PROJECT_ROOT/README.md" ] || [ ! -f "$PROJECT_ROOT/SYSTEM-GUIDE.md" ]; then
    echo -e "${RED}Error: Not in WorkspaceOS export directory${NC}"
    echo "Please run this script from the exported WorkspaceOS package"
    exit 1
fi

# Step 1: Verify package structure
echo -e "${BLUE}[1/3] Verifying package structure...${NC}"
if [ -d "$PROJECT_ROOT/scripts" ] && [ -d "$PROJECT_ROOT/knowledge" ] && [ -d "$PROJECT_ROOT/.cursor" ]; then
    echo -e "${GREEN}✓ Package structure complete${NC}"
else
    echo -e "${RED}✗ Package structure incomplete${NC}"
    echo "Required directories: /scripts/, /knowledge/, /.cursor/"
    exit 1
fi
echo ""

# Step 2: Run installation script
echo -e "${BLUE}[2/3] Running installation...${NC}"
if [ -f "$PROJECT_ROOT/install.sh" ]; then
    bash "$PROJECT_ROOT/install.sh"
    echo -e "${GREEN}✓ Installation complete${NC}"
else
    echo -e "${RED}✗ install.sh not found${NC}"
    exit 1
fi
echo ""

# Step 3: Verify installation
echo -e "${BLUE}[3/3] Verifying installation...${NC}"
if [ -f "$SCRIPT_DIR/automated-maintenance.sh" ]; then
    echo "Running system health check..."
    bash "$SCRIPT_DIR/automated-maintenance.sh"
    echo -e "${GREEN}✓ System health verified${NC}"
else
    echo -e "${YELLOW}⚠ Health check skipped (automated-maintenance.sh not found)${NC}"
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
