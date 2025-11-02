#!/bin/bash

# process-imports.sh
# Smart import processor for WorkspaceOS-1
# Reads files from import-intake/raw/, AI categorizes, adds frontmatter, moves to proper location
# Version: 1.0.0
# Created: 2025-10-16

set -e

# Colors
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
RED='\033[0;31m'
NC='\033[0m'

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WORKSPACE_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
IMPORT_RAW="$WORKSPACE_ROOT/import-intake/raw"
IMPORT_PROCESSING="$WORKSPACE_ROOT/import-intake/processing"
IMPORT_READY="$WORKSPACE_ROOT/import-intake/ready"

cd "$WORKSPACE_ROOT"

echo ""
echo -e "${CYAN}════════════════════════════════════════════════════════${NC}"
echo -e "${CYAN}WorkspaceOS Import Processor${NC}"
echo -e "${CYAN}════════════════════════════════════════════════════════${NC}"
echo ""

# Check if import directory exists
if [ ! -d "$IMPORT_RAW" ]; then
    echo -e "${RED}✗ Import directory not found: import-intake/raw/${NC}"
    echo ""
    echo "Creating import structure..."
    mkdir -p import-intake/{raw,processing,ready}
    echo -e "${GREEN}✓ Created import-intake/ structure${NC}"
    echo ""
    echo "Usage:"
    echo "1. Drop .md files into import-intake/raw/"
    echo "2. Run: ./scripts/process-imports.sh"
    echo "3. AI will categorize and organize them"
    echo ""
    exit 0
fi

# Count files to process
FILE_COUNT=$(find "$IMPORT_RAW" -name "*.md" -type f | wc -l | tr -d ' ')

if [ "$FILE_COUNT" -eq 0 ]; then
    echo -e "${YELLOW}No files to process in import-intake/raw/${NC}"
    echo ""
    echo "To import documents:"
    echo "1. Save your documents as .md files"
    echo "2. Drop them in: import-intake/raw/"
    echo "3. Run: ./scripts/process-imports.sh"
    echo ""
    echo "Tip: Add prefix for better categorization:"
    echo "  [DEV] app-name.md → Development project"
    echo "  [CONTENT] strategy-name.md → Content strategy"
    echo "  [CLIENT] proposal-name.md → Client work"
    echo "  [IDEA] concept-name.md → Early idea"
    echo ""
    exit 0
fi

echo -e "${BLUE}Found $FILE_COUNT file(s) to process${NC}"
echo ""

# List files
echo "Files to process:"
find "$IMPORT_RAW" -name "*.md" -type f -exec basename {} \; | head -20
if [ "$FILE_COUNT" -gt 20 ]; then
    echo "... and $((FILE_COUNT - 20)) more"
fi
echo ""

echo -e "${YELLOW}════════════════════════════════════════════════════════${NC}"
echo -e "${YELLOW}IMPORTANT: AI will now analyze and categorize these files${NC}"
echo -e "${YELLOW}════════════════════════════════════════════════════════${NC}"
echo ""
echo "The AI will:"
echo "1. Read each document's content"
echo "2. Determine type (development, content, client, idea, etc.)"
echo "3. Add proper frontmatter (type, status, tags, relations)"
echo "4. Suggest categorization"
echo "5. Show you the decisions for review"
echo ""
echo "After AI analysis, you can:"
echo "- Accept all categorizations"
echo "- Adjust specific items"
echo "- Move files manually"
echo ""

read -p "Ready to begin AI processing? (y/n): " -n 1 -r
echo ""

if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "Import cancelled. Files remain in import-intake/raw/"
    exit 0
fi

echo ""
echo -e "${BLUE}Processing imports...${NC}"
echo ""

# Move files to processing
mv "$IMPORT_RAW"/*.md "$IMPORT_PROCESSING/" 2>/dev/null || true

# Create a categorization report for AI
cat > "$IMPORT_PROCESSING/CATEGORIZATION-TASK.md" << 'EOF'
# Import Categorization Task

You are processing document imports for WorkspaceOS-1.

## Your Task

For EACH file in import-intake/processing/:

1. **Read the document** completely
2. **Analyze content** to determine:
   - Primary type (development, content, client, business, idea)
   - Specific category
   - Current status (idea, draft, active, backlog)
   - Relevant tags
   - Related existing documents

3. **Add frontmatter** (if missing or incomplete):
   ```yaml
   ---
   type: [appropriate type]
   status: [draft, active, or idea]
   created: YYYY-MM-DD HH:MM
   updated: YYYY-MM-DD HH:MM
   tags: [relevant, tags, from, content]
   relations: [related-docs.md]
   ---
   ```

4. **Determine destination** using this structure:
   - Development apps → projects/backlog/development/apps/
   - Development services → projects/backlog/development/services/
   - Development automations → projects/backlog/development/automations/
   - Content strategies → knowledge/content-strategies/
   - Content campaigns → projects/backlog/content/campaigns/
   - Client proposals → projects/backlog/client-work/proposals/
   - Early ideas → projects/ideas/[category]/
   - Brand artifacts → knowledge/content-strategies/brand-voice-artifacts/

5. **Show categorization report**:
   Format:
   ```
   File: filename.md
   Content Analysis: [brief summary]
   Categorized As: [type] - [category]
   Destination: [path]
   Tags: [tags]
   Relations: [related docs if found]
   ```

After processing all files, provide summary and ask for confirmation before moving.
EOF

echo -e "${GREEN}✓ Categorization task created for AI${NC}"
echo ""
echo -e "${CYAN}════════════════════════════════════════════════════════${NC}"
echo -e "${CYAN}Ready for AI Analysis${NC}"
echo -e "${CYAN}════════════════════════════════════════════════════════${NC}"
echo ""
echo "Next steps:"
echo "1. AI reads CATEGORIZATION-TASK.md"
echo "2. AI analyzes each file in import-intake/processing/"
echo "3. AI creates categorization report"
echo "4. You review and confirm"
echo "5. AI moves files to final locations"
echo ""
echo "Location: import-intake/processing/"
echo "Files ready: $FILE_COUNT"
echo ""

# Note: The actual AI processing happens when user invokes AI
# This script prepares the structure and task description
# AI will read CATEGORIZATION-TASK.md and process files

exit 0

