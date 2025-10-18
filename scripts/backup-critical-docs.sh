#!/bin/bash
# backup-critical-docs.sh - Backup critical documents before changes
# Version: 1.0.0
# Created: 2025-01-09

set -euo pipefail

# Configuration
BACKUP_DIR=".archive/backups"
TIMESTAMP=$(date +%Y%m%d_%H%M%S)

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo "========================================="
echo "Critical Documents Backup"
echo "========================================="
echo ""

# Create backup directory if it doesn't exist
mkdir -p "$BACKUP_DIR"

# Function to backup a file
backup_file() {
    local file="$1"
    local backup_path="$BACKUP_DIR/$(basename "$file" .md)_${TIMESTAMP}.md"
    
    if [ -f "$file" ]; then
        cp "$file" "$backup_path"
        echo -e "${GREEN}✓${NC} Backed up: $file → $backup_path"
        return 0
    else
        echo -e "${YELLOW}⚠${NC} File not found: $file"
        return 1
    fi
}

# Function to find and backup critical documents
backup_critical_docs() {
    local backed_up=0
    local not_found=0
    
    echo "Searching for CRITICAL documents..."
    echo ""
    
    # Find all markdown files with status: CRITICAL in frontmatter
    while IFS= read -r file; do
        if grep -q "^status:.*CRITICAL" "$file" 2>/dev/null; then
            if backup_file "$file"; then
                ((backed_up++))
            else
                ((not_found++))
            fi
        fi
    done < <(find . -type f -name "*.md" ! -path "./.archive/*" ! -path "./node_modules/*")
    
    echo ""
    echo "========================================="
    echo "Backup Summary"
    echo "========================================="
    echo "Files backed up: $backed_up"
    echo "Files not found: $not_found"
    echo "Backup location: $BACKUP_DIR"
    echo ""
}

# Function to backup specific file
backup_specific() {
    local file="$1"
    
    if [ ! -f "$file" ]; then
        echo -e "${RED}✗${NC} Error: File not found: $file"
        exit 1
    fi
    
    backup_file "$file"
    echo ""
    echo "Backup complete: $BACKUP_DIR"
}

# Function to list recent backups
list_backups() {
    echo "Recent backups:"
    echo ""
    
    if [ -d "$BACKUP_DIR" ]; then
        ls -lht "$BACKUP_DIR" | head -20
    else
        echo "No backups found"
    fi
}

# Function to restore a backup
restore_backup() {
    local backup_file="$1"
    
    if [ ! -f "$backup_file" ]; then
        echo -e "${RED}✗${NC} Error: Backup file not found: $backup_file"
        exit 1
    fi
    
    # Extract original filename from backup
    local original_name=$(basename "$backup_file" | sed 's/_[0-9]*_[0-9]*\.md$/.md/')
    
    echo "Restore backup?"
    echo "From: $backup_file"
    echo "To: $original_name"
    read -p "Continue? (y/n) " -n 1 -r
    echo
    
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        cp "$backup_file" "$original_name"
        echo -e "${GREEN}✓${NC} Restored: $original_name"
    else
        echo "Restore cancelled"
    fi
}

# Main script logic
case "${1:-all}" in
    all)
        backup_critical_docs
        ;;
    file)
        if [ -z "${2:-}" ]; then
            echo -e "${RED}✗${NC} Error: Please specify a file to backup"
            echo "Usage: $0 file <path/to/file.md>"
            exit 1
        fi
        backup_specific "$2"
        ;;
    list)
        list_backups
        ;;
    restore)
        if [ -z "${2:-}" ]; then
            echo -e "${RED}✗${NC} Error: Please specify a backup file to restore"
            echo "Usage: $0 restore <path/to/backup.md>"
            exit 1
        fi
        restore_backup "$2"
        ;;
    help|--help|-h)
        echo "Usage: $0 [command] [options]"
        echo ""
        echo "Commands:"
        echo "  all              Backup all CRITICAL documents (default)"
        echo "  file <path>      Backup specific file"
        echo "  list             List recent backups"
        echo "  restore <path>   Restore a backup file"
        echo "  help             Show this help message"
        echo ""
        echo "Examples:"
        echo "  $0                                    # Backup all critical docs"
        echo "  $0 file personal-context/README.md   # Backup specific file"
        echo "  $0 list                               # List recent backups"
        echo "  $0 restore .archive/backups/README_20250109_120000.md"
        ;;
    *)
        echo -e "${RED}✗${NC} Error: Unknown command: $1"
        echo "Run '$0 help' for usage information"
        exit 1
        ;;
esac
