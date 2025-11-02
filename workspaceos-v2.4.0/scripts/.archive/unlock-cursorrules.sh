#!/bin/bash

# unlock-cursorrules.sh
# Temporarily makes .cursorrules editable for authorized modifications
# Version: 1.0.0
# Created: 2025-10-16
#
# Requires --confirm flag for safety

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WORKSPACE_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
CURSORRULES_FILE="$WORKSPACE_ROOT/.cursorrules"
BACKUP_DIR="$WORKSPACE_ROOT/.archive/cursorrules-unlocks"
LOG_FILE="$WORKSPACE_ROOT/logs/os-changes.log"

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

# Check for --confirm flag
if [[ "$1" != "--confirm" ]]; then
    echo -e "${RED}❌ ERROR: This script requires the --confirm flag for safety${NC}"
    echo ""
    echo "Usage: ./scripts/unlock-cursorrules.sh --confirm"
    echo ""
    echo -e "${YELLOW}⚠️  WARNING: Unlocking .cursorrules allows modification of core OS rules.${NC}"
    echo "Only proceed if you need to make authorized Tier 1 or Tier 2 changes."
    echo ""
    echo "See: knowledge/governance/os-change-control-policy.md"
    echo ""
    exit 1
fi

# Check if file exists
if [[ ! -f "$CURSORRULES_FILE" ]]; then
    echo -e "${RED}❌ ERROR: $CURSORRULES_FILE not found${NC}"
    exit 1
fi

# Create backup directory if needed
mkdir -p "$BACKUP_DIR"
mkdir -p "$(dirname "$LOG_FILE")"

# Create backup with timestamp
TIMESTAMP=$(date +"%Y%m%d-%H%M%S")
BACKUP_FILE="$BACKUP_DIR/cursorrules-$TIMESTAMP.bak"

echo "🔓 Unlocking .cursorrules for editing..."
echo ""

# Create backup
cp "$CURSORRULES_FILE" "$BACKUP_FILE"
echo -e "${GREEN}✅ Backup created:${NC} $BACKUP_FILE"

# Get current permissions (cross-platform)
if [[ "$OSTYPE" == "darwin"* ]]; then
    CURRENT_PERMS=$(stat -f "%A" "$CURSORRULES_FILE")
else
    CURRENT_PERMS=$(stat -c "%a" "$CURSORRULES_FILE")
fi
echo -e "${BLUE}📋 Current permissions:${NC} $CURRENT_PERMS"

# Make writable
chmod 644 "$CURSORRULES_FILE"
echo -e "${GREEN}✅ File is now writable${NC} (644)"

# Log the action
echo "[$TIMESTAMP] .cursorrules unlocked for editing (backup: $BACKUP_FILE)" >> "$LOG_FILE"

echo ""
echo "═══════════════════════════════════════════════════════════"
echo -e "${YELLOW}⚠️  IMPORTANT:${NC}"
echo "1. Make your changes carefully"
echo "2. Follow OS Change Control Protocol for Tier 1 changes"
echo "3. Run validation after changes: ./scripts/quick-validate.sh .cursorrules"
echo "4. Re-lock when done: chmod 444 .cursorrules"
echo "═══════════════════════════════════════════════════════════"
echo ""
echo -e "${BLUE}Backup location:${NC} $BACKUP_FILE"
echo -e "${BLUE}Action logged to:${NC} $LOG_FILE"
echo ""

