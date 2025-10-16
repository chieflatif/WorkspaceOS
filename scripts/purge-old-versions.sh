#!/bin/bash
# purge-old-versions.sh - Automatically purge old document versions
# Version: 1.0.0
# Created: 2025-10-15
# Purpose: Clean up archived document versions older than retention period

set -euo pipefail

# Configuration
WORKSPACE_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
ARCHIVE_BASE="$WORKSPACE_ROOT/.archive/document-versions"
RETENTION_DAYS="${RETENTION_DAYS:-7}"  # Default 7 days, override with env var
PURGE_LOG="$ARCHIVE_BASE/purge-log.txt"

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
BLUE='\033[0;34m'
NC='\033[0m'

echo "========================================="
echo "Document Version Purge"
echo "========================================="
echo ""
echo "Retention period: $RETENTION_DAYS days"
echo "Archive location: $ARCHIVE_BASE"
echo ""

# Check if archive directory exists
if [ ! -d "$ARCHIVE_BASE" ]; then
    echo -e "${YELLOW}⚠ No archive directory found${NC}"
    echo "Nothing to purge"
    exit 0
fi

# Create purge log if it doesn't exist
mkdir -p "$ARCHIVE_BASE"
touch "$PURGE_LOG"

# Calculate cutoff date
CUTOFF_DATE=$(date -v-${RETENTION_DAYS}d +%Y-%m-%d 2>/dev/null || date -d "${RETENTION_DAYS} days ago" +%Y-%m-%d)

echo "Cutoff date: $CUTOFF_DATE"
echo "Directories older than this will be purged"
echo ""

# Find and purge old directories
PURGED_COUNT=0
PURGED_SIZE=0

# Iterate through date directories
for date_dir in "$ARCHIVE_BASE"/[0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]; do
    if [ ! -d "$date_dir" ]; then
        continue
    fi
    
    dir_date=$(basename "$date_dir")
    
    # Compare dates
    if [[ "$dir_date" < "$CUTOFF_DATE" ]]; then
        # Calculate size before deletion
        dir_size=$(du -sh "$date_dir" | cut -f1)
        file_count=$(find "$date_dir" -type f | wc -l | tr -d ' ')
        
        echo -e "${BLUE}Purging: $dir_date ($file_count files, $dir_size)${NC}"
        
        # Log what we're purging
        echo "[$(date +%Y-%m-%d\ %H:%M:%S)] PURGE: $dir_date ($file_count files, $dir_size)" >> "$PURGE_LOG"
        find "$date_dir" -type f | while read -r file; do
            echo "  - $(basename "$file")" >> "$PURGE_LOG"
        done
        
        # Delete the directory
        rm -rf "$date_dir"
        
        ((PURGED_COUNT++))
        PURGED_SIZE=$((PURGED_SIZE + $(echo "$dir_size" | sed 's/[^0-9]//g')))
    fi
done

echo ""
echo "========================================="
echo "Purge Complete"
echo "========================================="
echo ""

if [ $PURGED_COUNT -eq 0 ]; then
    echo -e "${GREEN}✓ No old versions to purge${NC}"
    echo "All archived versions are within retention period"
else
    echo -e "${GREEN}✓ Purged $PURGED_COUNT date directories${NC}"
    echo "Purge log: $PURGE_LOG"
fi

echo ""

# Show remaining archives
echo "Remaining archived versions:"
if [ "$(find "$ARCHIVE_BASE" -type d -name '[0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]' | wc -l | tr -d ' ')" -gt 0 ]; then
    for date_dir in "$ARCHIVE_BASE"/[0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]; do
        if [ -d "$date_dir" ]; then
            dir_date=$(basename "$date_dir")
            file_count=$(find "$date_dir" -type f | wc -l | tr -d ' ')
            dir_size=$(du -sh "$date_dir" 2>/dev/null | cut -f1)
            echo "  - $dir_date: $file_count files ($dir_size)"
        fi
    done
else
    echo "  (none)"
fi

echo ""
