#!/bin/bash
# request-tier1-change.sh - Interactive Tier 1 change request workflow
# Version: 1.0.0
# Created: 2025-10-15
# Purpose: Make it EASY to follow OS change control protocol

set -euo pipefail

# Configuration
WORKSPACE_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
REQUEST_DIR="$WORKSPACE_ROOT/knowledge/governance/change-requests"
OS_CHANGES_LOG="$WORKSPACE_ROOT/logs/os-changes.log"

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
BLUE='\033[0;34m'
NC='\033[0m'

# Check if file provided
if [ $# -eq 0 ]; then
    echo "Usage: $0 <tier1-file> [reason]"
    echo ""
    echo "Example:"
    echo "  $0 .cursorrules \"Add document version control protocol\""
    echo ""
    echo "Tier 1 Files:"
    echo "  - .cursorrules"
    echo "  - .cursorrules-enforcement"
    echo "  - knowledge/governance/os-change-control-policy.md"
    echo "  - knowledge/governance/validation-result-format.md"
    echo "  - scripts/quick-validate.sh"
    echo "  - scripts/automated-maintenance.sh"
    exit 1
fi

FILE_TO_CHANGE="$1"
REASON="${2:-Unspecified}"
TIMESTAMP=$(date +%Y-%m-%d-%H%M%S)
REQUEST_FILE="$REQUEST_DIR/$(basename "$FILE_TO_CHANGE")-$TIMESTAMP.md"

echo "========================================="
echo "Tier 1 Change Request Workflow"
echo "========================================="
echo ""

cd "$WORKSPACE_ROOT"

# Validate file exists and is Tier 1
if [ ! -f "$FILE_TO_CHANGE" ]; then
    echo -e "${RED}✗ File not found: $FILE_TO_CHANGE${NC}"
    exit 1
fi

# Create request directory
mkdir -p "$REQUEST_DIR"

echo -e "${BLUE}Step 1: Creating Backup${NC}"
echo ""

# Run backup
if ./scripts/auto-backup.sh > /dev/null 2>&1; then
    echo -e "${GREEN}✓ Backup created${NC}"
else
    echo -e "${YELLOW}⚠ Backup skipped (no changes or failed)${NC}"
fi
echo ""

echo -e "${BLUE}Step 2: Creating Change Request Document${NC}"
echo ""

# Create change request document
cat > "$REQUEST_FILE" << EOF
---
type: os-change-request
status: pending-approval
created: $(date +%Y-%m-%d)
file: $FILE_TO_CHANGE
risk-level: MEDIUM
---

# OS Change Request: $(basename "$FILE_TO_CHANGE")

**Date:** $(date +%Y-%m-%d\ %H:%M:%S)  
**File:** $FILE_TO_CHANGE  
**Reason:** $REASON

## Current State
File: $FILE_TO_CHANGE
Lines: TBD
Current behavior: [TO BE DOCUMENTED]

## Proposed Change
\`\`\`diff
- [OLD CODE/TEXT - AI TO FILL IN]
+ [NEW CODE/TEXT - AI TO FILL IN]
\`\`\`

## Justification
Why: $REASON
Problem solved: [TO BE DOCUMENTED]
Benefit: [TO BE DOCUMENTED]

## Impact Analysis
Behavioral change: [TO BE DOCUMENTED - How will AI act differently?]
Risk level: MEDIUM
Affected components: [TO BE DOCUMENTED]

## Testing Plan
Test 1: [TO BE DEFINED]
Expected result: [TO BE DEFINED]

## Rollback Plan
If this fails: Restore from backup at .archive/tier1-backups/
Backup location: [SEE BACKUP LOG]
Restoration command: \`cp [backup-path] $FILE_TO_CHANGE\`

## Approval
- [ ] User has reviewed proposed change
- [ ] User approves proceeding
- [ ] Backup confirmed successful
- [ ] Change documented below

## Implementation Notes
[AI TO DOCUMENT: What was actually changed]

## Post-Change Verification
- [ ] Change implemented
- [ ] Tests passed
- [ ] Behavior as expected
- [ ] Logged in os-changes.log
EOF

echo -e "${GREEN}✓ Created: $REQUEST_FILE${NC}"
echo ""

echo -e "${BLUE}Step 3: What Happens Next${NC}"
echo ""
echo "1. AI should fill in the details in: $REQUEST_FILE"
echo "2. AI should show user the proposed change"
echo "3. User reviews and approves/rejects"
echo "4. If approved, AI makes the change"
echo "5. AI logs in os-changes.log with this format:"
echo ""
echo "   [$(date +%Y-%m-%d\ %H:%M:%S)] CHANGE: $FILE_TO_CHANGE | REASON: $REASON | APPROVED: yes | REQUEST: $REQUEST_FILE"
echo ""

# Provide log entry template
LOG_ENTRY="[$(date +%Y-%m-%d\ %H:%M:%S)] CHANGE: $FILE_TO_CHANGE | REASON: $REASON | APPROVED: pending | REQUEST: $REQUEST_FILE"

echo -e "${BLUE}Step 4: After Making Changes${NC}"
echo ""
echo "Run this command to log the change:"
echo ""
echo "echo \"$LOG_ENTRY\" >> $OS_CHANGES_LOG"
echo ""

echo "========================================="
echo "Request Workflow Ready"
echo "========================================="
echo ""
echo "Change request document: $REQUEST_FILE"
echo ""
echo "AI: Please fill in the document, show user the proposed change,"
echo "    and wait for approval before proceeding."
echo ""

exit 0
