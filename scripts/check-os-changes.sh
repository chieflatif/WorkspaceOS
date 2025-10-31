#!/bin/bash
# check-os-changes.sh - OS Change Audit Log System
# Purpose: Track changes to protected system files (.mdc, scripts, governance)
# Usage: Run at end of session via session-close.sh
# Updated: 2025-10-31 for current architecture

set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

WORKSPACE_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
AUDIT_LOG="$WORKSPACE_ROOT/logs/os-changes-audit.log"
TIMESTAMP=$(date +"%Y-%m-%d %H:%M:%S")

# Create audit log if doesn't exist
if [ ! -f "$AUDIT_LOG" ]; then
    cat > "$AUDIT_LOG" << EOF
# WorkspaceOS OS Changes Audit Log
# Purpose: Track all changes to protected system files
# Format: [TIMESTAMP] FILE | CHANGE | APPROVED-BY | STATUS

---

EOF
fi

echo ""
echo -e "${BLUE}🔍 OS Changes Audit${NC}"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

# Protected Files (Current Architecture)
PROTECTED_FILES=(
    ".cursorrules"
    ".cursor/rules/*.mdc"
    "knowledge/governance/os-change-control-policy.md"
    "knowledge/governance/WORKSPACE-REORGANIZATION-PLAN.md"
    "scripts/quick-validate.sh"
    "scripts/automated-maintenance.sh"
    "scripts/session-close.sh"
    "scripts/auto-backup.sh"
)

CHANGES=0
CHANGED_FILES=()

echo "Checking for changes to protected system files..."
echo ""

# Find .mdc files modified in last 4 hours
MDC_CHANGED=$(find "$WORKSPACE_ROOT/.cursor/rules" -name "*.mdc" -type f -mmin -240 2>/dev/null || echo "")
if [ -n "$MDC_CHANGED" ]; then
    while IFS= read -r file; do
        CHANGES=$((CHANGES + 1))
        rel_path=$(echo "$file" | sed "s|$WORKSPACE_ROOT/||")
        CHANGED_FILES+=("$rel_path")
        echo -e "${YELLOW}  Modified: $rel_path${NC}"
    done <<< "$MDC_CHANGED"
fi

# Check other protected files
for pattern in "${PROTECTED_FILES[@]}"; do
    if [[ "$pattern" == *"*"* ]]; then
        continue  # Skip wildcards, already handled
    fi
    
    FULL_PATH="$WORKSPACE_ROOT/$pattern"
    if [ ! -f "$FULL_PATH" ]; then
        continue
    fi
    
    # Check if modified in last 4 hours (typical session length)
    if [ -n "$(find "$FULL_PATH" -mmin -240 2>/dev/null)" ]; then
        CHANGES=$((CHANGES + 1))
        CHANGED_FILES+=("$pattern")
        echo -e "${YELLOW}  Modified: $pattern${NC}"
    fi
done

echo ""

# If no changes, exit success
if [ $CHANGES -eq 0 ]; then
    echo -e "${GREEN}✓ No protected system files modified this session${NC}"
    echo ""
    exit 0
fi

# Changes detected - log them
echo -e "${BLUE}📝 Logging OS changes...${NC}"
echo ""

# Append to audit log
cat >> "$AUDIT_LOG" << LOGENTRY

## Session: $TIMESTAMP

**Changes Detected:** $CHANGES file(s)

LOGENTRY

for file in "${CHANGED_FILES[@]}"; do
    echo "[$TIMESTAMP] $file | Modified in session | User: Latif | Status: Documented" >> "$AUDIT_LOG"
    echo "  - $file" >> "$AUDIT_LOG"
done

echo "" >> "$AUDIT_LOG"
echo "**Action Taken:** Logged for audit trail" >> "$AUDIT_LOG"
echo "" >> "$AUDIT_LOG"

echo -e "${GREEN}✅ OS changes logged to audit trail${NC}"
echo ""
echo "Changed files logged:"
for file in "${CHANGED_FILES[@]}"; do
    echo "  • $file"
done

echo ""
echo "Audit log: $AUDIT_LOG"
echo ""

exit 0

