#!/bin/bash

# backup-workspace.sh
# Regular backup script for WorkspaceOS-1 working environment
# Backs up to: https://github.com/chieflatif/WorkspaceOS-1 (PRIVATE)
# Version: 1.0.0
# Created: 2025-10-16

set -e

# Colors
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WORKSPACE_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
TIMESTAMP=$(date +"%Y-%m-%d %H:%M:%S")
LOG_FILE="$WORKSPACE_ROOT/logs/backup-$(date +%Y-%m-%d).log"

cd "$WORKSPACE_ROOT"

echo ""
echo -e "${BLUE}════════════════════════════════════════${NC}"
echo -e "${BLUE}WorkspaceOS-1 Backup${NC}"
echo -e "${BLUE}════════════════════════════════════════${NC}"
echo ""

# Ensure logs directory exists
mkdir -p logs

# Check if git repository exists
if [ ! -d ".git" ]; then
    echo -e "${YELLOW}⚠ No git repository found${NC}"
    echo "Initializing git repository..."
    git init
    git remote add origin https://github.com/chieflatif/WorkspaceOS-1.git
    echo -e "${GREEN}✅ Git initialized${NC}"
    echo ""
fi

# Verify correct remote
REMOTE_URL=$(git remote get-url origin 2>/dev/null || echo "")
if [[ "$REMOTE_URL" != *"chieflatif/WorkspaceOS-1"* ]]; then
    echo -e "${RED}✗ Wrong remote detected: $REMOTE_URL${NC}"
    echo "Fixing remote..."
    git remote remove origin 2>/dev/null || true
    git remote add origin https://github.com/chieflatif/WorkspaceOS-1.git
    echo -e "${GREEN}✅ Remote fixed to chieflatif/WorkspaceOS-1${NC}"
    echo ""
fi

# Check for changes
echo -e "${BLUE}[1/4] Checking for changes...${NC}"
CHANGES=$(git status --porcelain | wc -l | tr -d ' ')

if [ "$CHANGES" -eq 0 ]; then
    echo -e "${GREEN}✓ No changes to backup${NC}"
    echo ""
    echo "Working directory is clean - everything already backed up"
    exit 0
fi

echo -e "${YELLOW}Found $CHANGES changes${NC}"
echo ""

# Show what will be backed up (first 20 items)
echo "Changes to backup:"
git status --short | head -20
if [ "$CHANGES" -gt 20 ]; then
    echo "... and $((CHANGES - 20)) more"
fi
echo ""

# Stage all changes
echo -e "${BLUE}[2/4] Staging changes...${NC}"
git add -A
echo -e "${GREEN}✓ Changes staged${NC}"
echo ""

# Create commit
echo -e "${BLUE}[3/4] Creating backup commit...${NC}"

# Generate commit message
ADDED=$(git diff --cached --numstat | awk '{sum+=$1} END {print sum+0}')
DELETED=$(git diff --cached --numstat | awk '{sum+=$2} END {print sum+0}')
FILES=$(git diff --cached --name-only | wc -l | tr -d ' ')

COMMIT_MSG="backup: WorkspaceOS-1 - $TIMESTAMP

Changes:
- Files modified: $FILES
- Lines added: $ADDED
- Lines deleted: $DELETED

Automated backup of working environment
Includes: personal-context, projects, assets, docs, scripts, knowledge

Repository: https://github.com/chieflatif/WorkspaceOS-1 (PRIVATE)"

git commit -m "$COMMIT_MSG"
COMMIT_HASH=$(git rev-parse --short HEAD)
echo -e "${GREEN}✓ Commit created: $COMMIT_HASH${NC}"
echo ""

# Push to remote
echo -e "${BLUE}[4/4] Pushing to GitHub (PRIVATE repo)...${NC}"

if git push origin main 2>&1 | tee -a "$LOG_FILE"; then
    echo -e "${GREEN}✓ Backup pushed successfully${NC}"
    echo ""
    echo -e "${GREEN}════════════════════════════════════════${NC}"
    echo -e "${GREEN}✓ Backup Complete!${NC}"
    echo -e "${GREEN}════════════════════════════════════════${NC}"
    echo ""
    echo "Summary:"
    echo "  - Repository: chieflatif/WorkspaceOS-1 (PRIVATE)"
    echo "  - Commit: $COMMIT_HASH"
    echo "  - Files: $FILES"
    echo "  - Added: +$ADDED lines"
    echo "  - Deleted: -$DELETED lines"
    echo "  - Log: $LOG_FILE"
    echo ""
    echo "Recent commits:"
    git log --oneline -5
    echo ""
else
    echo -e "${RED}✗ Push failed${NC}"
    echo ""
    echo "Commit saved locally but not pushed to GitHub"
    echo "You may need to pull first if there are remote changes:"
    echo "  git pull origin main --rebase"
    echo "  git push origin main"
    exit 1
fi

# Log the backup
echo "[$TIMESTAMP] Backup completed - Commit: $COMMIT_HASH, Files: $FILES" >> "$LOG_FILE"

exit 0

