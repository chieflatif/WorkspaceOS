#!/bin/bash
# check-tier1-changes.sh - Detect unauthorized changes to Tier 1 files
# Version: 1.0.0
# Created: 2025-10-15
# Purpose: Enforce OS change control policy automatically

set -euo pipefail

# Configuration
WORKSPACE_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
TIER1_BACKUP_DIR="$WORKSPACE_ROOT/.archive/tier1-backups"
OS_CHANGES_LOG="$WORKSPACE_ROOT/logs/os-changes.log"
LAST_CHECK_FILE="$WORKSPACE_ROOT/.archive/last-tier1-check"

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
echo "Tier 1 Change Detection"
echo "========================================="
echo ""

cd "$WORKSPACE_ROOT"

# Create directories if they don't exist
mkdir -p "$TIER1_BACKUP_DIR"
mkdir -p "$(dirname "$OS_CHANGES_LOG")"
touch "$OS_CHANGES_LOG"

# Get timestamp of last check
if [ -f "$LAST_CHECK_FILE" ]; then
    LAST_CHECK=$(cat "$LAST_CHECK_FILE")
    echo "Last check: $(date -r "$LAST_CHECK" '+%Y-%m-%d %H:%M:%S' 2>/dev/null || date -d "@$LAST_CHECK" '+%Y-%m-%d %H:%M:%S' 2>/dev/null)"
else
    LAST_CHECK=0
    echo "First check - establishing baseline"
fi
echo ""

# Check each Tier 1 file
VIOLATIONS=0
CHANGES=0
DOCUMENTED=0

for file in "${TIER1_FILES[@]}"; do
    if [ ! -f "$file" ]; then
        echo -e "${YELLOW}⚠ File not found: $file${NC}"
        continue
    fi
    
    # Get file modification time
    FILE_MTIME=$(stat -f "%m" "$file" 2>/dev/null || stat -c "%Y" "$file" 2>/dev/null)
    
    # Check if modified since last check
    if [ "$FILE_MTIME" -gt "$LAST_CHECK" ]; then
        ((CHANGES++))
        
        FILE_DATE=$(date -r "$FILE_MTIME" '+%Y-%m-%d %H:%M:%S' 2>/dev/null || date -d "@$FILE_MTIME" '+%Y-%m-%d %H:%M:%S' 2>/dev/null)
        
        echo -e "${BLUE}📝 Changed: $file${NC}"
        echo "   Modified: $FILE_DATE"
        
        # Check if documented in os-changes.log
        # Look for log entry within 5 minutes of file modification
        LOG_START=$((FILE_MTIME - 300))  # 5 minutes before
        LOG_END=$((FILE_MTIME + 300))    # 5 minutes after
        
        # Search log for entry about this file
        DOCUMENTED_ENTRY=$(awk -v file="$file" -v start="$LOG_START" -v end="$LOG_END" '
            BEGIN { found=0 }
            {
                # Extract timestamp from log entry
                if (match($0, /\[([0-9]{4}-[0-9]{2}-[0-9]{2} [0-9]{2}:[0-9]{2}:[0-9]{2})\]/, arr)) {
                    # Convert to epoch (simplified - would need proper date parsing)
                    # For now, just check if file is mentioned
                    if (index($0, file) > 0) {
                        found=1
                        print $0
                        exit
                    }
                }
            }
        ' "$OS_CHANGES_LOG" || echo "")
        
        if [ -n "$DOCUMENTED_ENTRY" ]; then
            echo -e "   ${GREEN}✓ Documented${NC}"
            echo "   Log entry: ${DOCUMENTED_ENTRY:0:80}..."
            ((DOCUMENTED++))
        else
            echo -e "   ${RED}✗ NOT DOCUMENTED${NC}"
            echo "   ${RED}⚠ VIOLATION: Change not found in os-changes.log${NC}"
            ((VIOLATIONS++))
            
            # Create backup if not exists
            BACKUP_NAME="$(echo "$file" | tr '/' '-')-${FILE_MTIME}.backup"
            BACKUP_PATH="$TIER1_BACKUP_DIR/$BACKUP_NAME"
            
            if [ ! -f "$BACKUP_PATH" ]; then
                cp "$file" "$BACKUP_PATH"
                echo "   📦 Emergency backup created: $BACKUP_NAME"
            fi
        fi
        
        echo ""
    fi
done

# Update last check timestamp
date +%s > "$LAST_CHECK_FILE"

# Summary
echo "========================================="
echo "Detection Summary"
echo "========================================="
echo ""
echo "Changes detected: $CHANGES"
echo "Properly documented: $DOCUMENTED"
echo "Violations found: $VIOLATIONS"
echo ""

if [ $VIOLATIONS -gt 0 ]; then
    echo -e "${RED}⚠ WARNING: Unauthorized changes detected!${NC}"
    echo ""
    echo "Action Required:"
    echo "1. Review the changes above"
    echo "2. Document in logs/os-changes.log"
    echo "3. Decide: KEEP or ROLLBACK"
    echo ""
    echo "To rollback a file:"
    echo "  ls -la $TIER1_BACKUP_DIR/"
    echo "  cp $TIER1_BACKUP_DIR/[backup-file] [original-file]"
    echo ""
    exit 1
elif [ $CHANGES -gt 0 ]; then
    echo -e "${GREEN}✓ All changes properly documented${NC}"
    exit 0
else
    echo -e "${GREEN}✓ No changes since last check${NC}"
    exit 0
fi
