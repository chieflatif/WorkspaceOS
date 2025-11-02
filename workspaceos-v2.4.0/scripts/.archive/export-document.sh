#!/bin/bash

# Export Document - Convert markdown to professional formats
# Usage: ./scripts/export-document.sh <input.md> [format]
# Formats: pdf, docx, html, all (default: all)

set -e

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Check if pandoc is installed
if ! command -v pandoc &> /dev/null; then
    echo -e "${RED}✗ Pandoc not installed${NC}"
    echo "Installing pandoc..."
    brew install pandoc
fi

# Check arguments
if [ -z "$1" ]; then
    echo -e "${RED}✗ Error: No input file specified${NC}"
    echo "Usage: ./scripts/export-document.sh <input.md> [format]"
    echo "Formats: pdf, docx, html, all (default: all)"
    exit 1
fi

INPUT_FILE="$1"
FORMAT="${2:-all}"

# Verify input file exists
if [ ! -f "$INPUT_FILE" ]; then
    echo -e "${RED}✗ Error: File not found: $INPUT_FILE${NC}"
    exit 1
fi

# Get base filename without extension
BASE_NAME="${INPUT_FILE%.md}"
DIR_NAME=$(dirname "$INPUT_FILE")

echo -e "${BLUE}📄 Exporting Document...${NC}"
echo "Input: $INPUT_FILE"
echo ""

# Export to HTML
if [ "$FORMAT" = "html" ] || [ "$FORMAT" = "all" ]; then
    echo -e "${BLUE}→ Creating HTML version...${NC}"
    pandoc "$INPUT_FILE" -t html -s -o "${BASE_NAME}.html" \
        --metadata title="Document" \
        --css=https://cdn.jsdelivr.net/npm/water.css@2/out/water.css
    echo -e "${GREEN}✓ HTML: ${BASE_NAME}.html${NC}"
fi

# Export to Word (.docx)
if [ "$FORMAT" = "docx" ] || [ "$FORMAT" = "all" ]; then
    echo -e "${BLUE}→ Creating Word document...${NC}"
    pandoc "$INPUT_FILE" -o "${BASE_NAME}.docx" \
        --reference-doc=/dev/null 2>/dev/null || \
    pandoc "$INPUT_FILE" -o "${BASE_NAME}.docx"
    echo -e "${GREEN}✓ Word: ${BASE_NAME}.docx${NC}"
fi

# Export to PDF (via HTML - most reliable method)
if [ "$FORMAT" = "pdf" ] || [ "$FORMAT" = "all" ]; then
    echo -e "${BLUE}→ Creating PDF version...${NC}"
    
    # Create temporary styled HTML
    TEMP_HTML="${BASE_NAME}.temp.html"
    pandoc "$INPUT_FILE" -t html -s -o "$TEMP_HTML" \
        --metadata title="Document" \
        --css=https://cdn.jsdelivr.net/npm/water.css@2/out/water.css
    
    echo -e "${BLUE}→ Opening in browser for PDF export...${NC}"
    open "$TEMP_HTML"
    
    echo -e "${GREEN}✓ HTML opened in browser${NC}"
    echo -e "${BLUE}ℹ  Press Cmd+P in browser, then 'Save as PDF'${NC}"
    
    # Clean up temp file after 30 seconds
    (sleep 30 && rm -f "$TEMP_HTML" 2>/dev/null) &
fi

echo ""
echo -e "${GREEN}✅ Export Complete!${NC}"
echo ""
echo "Files created in: $DIR_NAME/"
ls -lh "${BASE_NAME}".{html,docx} 2>/dev/null | awk '{print "  - " $9 " (" $5 ")"}'

echo ""
echo -e "${BLUE}💡 Tip: Use 'all' to create HTML, Word, and PDF at once${NC}"

