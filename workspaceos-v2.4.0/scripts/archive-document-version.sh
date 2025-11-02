#!/bin/bash
# archive-document-version.sh - Automatically archive document before modification
# Version: 1.0.0
# Created: 2025-10-15
# Purpose: Create timestamped versions of documents before AI agents modify them

set -euo pipefail

# Configuration
WORKSPACE_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
ARCHIVE_BASE="$WORKSPACE_ROOT/.archive/document-versions"
TIMESTAMP=$(date +%H%M%S)
DATE_DIR=$(date +%Y-%m-%d)
ARCHIVE_DIR="$ARCHIVE_BASE/$DATE_DIR"

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

# Function to archive a document
archive_document() {
    local file_path="$1"
    
    # Validate file exists
    if [ ! -f "$file_path" ]; then
        echo -e "${RED}✗ File not found: $file_path${NC}"
        return 1
    fi
    
    # Create archive directory for today
    mkdir -p "$ARCHIVE_DIR"
    
    # Generate archive filename
    # Convert path to safe filename: assets/vibeos-final.md → assets-vibeos-final-143022.md
    local safe_name=$(echo "$file_path" | sed 's/[\/.]/-/g' | sed 's/^-//')
    local archive_name="${safe_name}-${TIMESTAMP}.md"
    local archive_path="$ARCHIVE_DIR/$archive_name"
    
    # Copy file to archive
    cp "$file_path" "$archive_path"
    
    echo -e "${GREEN}✓ Archived: $file_path${NC}"
    echo -e "  → $archive_path"
    
    # Log the archive operation
    echo "[$(date +%Y-%m-%d\ %H:%M:%S)] Archived: $file_path → $archive_name" >> "$ARCHIVE_BASE/archive-log.txt"
    
    return 0
}

# Function to list versions of a document
list_versions() {
    local file_path="$1"
    local safe_name=$(echo "$file_path" | sed 's/[\/.]/-/g' | sed 's/^-//')
    
    echo "Versions of: $file_path"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    
    if [ ! -d "$ARCHIVE_BASE" ]; then
        echo "No archived versions found"
        return 0
    fi
    
    # Find all versions across all date folders
    find "$ARCHIVE_BASE" -type f -name "${safe_name}-*.md" | sort -r | while read -r version; do
        local version_time=$(basename "$version" | grep -oE '[0-9]{6}' || echo "unknown")
        local version_date=$(basename "$(dirname "$version")")
        local file_size=$(ls -lh "$version" | awk '{print $5}')
        
        echo "  ${version_date} ${version_time} (${file_size}) - $version"
    done
}

# Function to restore a version
restore_version() {
    local archive_path="$1"
    local target_path="$2"
    
    if [ ! -f "$archive_path" ]; then
        echo -e "${RED}✗ Archive not found: $archive_path${NC}"
        return 1
    fi
    
    # Archive current version before restoring
    if [ -f "$target_path" ]; then
        echo "Archiving current version before restore..."
        archive_document "$target_path"
    fi
    
    # Restore the archived version
    cp "$archive_path" "$target_path"
    
    echo -e "${GREEN}✓ Restored: $target_path${NC}"
    echo -e "  From: $archive_path"
    
    # Log the restore operation
    echo "[$(date +%Y-%m-%d\ %H:%M:%S)] Restored: $archive_path → $target_path" >> "$ARCHIVE_BASE/archive-log.txt"
    
    return 0
}

# Main command routing
case "${1:-help}" in
    archive)
        if [ -z "${2:-}" ]; then
            echo -e "${RED}✗ Error: Please specify a file to archive${NC}"
            echo "Usage: $0 archive <file-path>"
            exit 1
        fi
        archive_document "$2"
        ;;
    
    list)
        if [ -z "${2:-}" ]; then
            echo -e "${RED}✗ Error: Please specify a file to list versions for${NC}"
            echo "Usage: $0 list <file-path>"
            exit 1
        fi
        list_versions "$2"
        ;;
    
    restore)
        if [ -z "${2:-}" ] || [ -z "${3:-}" ]; then
            echo -e "${RED}✗ Error: Please specify archive path and target path${NC}"
            echo "Usage: $0 restore <archive-path> <target-path>"
            exit 1
        fi
        restore_version "$2" "$3"
        ;;
    
    help|--help|-h)
        echo "Document Version Archiving System"
        echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
        echo ""
        echo "Usage: $0 <command> [options]"
        echo ""
        echo "Commands:"
        echo "  archive <file>           Archive a document before modification"
        echo "  list <file>              List all archived versions of a document"
        echo "  restore <archive> <file> Restore an archived version"
        echo "  help                     Show this help message"
        echo ""
        echo "Examples:"
        echo "  $0 archive assets/vibeos-final-recommendations.md"
        echo "  $0 list assets/vibeos-final-recommendations.md"
        echo "  $0 restore .archive/document-versions/2025-10-15/assets-vibeos-final-143022.md assets/vibeos-final-recommendations.md"
        echo ""
        echo "Archive Location: $ARCHIVE_BASE"
        echo "Archives are organized by date and purged after 7 days (configurable)"
        ;;
    
    *)
        echo -e "${RED}✗ Unknown command: $1${NC}"
        echo "Run '$0 help' for usage information"
        exit 1
        ;;
esac
