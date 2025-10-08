#!/bin/bash

# ==============================================================================
#
#                    RAPID IDEA CAPTURE SCRIPT
#
# Quick script to capture ideas immediately when inspiration strikes
# with minimal friction and proper filing in the memory bank system.
#
# ==============================================================================

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Ideas directory path
IDEAS_DIR="/Users/latifhorst/cursor projects/Cursor Workspace/cursor-workspace/context-engineering/memory-bank/ideas"

print_header() {
    echo ""
    echo "💡 Rapid Idea Capture System 💡"
    echo "=================================="
    echo ""
}

create_filename() {
    local title="$1"
    local date=$(date +%Y-%m-%d)
    # Convert to lowercase, replace spaces with hyphens, remove special chars
    local clean_title=$(echo "$title" | tr '[:upper:]' '[:lower:]' | sed 's/[^a-z0-9 ]//g' | tr ' ' '-')
    echo "${date}-${clean_title}.md"
}

create_idea_file() {
    local filepath="$1"
    local title="$2"
    local concept="$3"
    local problem="$4"
    local impact="$5"
    local tags="$6"
    local priority="$7"
    local date=$(date +%Y-%m-%d)
    
    cat > "$filepath" << EOL
# $title

**Date Created:** $date  
**Last Updated:** $date  
**Category:** ideas  
**Status:** captured  
**Priority:** $priority  
**Tags:** $tags  

## Core Concept
$concept

## Problem/Opportunity
$problem

## Potential Impact
$impact

## Technical Considerations
[To be explored]

## Market/Business Considerations
[To be explored]

## Next Steps
- Research existing solutions
- Validate problem/opportunity
- Assess technical feasibility
- Consider resource requirements

## Development Log
- $date: Idea captured

## Related Ideas/Projects
[To be added as connections are discovered]
EOL
}

# Main script
print_header

# Check if ideas directory exists
if [ ! -d "$IDEAS_DIR" ]; then
    echo -e "${RED}Error: Ideas directory not found at $IDEAS_DIR${NC}"
    exit 1
fi

echo "Capture your idea quickly - press Enter twice to finish each section:"
echo ""

read -p "Idea title: " title

echo ""
echo "Core concept (what is the main idea?):"
concept=""
while IFS= read -r line; do
    if [[ -z "$line" ]]; then
        break
    fi
    concept+="$line"$'\n'
done

echo ""
echo "Problem/Opportunity (what does this solve or address?):"
problem=""
while IFS= read -r line; do
    if [[ -z "$line" ]]; then
        break
    fi
    problem+="$line"$'\n'
done

echo ""
echo "Potential impact (who benefits and how?):"
impact=""
while IFS= read -r line; do
    if [[ -z "$line" ]]; then
        break
    fi
    impact+="$line"$'\n'
done

echo ""
read -p "Tags (space-separated, with #): " tags
read -p "Priority (low/medium/high): " priority

# Default to medium if empty
if [[ -z "$priority" ]]; then
    priority="medium"
fi

# Create filename and filepath
filename=$(create_filename "$title")
filepath="$IDEAS_DIR/$filename"

# Create the idea file
create_idea_file "$filepath" "$title" "$concept" "$problem" "$impact" "$tags" "$priority"

echo ""
echo -e "${GREEN}✅ Idea captured successfully!${NC}"
echo -e "${BLUE}Location: $filepath${NC}"
echo ""
echo "Your idea is now safely stored and can be developed further anytime."
echo "Use the memory bank system to cross-reference with related concepts."
echo ""








