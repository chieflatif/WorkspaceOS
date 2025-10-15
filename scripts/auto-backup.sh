#!/bin/bash
# auto-backup.sh - Automatic git backup with health check
# Version: 1.0.0
# Created: 2025-01-09

set -euo pipefail

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

# Configuration
WORKSPACE_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
TIMESTAMP=$(date +"%Y-%m-%d %H:%M:%S")
LOG_FILE="$WORKSPACE_ROOT/logs/backup-$(date +%Y-%m-%d).log"

# Ensure logs directory exists
mkdir -p "$WORKSPACE_ROOT/logs"

# Logging function
log() {
    echo "[$(date +"%Y-%m-%d %H:%M:%S")] $1" | tee -a "$LOG_FILE"
}

echo "========================================="
echo "Automatic Backup"
echo "========================================="
echo ""

cd "$WORKSPACE_ROOT"

# Check if git repository exists
if [ ! -d ".git" ]; then
    echo -e "${RED}✗ No git repository found${NC}"
    log "ERROR: No git repository found"
    echo ""
    echo "Initializing git repository..."
    git init
    git add .
    git commit -m "Initial commit: Context Engineering OS"
    echo -e "${GREEN}✓ Git repository initialized${NC}"
    log "INFO: Git repository initialized"
    echo ""
fi

# Step 1: Run health check first
echo -e "${BLUE}[1/5] Running health check...${NC}"
log "INFO: Running health check"

if [ -f "scripts/automated-maintenance.sh" ]; then
    if bash scripts/automated-maintenance.sh > /dev/null 2>&1; then
        echo -e "${GREEN}✓ Health check passed${NC}"
        log "INFO: Health check passed"
    else
        EXIT_CODE=$?
        if [ $EXIT_CODE -eq 1 ]; then
            echo -e "${RED}✗ Health check found critical issues${NC}"
            log "ERROR: Health check found critical issues"
            echo ""
            echo "Fix critical issues before backing up"
            echo "Run: ./scripts/automated-maintenance.sh"
            exit 1
        elif [ $EXIT_CODE -eq 2 ]; then
            echo -e "${YELLOW}⚠ Health check found warnings${NC}"
            log "WARN: Health check found warnings"
            echo "Continuing with backup..."
        fi
    fi
else
    echo -e "${YELLOW}⚠ Health check script not found, skipping${NC}"
    log "WARN: Health check script not found"
fi
echo ""

# Step 2: Check for changes
echo -e "${BLUE}[2/5] Checking for changes...${NC}"
log "INFO: Checking for changes"

CHANGES=$(git status --porcelain | wc -l | tr -d ' ')

if [ "$CHANGES" -eq 0 ]; then
    echo -e "${GREEN}✓ No changes to backup${NC}"
    log "INFO: No changes to backup"
    echo ""
    echo "Working directory is clean"
    exit 0
fi

echo -e "${YELLOW}Found $CHANGES changes${NC}"
log "INFO: Found $CHANGES changes"
echo ""

# Show what will be backed up
echo "Changes to be backed up:"
git status --short | head -20
if [ "$CHANGES" -gt 20 ]; then
    echo "... and $((CHANGES - 20)) more"
fi
echo ""

# Step 3: Stage all changes
echo -e "${BLUE}[3/5] Staging changes...${NC}"
log "INFO: Staging changes"

if git add -A; then
    echo -e "${GREEN}✓ Changes staged${NC}"
    log "INFO: Changes staged successfully"
else
    echo -e "${RED}✗ Failed to stage changes${NC}"
    log "ERROR: Failed to stage changes"
    exit 1
fi
echo ""

# Step 4: Generate commit message
echo -e "${BLUE}[4/5] Creating commit...${NC}"
log "INFO: Creating commit"

# Analyze changes to create meaningful message
ADDED=$(git diff --cached --numstat | awk '{sum+=$1} END {print sum+0}')
DELETED=$(git diff --cached --numstat | awk '{sum+=$2} END {print sum+0}')
FILES=$(git diff --cached --name-only | wc -l | tr -d ' ')

# Determine primary change type
if git diff --cached --name-only | grep -q "^scripts/"; then
    CHANGE_TYPE="scripts"
elif git diff --cached --name-only | grep -q "^knowledge/"; then
    CHANGE_TYPE="knowledge"
elif git diff --cached --name-only | grep -q "^personal-context/"; then
    CHANGE_TYPE="personal-context"
elif git diff --cached --name-only | grep -q "^projects/"; then
    CHANGE_TYPE="projects"
else
    CHANGE_TYPE="docs"
fi

# Create commit message
COMMIT_MSG="chore: Auto-backup $TIMESTAMP

Changes:
- Files modified: $FILES
- Lines added: $ADDED
- Lines deleted: $DELETED
- Primary area: $CHANGE_TYPE

Auto-generated backup commit"

if git commit -m "$COMMIT_MSG"; then
    COMMIT_HASH=$(git rev-parse --short HEAD)
    echo -e "${GREEN}✓ Commit created: $COMMIT_HASH${NC}"
    log "INFO: Commit created: $COMMIT_HASH"
else
    echo -e "${RED}✗ Failed to create commit${NC}"
    log "ERROR: Failed to create commit"
    exit 1
fi
echo ""

# Step 5: Push to remote (if configured)
echo -e "${BLUE}[5/5] Pushing to remote...${NC}"
log "INFO: Attempting remote push"

# Check if remote is configured
if git remote | grep -q "origin"; then
    echo "Remote configured, pushing..."
    
    if git push origin $(git branch --show-current) 2>&1 | tee -a "$LOG_FILE"; then
        echo -e "${GREEN}✓ Pushed to remote${NC}"
        log "INFO: Successfully pushed to remote"
    else
        echo -e "${YELLOW}⚠ Failed to push to remote${NC}"
        log "WARN: Failed to push to remote"
        echo ""
        echo "Commit saved locally but not pushed"
        echo "Push manually later with: git push"
    fi
else
    echo -e "${YELLOW}⚠ No remote configured${NC}"
    log "WARN: No remote configured"
    echo ""
    echo "Commit saved locally only"
    echo "To push to remote:"
    echo "  1. Add remote: git remote add origin <url>"
    echo "  2. Push: git push -u origin main"
fi
echo ""

# Summary
echo "========================================="
echo -e "${GREEN}Backup Complete!${NC}"
echo "========================================="
echo ""
echo "Summary:"
echo "  - Commit: $COMMIT_HASH"
echo "  - Files: $FILES"
echo "  - Added: +$ADDED lines"
echo "  - Deleted: -$DELETED lines"
echo "  - Log: $LOG_FILE"
echo ""

log "INFO: Backup completed successfully"

# Show recent commits
echo "Recent commits:"
git log --oneline -5
echo ""

exit 0
