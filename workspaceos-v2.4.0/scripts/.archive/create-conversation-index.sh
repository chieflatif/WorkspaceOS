#!/bin/bash

# ============================================================================
# Cursor Conversations Search Index Generator
# ============================================================================
# This script creates a searchable index of all conversation transcripts
# in the cursor-conversations repository for easy discovery and reference.
#
# Usage: ./scripts/create-conversation-index.sh
#
# Output: docs/cursor-conversations/CONVERSATION-INDEX.md
# ============================================================================

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Base directories
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WORKSPACE_ROOT="$(dirname "$SCRIPT_DIR")"
CONVERSATIONS_DIR="$WORKSPACE_ROOT/docs/cursor-conversations"
INDEX_FILE="$CONVERSATIONS_DIR/CONVERSATION-INDEX.md"

echo -e "${BLUE}🔍 Creating Cursor Conversations Search Index${NC}"
echo "Index file: $INDEX_FILE"

# Function to extract metadata from conversation files
extract_metadata() {
    local file="$1"

    # Extract basic info
    local filename=$(basename "$file")
    local relative_path=$(python3 -c "import os; print(os.path.relpath('$file', '$CONVERSATIONS_DIR'))" 2>/dev/null || echo "$(basename "$file")")

    # Extract frontmatter data using grep and sed
    local created_date=$(grep "^created:" "$file" | head -1 | sed 's/created: *//' | tr -d ' ')
    local summary=$(grep "^summary:" "$file" | head -1 | sed 's/summary: *//' | sed 's/^"//' | sed 's/"$//' | cut -c1-100)
    local tags=$(grep "^tags:" "$file" | head -1 | sed 's/tags: *//' | sed 's/\[//' | sed 's/\]//')

    # Extract first user message as preview
    local preview=$(grep -A 3 "^\*\*User\*\*$" "$file" | grep -v "^\*\*User\*\*$" | grep -v "^---$" | head -2 | tr '\n' ' ' | sed 's/^[[:space:]]*//' | cut -c1-150)

    if [ -z "$preview" ]; then
        preview="Conversation transcript"
    fi

    echo "| [$filename]($relative_path) | $created_date | $tags | $summary... |"
}

# Generate index content
generate_index() {
    echo "# Cursor Conversations Search Index"
    echo ""
    echo "Generated on: $(date)"
    echo "Total conversations indexed: $(find "$CONVERSATIONS_DIR" -name "*.md" -not -name "README.md" -not -name "CONVERSATION-INDEX.md" | wc -l)"
    echo ""
    echo "## Search by Category"
    echo ""
    echo "### VibeOS & WorkspaceOS Conversations"
    echo ""
    echo "| File | Created | Tags | Summary |"
    echo "|------|---------|------|---------|"

    # Index vibeos-workspaceos files
    while IFS= read -r -d '' file; do
        [[ "$file" =~ README\.md$ ]] && continue
        [[ "$file" =~ CONVERSATION-INDEX\.md$ ]] && continue
        extract_metadata "$file"
    done < <(find "$CONVERSATIONS_DIR/vibeos-workspaceos" -name "*.md" -print0)

    echo ""
    echo "### Project Comparison Conversations"
    echo ""
    echo "| File | Created | Tags | Summary |"
    echo "|------|---------|------|---------|"

    # Index project-comparison files
    while IFS= read -r -d '' file; do
        [[ "$file" =~ README\.md$ ]] && continue
        [[ "$file" =~ CONVERSATION-INDEX\.md$ ]] && continue
        extract_metadata "$file"
    done < <(find "$CONVERSATIONS_DIR/project-comparison" -name "*.md" -print0)

    echo ""
    echo "### Task Management Conversations"
    echo ""
    echo "| File | Created | Tags | Summary |"
    echo "|------|---------|------|---------|"

    # Index task-management files
    while IFS= read -r -d '' file; do
        [[ "$file" =~ README\.md$ ]] && continue
        [[ "$file" =~ CONVERSATION-INDEX\.md$ ]] && continue
        extract_metadata "$file"
    done < <(find "$CONVERSATIONS_DIR/task-management" -name "*.md" -print0)

    echo ""
    echo "## Search Tips"
    echo ""
    echo "### By Date Range"
    echo "- Use the 'Created' column to find conversations from specific time periods"
    echo "- Sort by date to see chronological progression of topics"
    echo ""
    echo "### By Topic"
    echo "- Use the 'Tags' column to find conversations about specific subjects"
    echo "- Common tags: vibeos, workspaceos, architecture, installation, comparison, task-management"
    echo ""
    echo "### By Content"
    echo "- Read the 'Summary' column for quick overview of each conversation"
    echo "- Click on file links to read full conversations"
    echo ""
    echo "### Advanced Search"
    echo "- Use Ctrl+F to search within this index page"
    echo "- Search for specific keywords across all conversation summaries"
    echo "- Look for patterns in tags and dates to find related conversations"
    echo ""
    echo "## Maintenance"
    echo ""
    echo "This index is automatically updated when new conversations are processed."
    echo "To manually regenerate: \`./scripts/create-conversation-index.sh\`"
    echo ""
    echo "---"
    echo "*Index last updated: $(date)*"
}

# Generate and save the index
generate_index > "$INDEX_FILE"

echo -e "${GREEN}✅ Search index created successfully!${NC}"
echo "Index file: $INDEX_FILE"
echo ""
echo -e "${YELLOW}📋 Index Statistics:${NC}"
echo "- Total conversations indexed: $(find "$CONVERSATIONS_DIR" -name "*.md" -not -name "README.md" -not -name "CONVERSATION-INDEX.md" | wc -l)"
echo "- VibeOS/WorkspaceOS conversations: $(find "$CONVERSATIONS_DIR/vibeos-workspaceos" -name "*.md" | wc -l)"
echo "- Project comparison conversations: $(find "$CONVERSATIONS_DIR/project-comparison" -name "*.md" | wc -l)"
echo "- Task management conversations: $(find "$CONVERSATIONS_DIR/task-management" -name "*.md" | wc -l)"
