#!/bin/bash
# request-protected-edit.sh - Enforces OS Protection Protocol for Tier 1 files
# Usage: ./scripts/request-protected-edit.sh [filename] [reason]

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Check arguments
if [ $# -lt 2 ]; then
    echo -e "${RED}Usage: ./scripts/request-protected-edit.sh [filename] [reason]${NC}"
    echo "Example: ./scripts/request-protected-edit.sh quick-validate.sh 'add date format validation'"
    exit 1
fi

FILENAME="$1"
REASON="$2"
TIMESTAMP=$(date +%Y%m%d-%H%M%S)

# Protected files list (Tier 1)
PROTECTED_FILES=(
    ".cursorrules"
    ".cursorrules-enforcement"
    "scripts/quick-validate.sh"
    "scripts/automated-maintenance.sh"
    "scripts/auto-backup.sh"
    "scripts/safe-document-edit.sh"
    "knowledge/governance/os-change-control-policy.md"
    "knowledge/governance/validation-result-format.md"
    "knowledge/governance/TIER-1-ARCHITECTURE.md"
    "knowledge/governance/TIER-2-WORKSPACEOS-ARCHITECTURE.md"
)

# Check if file is protected
IS_PROTECTED=false
for protected in "${PROTECTED_FILES[@]}"; do
    if [[ "$FILENAME" == *"$protected"* ]] || [[ "$protected" == *"$FILENAME"* ]]; then
        IS_PROTECTED=true
        FULL_PATH="$protected"
        break
    fi
done

if [ "$IS_PROTECTED" = false ]; then
    echo -e "${YELLOW}⚠️  '$FILENAME' is not a protected file${NC}"
    echo "This script is only for Tier 1 Core OS files"
    echo "You can edit this file normally"
    exit 0
fi

# Display protection warning
echo -e "${RED}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${RED}🛑  TIER 1 PROTECTED FILE${NC}"
echo -e "${RED}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${YELLOW}File: ${NC}$FULL_PATH"
echo -e "${YELLOW}Reason: ${NC}$REASON"
echo ""

# Step 1: BACKUP
echo -e "${BLUE}[1/6] Creating backup...${NC}"
if [ -f "$FULL_PATH" ]; then
    BACKUP_PATH="$FULL_PATH.backup.$TIMESTAMP"
    cp "$FULL_PATH" "$BACKUP_PATH"
    echo -e "${GREEN}✓ Backup created: $BACKUP_PATH${NC}"
else
    echo -e "${YELLOW}⚠️  File doesn't exist yet (new file)${NC}"
    BACKUP_PATH="N/A"
fi

# Step 2: DOCUMENT
echo -e "\n${BLUE}[2/6] Creating change request...${NC}"
CHANGE_REQUEST="logs/change-requests/$(basename $FULL_PATH).$TIMESTAMP.txt"
mkdir -p logs/change-requests
cat > "$CHANGE_REQUEST" <<EOF
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
TIER 1 PROTECTED FILE CHANGE REQUEST
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

File: $FULL_PATH
Date: $(date +%Y-%m-%d)
Time: $(date +%H:%M:%S)

REASON FOR CHANGE:
$REASON

BACKUP LOCATION:
$BACKUP_PATH

IMPACT ASSESSMENT:
[To be completed after change]

RISKS:
[To be documented]

TESTING PLAN:
[How to verify change works correctly]

APPROVAL:
[ ] Approved by user
[ ] Tested and verified
[ ] Logged in os-changes.log

ROLLBACK COMMAND:
cp $BACKUP_PATH $FULL_PATH
EOF

echo -e "${GREEN}✓ Change request: $CHANGE_REQUEST${NC}"

# Step 3: APPROVAL
echo -e "\n${BLUE}[3/6] Requesting approval...${NC}"
echo ""
echo -e "${YELLOW}═════════════════════════════════════════${NC}"
echo -e "${YELLOW}APPROVAL REQUIRED${NC}"
echo -e "${YELLOW}═════════════════════════════════════════${NC}"
echo ""
echo "File: $FULL_PATH"
echo "Reason: $REASON"
echo "Backup: $BACKUP_PATH"
echo ""
read -p "Do you approve this change? (yes/no): " approval

if [[ ! "$approval" =~ ^[Yy]es$ ]]; then
    echo -e "\n${RED}❌ Change rejected${NC}"
    echo "No modifications will be made"
    echo "Change request saved: $CHANGE_REQUEST"
    exit 1
fi

echo -e "${GREEN}✓ Change approved${NC}"

# Step 4: PROCEED
echo -e "\n${BLUE}[4/6] Ready to proceed with edit${NC}"
echo ""
echo -e "${GREEN}You can now edit: $FULL_PATH${NC}"
echo ""
echo "After making changes:"
echo "  1. Test the functionality"
echo "  2. Verify no unintended side effects"
echo "  3. Run: ./scripts/log-os-change.sh $FULL_PATH '$REASON' $TIMESTAMP"
echo ""

# Step 5: TEST REMINDER
echo -e "${BLUE}[5/6] Testing checklist:${NC}"
echo "  [ ] Does the changed functionality work?"
echo "  [ ] Are there any error messages?"
echo "  [ ] Do dependent systems still work?"
echo "  [ ] Is there any unexpected behavior?"
echo ""

# Step 6: LOG REMINDER
echo -e "${BLUE}[6/6] After testing, log the change:${NC}"
echo "  ./scripts/log-os-change.sh $FULL_PATH '$REASON' $TIMESTAMP"
echo ""
echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${GREEN}✓ Protocol complete - proceed with edit${NC}"
echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"

exit 0

