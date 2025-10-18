#!/bin/bash
# check-os-changes.sh - Detect unauthorized changes to Tier 1 OS files
# Version: 1.0.0
# Created: 2025-10-10
#
# Purpose: Verify all Tier 1 file changes are documented and approved
# Run by: auto-backup.sh before creating backup
# Action: HALT backup if violations found

set -euo pipefail

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m'

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WORKSPACE_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
OS_CHANGES_LOG="$WORKSPACE_ROOT/logs/os-changes.log"

echo "========================================"
echo "OS Change Control Check"
echo "========================================"
echo ""

# Tier 1 Protected Files
TIER1_FILES=(
    ".cursorrules"
    ".cursorrules-enforcement"
    "knowledge/governance/os-change-control-policy.md"
    "knowledge/governance/validation-result-format.md"
    "scripts/quick-validate.sh"
    "scripts/automated-maintenance.sh"
)

VIOLATIONS=0
CHANGES=0

# Check if os-changes.log exists
if [ ! -f "$OS_CHANGES_LOG" ]; then
    echo -e "${YELLOW}⚠ Warning: os-changes.log not found${NC}"
    echo "  Creating log file..."
    touch "$OS_CHANGES_LOG"
fi

# Get last backup time (if exists)
if [ -d "$WORKSPACE_ROOT/.backups" ]; then
    LAST_BACKUP=$(ls -t "$WORKSPACE_ROOT/.backups" 2>/dev/null | head -1 || echo "")
    if [ -n "$LAST_BACKUP" ]; then
        LAST_BACKUP_TIME=$(stat -f "%Sm" -t "%Y-%m-%d %H:%M:%S" "$WORKSPACE_ROOT/.backups/$LAST_BACKUP" 2>/dev/null || echo "unknown")
        echo "Last backup: $LAST_BACKUP_TIME"
    else
        LAST_BACKUP_TIME="1970-01-01 00:00:00"
        echo "Last backup: Never"
    fi
else
    LAST_BACKUP_TIME="1970-01-01 00:00:00"
    echo "Last backup: Never"
fi

echo ""
echo "Checking Tier 1 files for undocumented changes..."
echo ""

# Check each Tier 1 file
for file in "${TIER1_FILES[@]}"; do
    FULL_PATH="$WORKSPACE_ROOT/$file"
    
    if [ ! -f "$FULL_PATH" ]; then
        continue
    fi
    
    # Get file modification time
    FILE_MOD_TIME=$(stat -f "%Sm" -t "%Y-%m-%d %H:%M:%S" "$FULL_PATH" 2>/dev/null || echo "unknown")
    
    # Check if file was modified since last backup
    if [[ "$FILE_MOD_TIME" > "$LAST_BACKUP_TIME" ]]; then
        ((CHANGES++))
        echo -e "${CYAN}▶${NC} $file (modified: $FILE_MOD_TIME)"
        
        # Check if change is documented in os-changes.log
        if grep -q "$file" "$OS_CHANGES_LOG"; then
            echo -e "  ${GREEN}✓${NC} Change documented in os-changes.log"
            
            # Check if approved
            if grep "$file" "$OS_CHANGES_LOG" | grep -q "APPROVED: yes"; then
                echo -e "  ${GREEN}✓${NC} User approval recorded"
            else
                echo -e "  ${RED}✗${NC} No user approval found"
                ((VIOLATIONS++))
            fi
            
            # Check if tested
            if grep "$file" "$OS_CHANGES_LOG" | grep -q "TESTED: pass"; then
                echo -e "  ${GREEN}✓${NC} Testing documented (PASS)"
            elif grep "$file" "$OS_CHANGES_LOG" | grep -q "TESTED: pending"; then
                echo -e "  ${YELLOW}⚠${NC} Testing pending"
            else
                echo -e "  ${YELLOW}⚠${NC} No test results documented"
            fi
        else
            echo -e "  ${RED}✗${NC} NOT documented in os-changes.log"
            ((VIOLATIONS++))
        fi
        echo ""
    fi
done

# Summary
echo "========================================"
echo "Summary"
echo "========================================"
echo ""

if [ $CHANGES -eq 0 ]; then
    echo -e "${GREEN}✓${NC} No Tier 1 files modified since last backup"
    echo ""
    exit 0
fi

echo "Tier 1 files changed: $CHANGES"

if [ $VIOLATIONS -eq 0 ]; then
    echo -e "${GREEN}✓${NC} All changes properly documented and approved"
    echo ""
    exit 0
else
    echo -e "${RED}✗${NC} Violations found: $VIOLATIONS"
    echo ""
    echo -e "${YELLOW}Action Required:${NC}"
    echo "1. Document changes in logs/os-changes.log"
    echo "2. Include: timestamp, file, reason, approval, test results"
    echo "3. Get user approval if not already obtained"
    echo "4. Run tests and document results"
    echo ""
    echo -e "${RED}BACKUP HALTED${NC} - Fix violations before proceeding"
    echo ""
    exit 1
fi

