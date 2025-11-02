#!/bin/bash
#
# create-folders.sh - Create all 120+ folders for Context Engineering OS
# Version: 1.0.0
# Created: 2025-01-08
#
# This script creates the complete folder structure as specified in
# COMPLETE-FOLDER-STRUCTURE.md
#

set -euo pipefail

# Get script directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

echo "Creating folder structure in: $PROJECT_ROOT"
echo ""

# Counter
FOLDER_COUNT=0

# Function to create folder and increment counter
create_folder() {
    mkdir -p "$1"
    FOLDER_COUNT=$((FOLDER_COUNT + 1))
}

# Root folders
echo "[1/12] Creating root folders..."
create_folder "$PROJECT_ROOT/personal-context"
create_folder "$PROJECT_ROOT/knowledge"
create_folder "$PROJECT_ROOT/projects"
create_folder "$PROJECT_ROOT/templates"
create_folder "$PROJECT_ROOT/assets"
create_folder "$PROJECT_ROOT/logs"
create_folder "$PROJECT_ROOT/scripts"
create_folder "$PROJECT_ROOT/.archive"

# Personal context subfolders
echo "[2/12] Creating personal-context subfolders..."
create_folder "$PROJECT_ROOT/personal-context/preferences"
create_folder "$PROJECT_ROOT/personal-context/communication"
create_folder "$PROJECT_ROOT/personal-context/business"
create_folder "$PROJECT_ROOT/personal-context/working-style"

# Knowledge subfolders
echo "[3/12] Creating knowledge subfolders..."
create_folder "$PROJECT_ROOT/knowledge/research"
create_folder "$PROJECT_ROOT/knowledge/research/content-matrix"
create_folder "$PROJECT_ROOT/knowledge/research/content-matrix/verticals"
create_folder "$PROJECT_ROOT/knowledge/research/content-matrix/horizontals"
create_folder "$PROJECT_ROOT/knowledge/best-practices"
create_folder "$PROJECT_ROOT/knowledge/expert-systems"
create_folder "$PROJECT_ROOT/knowledge/methodologies"
create_folder "$PROJECT_ROOT/knowledge/governance"

# Content matrix - verticals (13 sales stages)
echo "[4/12] Creating content matrix verticals (13 stages)..."
stages=(
    "01-prospecting"
    "02-qualification"
    "03-discovery"
    "04-proposal"
    "05-negotiation"
    "06-closing"
    "07-onboarding"
    "08-retention"
    "09-expansion"
    "10-advocacy"
    "11-renewal"
    "12-winback"
    "13-referral"
)

for stage in "${stages[@]}"; do
    create_folder "$PROJECT_ROOT/knowledge/research/content-matrix/verticals/$stage"
    create_folder "$PROJECT_ROOT/knowledge/research/content-matrix/verticals/$stage/tools"
    create_folder "$PROJECT_ROOT/knowledge/research/content-matrix/verticals/$stage/frameworks"
    create_folder "$PROJECT_ROOT/knowledge/research/content-matrix/verticals/$stage/research-notes"
done

# Content matrix - horizontals (5 cross-cutting areas)
echo "[5/12] Creating content matrix horizontals (5 areas)..."
horizontals=(
    "social-selling"
    "software-tools"
    "data-analytics"
    "content-marketing"
    "relationship-building"
)

for horizontal in "${horizontals[@]}"; do
    create_folder "$PROJECT_ROOT/knowledge/research/content-matrix/horizontals/$horizontal"
    create_folder "$PROJECT_ROOT/knowledge/research/content-matrix/horizontals/$horizontal/frameworks"
    create_folder "$PROJECT_ROOT/knowledge/research/content-matrix/horizontals/$horizontal/integrations"
    create_folder "$PROJECT_ROOT/knowledge/research/content-matrix/horizontals/$horizontal/research-notes"
done

# Expert systems (5 experts)
echo "[6/12] Creating expert systems (5 experts)..."
experts=(
    "linkedin-expert"
    "email-expert"
    "cold-calling-expert"
    "discovery-expert"
    "proposal-expert"
)

for expert in "${experts[@]}"; do
    create_folder "$PROJECT_ROOT/knowledge/expert-systems/$expert"
    create_folder "$PROJECT_ROOT/knowledge/expert-systems/$expert/strategies"
    create_folder "$PROJECT_ROOT/knowledge/expert-systems/$expert/tactics"
    create_folder "$PROJECT_ROOT/knowledge/expert-systems/$expert/examples"
    create_folder "$PROJECT_ROOT/knowledge/expert-systems/$expert/frameworks"
    create_folder "$PROJECT_ROOT/knowledge/expert-systems/$expert/integrations"
done

# Projects
echo "[7/12] Creating project folders..."
create_folder "$PROJECT_ROOT/projects/active"
create_folder "$PROJECT_ROOT/projects/archive"

# Templates
echo "[8/12] Creating template folders..."
create_folder "$PROJECT_ROOT/templates/emails"
create_folder "$PROJECT_ROOT/templates/posts"
create_folder "$PROJECT_ROOT/templates/documents"
create_folder "$PROJECT_ROOT/templates/meetings"
create_folder "$PROJECT_ROOT/templates/client-onboarding"

# Assets
echo "[9/12] Creating asset folders..."
create_folder "$PROJECT_ROOT/assets/emails"
create_folder "$PROJECT_ROOT/assets/linkedin-posts"
create_folder "$PROJECT_ROOT/assets/blog-posts"
create_folder "$PROJECT_ROOT/assets/proposals"
create_folder "$PROJECT_ROOT/assets/case-studies"
create_folder "$PROJECT_ROOT/assets/presentations"

# Logs
echo "[10/12] Creating log folders..."
create_folder "$PROJECT_ROOT/logs/maintenance-reports"
create_folder "$PROJECT_ROOT/logs/errors"
create_folder "$PROJECT_ROOT/logs/changes"
create_folder "$PROJECT_ROOT/logs/meetings"

# Archive
echo "[11/12] Creating archive folders..."
create_folder "$PROJECT_ROOT/.archive/documents"
create_folder "$PROJECT_ROOT/.archive/backups"
create_folder "$PROJECT_ROOT/.archive/deprecated"

# Create .gitkeep files in empty folders
echo "[12/12] Creating .gitkeep files..."
find "$PROJECT_ROOT" -type d -empty -exec touch {}/.gitkeep \; 2>/dev/null || true

echo ""
echo "========================================="
echo "Folder Structure Created!"
echo "========================================="
echo ""
echo "Total folders created: $FOLDER_COUNT"
echo ""
echo "Structure:"
echo "  - Root folders: 8"
echo "  - Personal context: 4 subfolders"
echo "  - Knowledge: 8 main + subfolders"
echo "  - Content matrix verticals: 13 stages × 4 subfolders = 52"
echo "  - Content matrix horizontals: 5 areas × 4 subfolders = 20"
echo "  - Expert systems: 5 experts × 6 subfolders = 30"
echo "  - Projects: 2 folders"
echo "  - Templates: 5 folders"
echo "  - Assets: 6 folders"
echo "  - Logs: 4 folders"
echo "  - Archive: 3 folders"
echo ""
echo "All folders ready for use!"
echo ""

exit 0
