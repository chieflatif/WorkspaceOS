#!/bin/bash
# log-os-change.sh - Logs Tier 1 file changes to os-changes.log
# Usage: ./scripts/log-os-change.sh [filename] [reason] [timestamp]

set -e

# Colors
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m'

# Check arguments
if [ $# -lt 2 ]; then
    echo "Usage: ./scripts/log-os-change.sh [filename] [reason] [timestamp]"
    exit 1
fi

FILENAME="$1"
REASON="$2"
TIMESTAMP="${3:-$(date +%Y%m%d-%H%M%S)}"
LOG_FILE="logs/os-changes.log"

# Ensure log directory exists
mkdir -p logs

# Create log entry
LOG_ENTRY="[$(date +%Y-%m-%d\ %H:%M:%S)] Modified: $FILENAME
- Change: $REASON
- Backup: $FILENAME.backup.$TIMESTAMP (if exists)
- Tested: $(date +%Y-%m-%d)
- Logged by: $(whoami)
---"

# Append to log
echo "$LOG_ENTRY" >> "$LOG_FILE"

echo -e "${GREEN}✓ Change logged to: $LOG_FILE${NC}"
echo ""
echo "Log entry:"
echo "$LOG_ENTRY"

exit 0

