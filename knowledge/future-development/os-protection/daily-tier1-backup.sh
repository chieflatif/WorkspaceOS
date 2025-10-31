#!/bin/bash
# daily-tier1-backup.sh - Daily automated backup of Tier 1 critical files
# Version: 1.0.0
# Created: 2025-10-15
# Purpose: Automatic 24-hour backup cycle for OS protection

set -euo pipefail

# Configuration
WORKSPACE_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
BACKUP_DIR="$WORKSPACE_ROOT/.archive/tier1-backups"
DAILY_DIR="$BACKUP_DIR/daily"
TIMESTAMP=$(date +%Y-%m-%d)
LOG_FILE="$WORKSPACE_ROOT/logs/tier1-backup.log"

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
BLUE='\033[0;34m'
NC='\033[0m'

# Tier 1 Critical Files
TIER1_FILES=(
    ".cursorrules"
    ".cursorrules-enforcement"
    "knowledge/governance/os-change-control-policy.md"
    "knowledge/governance/validation-result-format.md"
    "scripts/quick-validate.sh"
    "scripts/automated-maintenance.sh"
)

echo "========================================="
echo "Daily Tier 1 Backup"
echo "========================================="
echo ""

cd "$WORKSPACE_ROOT"

# Create backup directories
mkdir -p "$DAILY_DIR/$TIMESTAMP"
mkdir -p "$(dirname "$LOG_FILE")"

echo "Backup location: $DAILY_DIR/$TIMESTAMP"
echo ""

# Backup each Tier 1 file
BACKED_UP=0
FAILED=0

for file in "${TIER1_FILES[@]}"; do
    if [ -f "$file" ]; then
        # Create safe backup name
        BACKUP_NAME="$(echo "$file" | tr '/' '-')"
        BACKUP_PATH="$DAILY_DIR/$TIMESTAMP/$BACKUP_NAME"
        
        # Copy file to backup
        if cp "$file" "$BACKUP_PATH"; then
            echo -e "${GREEN}✓${NC} $file"
            ((BACKED_UP++))
        else
            echo -e "${RED}✗${NC} $file (failed)"
            ((FAILED++))
        fi
    else
        echo -e "${YELLOW}⚠${NC} $file (not found)"
    fi
done

echo ""

# Run violation check
echo "Running violation check..."
echo ""

if "$WORKSPACE_ROOT/scripts/check-tier1-changes.sh"; then
    VIOLATION_STATUS="CLEAN"
else
    VIOLATION_STATUS="VIOLATIONS DETECTED"
fi

echo ""

# Log the backup
echo "[$(date +%Y-%m-%d\ %H:%M:%S)] BACKUP: Tier 1 daily | Files: $BACKED_UP | Failed: $FAILED | Status: $VIOLATION_STATUS" >> "$LOG_FILE"

# Cleanup old backups (keep last 30 days)
echo "Cleaning up old backups (>30 days)..."
find "$DAILY_DIR" -type d -name "20*" -mtime +30 -exec rm -rf {} + 2>/dev/null || true

REMAINING=$(find "$DAILY_DIR" -type d -name "20*" | wc -l | tr -d ' ')
echo "Remaining backup days: $REMAINING"
echo ""

# Summary
echo "========================================="
echo "Backup Complete"
echo "========================================="
echo ""
echo "Files backed up: $BACKED_UP"
echo "Failed: $FAILED"
echo "Location: $DAILY_DIR/$TIMESTAMP"
echo "Violation status: $VIOLATION_STATUS"
echo ""

if [ "$VIOLATION_STATUS" = "VIOLATIONS DETECTED" ]; then
    echo -e "${RED}⚠ WARNING: Unauthorized changes detected!${NC}"
    echo "Review the violation check above for details."
    echo ""
    exit 1
else
    echo -e "${GREEN}✓ System clean - no unauthorized changes${NC}"
    exit 0
fi
