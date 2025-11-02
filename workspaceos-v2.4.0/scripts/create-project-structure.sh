#!/bin/bash
# create-project-structure.sh - Creates unified project folder with standard subfolders
# Usage: ./scripts/create-project-structure.sh [project-name] [topic-name]

set -e

# Colors
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m'

# Check arguments
if [ $# -lt 2 ]; then
    echo -e "${YELLOW}Usage: ./scripts/create-project-structure.sh [project-name] [topic-name]${NC}"
    echo "Example: ./scripts/create-project-structure.sh workspaceos-2-upgrade implementation-testing"
    exit 1
fi

PROJECT="$1"
TOPIC="$2"
BASE_PATH="projects/active/$PROJECT/$TOPIC"

echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${BLUE}PROJECT STRUCTURE CREATOR${NC}"
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""
echo "Project: $PROJECT"
echo "Topic: $TOPIC"
echo "Location: $BASE_PATH"
echo ""

# Check if already exists
if [ -d "$BASE_PATH" ]; then
    echo -e "${YELLOW}⚠️  Directory already exists: $BASE_PATH${NC}"
    read -p "Continue anyway? (Y/n): " continue
    if [[ ! "$continue" =~ ^[Yy]$ ]] && [[ ! -z "$continue" ]]; then
        echo "Cancelled"
        exit 0
    fi
fi

# Create base directory
echo -e "${BLUE}Creating directory structure...${NC}"
mkdir -p "$BASE_PATH"

# Create standard subfolders
SUBFOLDERS=(
    "DELIVERABLES"
    "SUPPORTING-MATERIALS"
    "SESSION-REPORTS"
    "WORKING-DOCUMENTS"
    "PROMPTS-ARCHIVE"
    "OBSOLETE-VERSIONS"
)

for folder in "${SUBFOLDERS[@]}"; do
    mkdir -p "$BASE_PATH/$folder"
    echo -e "${GREEN}✓ Created: $folder/${NC}"
done

# Create README.md with template
README_PATH="$BASE_PATH/README.md"
cat > "$README_PATH" <<EOF
---
type: guide
status: in-progress
created: $(date +"%Y-%m-%d %H:%M")
updated: $(date +"%Y-%m-%d %H:%M")
tags: [$PROJECT, $TOPIC]
relations: ["../README.md"]
summary: "$TOPIC for $PROJECT project"
---

# $TOPIC

**Project:** $PROJECT  
**Created:** $(date +%Y-%m-%d)  
**Status:** Active

## Overview

[Describe what this work is about and why it matters]

## Contents

### DELIVERABLES/
Final, polished outputs ready for use or publication

### SUPPORTING-MATERIALS/
Technical specifications, detailed analysis, research documentation

### SESSION-REPORTS/
Progress tracking, post-mortems, completion summaries

### WORKING-DOCUMENTS/
Drafts, iterations, brainstorming documents (work in progress)

### PROMPTS-ARCHIVE/
Original prompts used to generate content (for reproducibility)

### OBSOLETE-VERSIONS/
Previous iterations and version history (for reference)

## Purpose

[Explain the goal of this work and how it connects to the parent project]

## Next Actions

1. [Define first action]
2. [Define second action]
3. [Define third action]

## Navigation

- **Parent Project:** [../README.md](../README.md)
- **Related Work:** [Link to related materials]
EOF

echo -e "${GREEN}✓ Created: README.md (with template)${NC}"

# Summary
echo ""
echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${GREEN}✅ PROJECT STRUCTURE COMPLETE${NC}"
echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""
echo "Location: $BASE_PATH/"
echo ""
echo "Structure created:"
echo "  ├── DELIVERABLES/"
echo "  ├── SUPPORTING-MATERIALS/"
echo "  ├── SESSION-REPORTS/"
echo "  ├── WORKING-DOCUMENTS/"
echo "  ├── PROMPTS-ARCHIVE/"
echo "  ├── OBSOLETE-VERSIONS/"
echo "  └── README.md"
echo ""
echo -e "${YELLOW}Next steps:${NC}"
echo "  1. Edit README.md to customize for your work"
echo "  2. Start adding content to appropriate subfolders"
echo "  3. Update relations in frontmatter"
echo ""

exit 0

