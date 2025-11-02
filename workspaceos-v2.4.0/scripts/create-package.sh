#!/bin/bash
# create-package.sh - Create WorkspaceOS Distribution Package
# Purpose: Package validated export from prepare-release.sh into .tar.gz
# Usage: ./scripts/create-package.sh <version>
# Workflow: prepare-release.sh → validate → create-package.sh → dist/
# Updated: 2025-10-31

set -e

# Colors
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

# Get version from argument
VERSION="$1"

# Validate arguments
if [ -z "$VERSION" ]; then
  echo -e "${RED}❌ ERROR: Version number required${NC}"
  echo ""
  echo "Usage: ./scripts/create-package.sh <version>"
  echo "Example: ./scripts/create-package.sh 2.3.0"
  echo ""
  echo "Prerequisites:"
  echo "  1. Run: ./scripts/prepare-release.sh $VERSION"
  echo "  2. Verify export structure validated"
  echo "  3. Then run this script to create .tar.gz"
  echo ""
  exit 1
fi

# Validate version format
if ! [[ $VERSION =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
  echo -e "${RED}❌ ERROR: Invalid version format${NC}"
  echo "Expected: X.Y.Z (e.g., 2.3.0)"
  echo "Got: $VERSION"
  exit 1
fi

# Configuration
WORKSPACE_DIR="/Users/latifhorst/cursor projects/WorkspaceOS-1"
SOURCE_DIR="/tmp/WorkspaceOS-v${VERSION}-EXPORT"
OUTPUT_DIR="$WORKSPACE_DIR/dist"
PACKAGE_NAME="WorkspaceOS-v${VERSION}"

echo ""
echo -e "${BLUE}════════════════════════════════════════════════════════════${NC}"
echo -e "${BLUE}  Creating WorkspaceOS Distribution Package${NC}"
echo -e "${BLUE}════════════════════════════════════════════════════════════${NC}"
echo ""
echo "Version: v$VERSION"
echo "Source: $SOURCE_DIR"
echo "Output: $OUTPUT_DIR"
echo ""

# Verify source directory exists
if [ ! -d "$SOURCE_DIR" ]; then
  echo -e "${RED}❌ ERROR: Export directory not found${NC}"
  echo "Expected: $SOURCE_DIR"
  echo ""
  echo "Run prepare-release.sh first:"
  echo "  ./scripts/prepare-release.sh $VERSION"
  exit 1
fi

# Create output directory
mkdir -p "$OUTPUT_DIR"

# Step 1: Validate export structure
echo -e "${BLUE}[1/3] Validating export structure...${NC}"
cd "$SOURCE_DIR"

if [ -f "./scripts/validate-export-structure.sh" ]; then
    if ./scripts/validate-export-structure.sh; then
        echo -e "${GREEN}✓ Export structure validated${NC}"
    else
        echo -e "${RED}❌ Export validation failed${NC}"
        echo "Fix export structure before creating package"
        exit 1
    fi
else
    echo -e "${YELLOW}⚠ validate-export-structure.sh not found${NC}"
    echo "Proceeding with basic checks..."
    
    # Basic structure check
    if [ ! -d "scripts" ] || [ ! -d "knowledge" ] || [ ! -d ".cursor" ]; then
        echo -e "${RED}❌ Missing required directories${NC}"
        exit 1
    fi
    echo -e "${GREEN}✓ Basic structure present${NC}"
fi
echo ""

# Step 2: Create tar.gz package
echo -e "${BLUE}[2/3] Creating tar.gz archive...${NC}"

# Change to parent directory for packaging
cd /tmp

# Remove old package if exists
rm -f "$PACKAGE_NAME.tar.gz" 2>/dev/null || true

# Create package
tar -czf "$PACKAGE_NAME.tar.gz" "WorkspaceOS-v${VERSION}-EXPORT"

# Move to dist directory
mv "$PACKAGE_NAME.tar.gz" "$OUTPUT_DIR/"

SIZE=$(du -h "$OUTPUT_DIR/$PACKAGE_NAME.tar.gz" | cut -f1)
echo -e "${GREEN}✓ Package created: $SIZE${NC}"
echo ""

# Step 3: Create unpacked version in dist
echo -e "${BLUE}[3/3] Creating unpacked version...${NC}"

# Copy export to dist (unpacked)
UNPACKED_DIR="$OUTPUT_DIR/workspaceos-v$VERSION"
rm -rf "$UNPACKED_DIR" 2>/dev/null || true
cp -r "$SOURCE_DIR" "$UNPACKED_DIR"

echo -e "${GREEN}✓ Unpacked version created${NC}"
echo ""

# Summary
echo -e "${GREEN}════════════════════════════════════════════════════════════${NC}"
echo -e "${GREEN}✅ DISTRIBUTION PACKAGE COMPLETE${NC}"
echo -e "${GREEN}════════════════════════════════════════════════════════════${NC}"
echo ""
echo "Created:"
echo "  • $OUTPUT_DIR/$PACKAGE_NAME.tar.gz ($SIZE)"
echo "  • $OUTPUT_DIR/workspaceos-v$VERSION/ (unpacked)"
echo ""
echo "Next steps:"
echo "  1. Test package:"
echo "     cd /tmp && tar -xzf $OUTPUT_DIR/$PACKAGE_NAME.tar.gz"
echo "     cd WorkspaceOS-v${VERSION}-EXPORT && ./install.sh --dry-run"
echo ""
echo "  2. Deploy to GitHub (when ready)"
echo ""

exit 0
