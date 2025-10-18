#!/bin/bash

################################################################################
# Create Distribution Package
################################################################################
#
# Creates a distributable package of Context Engineering OS
#
# Usage: ./scripts/create-package.sh [options]
#
# Options:
#   --output DIR    Output directory (default: ./dist)
#   --version VER   Version number (default: from VERSION file or 2.0.0)
#   --format FMT    Package format: tar.gz, zip, both (default: tar.gz)
#
################################################################################

set -e

# Colors
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m'

# Configuration
OUTPUT_DIR="./dist"
VERSION="2.0.0"
FORMAT="tar.gz"
PACKAGE_NAME="context-engineering-os"

# Parse arguments
while [[ $# -gt 0 ]]; do
    case $1 in
        --output)
            OUTPUT_DIR="$2"
            shift 2
            ;;
        --version)
            VERSION="$2"
            shift 2
            ;;
        --format)
            FORMAT="$2"
            shift 2
            ;;
        *)
            echo "Unknown option: $1"
            exit 1
            ;;
    esac
done

echo -e "${BLUE}Creating Context Engineering OS Package${NC}"
echo "Version: $VERSION"
echo "Output: $OUTPUT_DIR"
echo "Format: $FORMAT"
echo ""

# Create output directory
mkdir -p "$OUTPUT_DIR"

# Create temporary staging directory
STAGING_DIR=$(mktemp -d)
PACKAGE_DIR="$STAGING_DIR/$PACKAGE_NAME"
mkdir -p "$PACKAGE_DIR"

echo -e "${BLUE}▶${NC} Copying files to staging directory..."

# Copy essential directories
cp -r personal-context "$PACKAGE_DIR/" 2>/dev/null || mkdir -p "$PACKAGE_DIR/personal-context"
cp -r knowledge "$PACKAGE_DIR/" 2>/dev/null || mkdir -p "$PACKAGE_DIR/knowledge"
cp -r projects "$PACKAGE_DIR/" 2>/dev/null || mkdir -p "$PACKAGE_DIR/projects"
cp -r templates "$PACKAGE_DIR/"
cp -r scripts "$PACKAGE_DIR/"
cp -r logs "$PACKAGE_DIR/" 2>/dev/null || mkdir -p "$PACKAGE_DIR/logs"
cp -r assets "$PACKAGE_DIR/" 2>/dev/null || mkdir -p "$PACKAGE_DIR/assets"

# Copy root files
cp install.sh "$PACKAGE_DIR/"
cp INSTALL-GUIDE.md "$PACKAGE_DIR/"
cp README.md "$PACKAGE_DIR/" 2>/dev/null || echo "# Context Engineering OS v$VERSION" > "$PACKAGE_DIR/README.md"

# Copy .cursorrules if it exists
if [ -f "artifacts/.cursorrules-enhanced" ]; then
    cp artifacts/.cursorrules-enhanced "$PACKAGE_DIR/.cursorrules"
elif [ -f ".cursorrules" ]; then
    cp .cursorrules "$PACKAGE_DIR/"
fi

# Make scripts executable
chmod +x "$PACKAGE_DIR/scripts/"*.sh
chmod +x "$PACKAGE_DIR/install.sh"

echo -e "${GREEN}✓${NC} Files copied"

# Create VERSION file
echo "$VERSION" > "$PACKAGE_DIR/VERSION"

# Create package
cd "$STAGING_DIR"

if [ "$FORMAT" = "tar.gz" ] || [ "$FORMAT" = "both" ]; then
    echo -e "${BLUE}▶${NC} Creating tar.gz package..."
    tar -czf "$PACKAGE_NAME-$VERSION.tar.gz" "$PACKAGE_NAME"
    mv "$PACKAGE_NAME-$VERSION.tar.gz" "$OUTPUT_DIR/"
    echo -e "${GREEN}✓${NC} Created: $OUTPUT_DIR/$PACKAGE_NAME-$VERSION.tar.gz"
fi

if [ "$FORMAT" = "zip" ] || [ "$FORMAT" = "both" ]; then
    echo -e "${BLUE}▶${NC} Creating zip package..."
    zip -r "$PACKAGE_NAME-$VERSION.zip" "$PACKAGE_NAME" > /dev/null
    mv "$PACKAGE_NAME-$VERSION.zip" "$OUTPUT_DIR/"
    echo -e "${GREEN}✓${NC} Created: $OUTPUT_DIR/$PACKAGE_NAME-$VERSION.zip"
fi

# Cleanup
rm -rf "$STAGING_DIR"

# Show package info
echo ""
echo -e "${GREEN}Package created successfully!${NC}"
echo ""
echo "Package details:"
if [ "$FORMAT" = "tar.gz" ] || [ "$FORMAT" = "both" ]; then
    SIZE=$(du -h "$OUTPUT_DIR/$PACKAGE_NAME-$VERSION.tar.gz" | cut -f1)
    echo "  • $PACKAGE_NAME-$VERSION.tar.gz ($SIZE)"
fi
if [ "$FORMAT" = "zip" ] || [ "$FORMAT" = "both" ]; then
    SIZE=$(du -h "$OUTPUT_DIR/$PACKAGE_NAME-$VERSION.zip" | cut -f1)
    echo "  • $PACKAGE_NAME-$VERSION.zip ($SIZE)"
fi
echo ""
echo "To test installation:"
echo "  cd /tmp"
echo "  tar -xzf $OUTPUT_DIR/$PACKAGE_NAME-$VERSION.tar.gz"
echo "  cd $PACKAGE_NAME"
echo "  ./install.sh --dry-run"
echo ""
