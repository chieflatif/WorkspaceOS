#!/bin/bash
# safe-document-edit.sh - Safely edit a document with automatic versioning
# Version: 1.0.0
# Created: 2025-10-15
# Purpose: Wrapper for AI agents to safely edit documents with automatic archiving

set -euo pipefail

# Configuration
WORKSPACE_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SCRIPT_DIR="$WORKSPACE_ROOT/scripts"

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
BLUE='\033[0;34m'
NC='\033[0m'

# Function to show usage
show_usage() {
    echo "Safe Document Edit - Edit documents with automatic versioning"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo ""
    echo "Usage: $0 <file-path>"
    echo ""
    echo "This script:"
    echo "  1. Archives the current version of the document"
    echo "  2. Allows the AI agent to make changes"
    echo "  3. Validates the changes"
    echo "  4. Provides revert capability if needed"
    echo ""
    echo "Example:"
    echo "  $0 assets/vibeos-final-recommendations.md"
    echo ""
    echo "After editing, you can:"
    echo "  - List versions: ./scripts/archive-document-version.sh list <file>"
    echo "  - Restore version: ./scripts/archive-document-version.sh restore <archive> <file>"
}

# Validate arguments
if [ $# -eq 0 ] || [ "${1:-}" == "help" ] || [ "${1:-}" == "--help" ] || [ "${1:-}" == "-h" ]; then
    show_usage
    exit 0
fi

FILE_PATH="$1"

# Validate file exists
if [ ! -f "$FILE_PATH" ]; then
    echo -e "${RED}✗ File not found: $FILE_PATH${NC}"
    exit 1
fi

echo "========================================="
echo "Safe Document Edit"
echo "========================================="
echo ""
echo "File: $FILE_PATH"
echo ""

# Step 1: Archive current version
echo -e "${BLUE}[1/3] Archiving current version...${NC}"
if "$SCRIPT_DIR/archive-document-version.sh" archive "$FILE_PATH"; then
    echo -e "${GREEN}✓ Version archived${NC}"
else
    echo -e "${RED}✗ Failed to archive version${NC}"
    echo "Aborting edit for safety"
    exit 1
fi
echo ""

# Step 2: Show file info
echo -e "${BLUE}[2/3] Current file info:${NC}"
echo "  Size: $(ls -lh "$FILE_PATH" | awk '{print $5}')"
echo "  Lines: $(wc -l < "$FILE_PATH")"
echo "  Last modified: $(stat -f "%Sm" -t "%Y-%m-%d %H:%M:%S" "$FILE_PATH" 2>/dev/null || stat -c "%y" "$FILE_PATH" 2>/dev/null | cut -d'.' -f1)"
echo ""

# Step 3: Confirm safety net in place
echo -e "${BLUE}[3/3] Safety net active${NC}"
echo -e "${GREEN}✓ Ready for AI to make changes${NC}"
echo ""
echo "To revert changes if needed:"
echo "  1. List versions:"
echo "     ./scripts/archive-document-version.sh list $FILE_PATH"
echo ""
echo "  2. Restore a version:"
echo "     ./scripts/archive-document-version.sh restore <archive-path> $FILE_PATH"
echo ""

# Show recent versions of this document
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "Recent versions of this document:"
"$SCRIPT_DIR/archive-document-version.sh" list "$FILE_PATH" | tail -5
echo ""

exit 0
