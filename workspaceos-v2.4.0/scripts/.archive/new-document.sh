#!/bin/bash
# new-document.sh - Interactive document creation helper
# Version: 1.0.0
# Created: 2025-01-09

set -euo pipefail

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m'

# Configuration
WORKSPACE_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
TEMPLATES_DIR="$WORKSPACE_ROOT/templates/documents"

echo ""
echo "========================================="
echo -e "${CYAN}New Document Creator${NC}"
echo "========================================="
echo ""

# Check if templates exist
if [ ! -d "$TEMPLATES_DIR" ]; then
    echo -e "${RED}Error: Templates directory not found${NC}"
    exit 1
fi

# List available templates
echo "Available templates:"
echo ""
templates=()
i=1
for template in "$TEMPLATES_DIR"/*.md; do
    if [ -f "$template" ]; then
        template_name=$(basename "$template" .md)
        templates+=("$template")
        echo "  $i) $template_name"
        ((i++))
    fi
done

echo ""
read -p "Select template (1-${#templates[@]}): " template_choice

# Validate choice
if ! [[ "$template_choice" =~ ^[0-9]+$ ]] || [ "$template_choice" -lt 1 ] || [ "$template_choice" -gt "${#templates[@]}" ]; then
    echo -e "${RED}Invalid choice${NC}"
    exit 1
fi

SELECTED_TEMPLATE="${templates[$((template_choice-1))]}"
TEMPLATE_NAME=$(basename "$SELECTED_TEMPLATE" .md)

echo ""
echo -e "${GREEN}Selected: $TEMPLATE_NAME${NC}"
echo ""

# Collect document information
read -p "Document title: " DOC_TITLE
read -p "Document category: " DOC_CATEGORY
read -p "Tags (comma-separated): " DOC_TAGS

# Suggest save location based on template type
echo ""
echo "Suggested save locations:"
case "$TEMPLATE_NAME" in
    *decision*)
        echo "  1) projects/active/[project-name]/"
        echo "  2) knowledge/governance/"
        ;;
    *meeting*)
        echo "  1) logs/meetings/"
        echo "  2) projects/active/[project-name]/notes/"
        ;;
    *research*)
        echo "  1) knowledge/research/"
        echo "  2) projects/active/[project-name]/notes/"
        ;;
    *status*)
        echo "  1) projects/active/[project-name]/"
        echo "  2) logs/"
        ;;
    *)
        echo "  1) projects/active/[project-name]/"
        echo "  2) knowledge/"
        ;;
esac
echo "  3) Custom path"
echo ""

read -p "Choose location (1-3): " location_choice

case $location_choice in
    1|2)
        read -p "Enter path: " SAVE_PATH
        ;;
    3)
        read -p "Enter custom path: " SAVE_PATH
        ;;
    *)
        echo -e "${RED}Invalid choice${NC}"
        exit 1
        ;;
esac

# Create filename from title
FILENAME=$(echo "$DOC_TITLE" | tr '[:upper:]' '[:lower:]' | tr ' ' '-' | tr -cd '[:alnum:]-').md
FULL_PATH="$WORKSPACE_ROOT/$SAVE_PATH/$FILENAME"

# Ensure directory exists
mkdir -p "$(dirname "$FULL_PATH")"

# Copy template
cp "$SELECTED_TEMPLATE" "$FULL_PATH"

# Update frontmatter
CURRENT_TIMESTAMP=$(date +"%Y-%m-%d %H:%M")

# Replace placeholders
sed -i.bak "s/YYYY-MM-DD HH:MM/$CURRENT_TIMESTAMP/g" "$FULL_PATH"
sed -i.bak "s/YYYY-MM-DD/$CURRENT_TIMESTAMP/g" "$FULL_PATH"
sed -i.bak "s/\[Document Title\]/$DOC_TITLE/g" "$FULL_PATH"
sed -i.bak "s/\[category\]/$DOC_CATEGORY/g" "$FULL_PATH"
sed -i.bak "s/\[tag1, tag2, tag3\]/$DOC_TAGS/g" "$FULL_PATH"

# Clean up backup
rm -f "${FULL_PATH}.bak"

echo ""
echo "========================================="
echo -e "${GREEN}✓ Document Created!${NC}"
echo "========================================="
echo ""
echo "Location: $FULL_PATH"
echo "Template: $TEMPLATE_NAME"
echo ""
echo "Next steps:"
echo "  1. Edit the document: open $FULL_PATH"
echo "  2. Fill in the content"
echo "  3. Update frontmatter as needed"
echo "  4. Validate: ./scripts/validate-frontmatter.sh \"$FULL_PATH\""
echo "  5. Backup: ./scripts/auto-backup.sh"
echo ""

# Offer to open in editor
read -p "Open in editor now? (y/n): " open_choice
if [[ $open_choice =~ ^[Yy]$ ]]; then
    if command -v code &> /dev/null; then
        code "$FULL_PATH"
    elif command -v vim &> /dev/null; then
        vim "$FULL_PATH"
    else
        echo "No editor found. Open manually: $FULL_PATH"
    fi
fi

exit 0
