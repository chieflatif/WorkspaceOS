#!/bin/bash

# =============================================================================
# Rollback Synthesis Script
# =============================================================================
#
# Purpose: Rollback synthesis to previous version
#
# Usage:
#   ./scripts/rollback-synthesis.sh [pillar-name]
#   ./scripts/rollback-synthesis.sh [pillar-name] [backup-file]
#
# =============================================================================

set -e

# Colors
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

log_info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

log_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

log_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

log_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Directories
WORKSPACE_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
KNOWLEDGE_DIR="$WORKSPACE_ROOT/knowledge-new"

# =============================================================================
# Main
# =============================================================================

if [ $# -lt 1 ]; then
    log_error "Usage: ./scripts/rollback-synthesis.sh [pillar-name] [backup-file]"
    exit 1
fi

pillar_name="$1"
pillar_path="$KNOWLEDGE_DIR/$pillar_name"

if [ ! -d "$pillar_path" ]; then
    log_error "Pillar not found: $pillar_name"
    exit 1
fi

# Find synthesis file
synthesis_file=$(find "$pillar_path" -maxdepth 1 -name "_SYNTHESIS*.md" ! -name "*.backup.*" ! -name "*.DRAFT.*" -type f | head -n 1)

if [ -z "$synthesis_file" ]; then
    log_error "No synthesis file found in $pillar_name"
    exit 1
fi

echo ""
echo "═══════════════════════════════════════════════════════════"
echo "  Rollback Synthesis: $pillar_name"
echo "═══════════════════════════════════════════════════════════"
echo ""

# Find backup files
if [ $# -ge 2 ]; then
    # Specific backup provided
    backup_file="$pillar_path/$2"
    
    if [ ! -f "$backup_file" ]; then
        log_error "Backup file not found: $2"
        exit 1
    fi
else
    # List available backups
    log_info "Available backups:"
    echo ""
    
    backups=()
    while IFS= read -r backup; do
        backups+=("$backup")
        echo "  $(( ${#backups[@]} )). $(basename "$backup")"
    done < <(find "$pillar_path" -maxdepth 1 -name "*.backup.*.md" -type f | sort -r)
    
    if [ ${#backups[@]} -eq 0 ]; then
        log_error "No backup files found"
        exit 1
    fi
    
    echo ""
    read -p "Select backup number to restore (1-${#backups[@]}): " backup_num
    
    if ! [[ "$backup_num" =~ ^[0-9]+$ ]] || [ "$backup_num" -lt 1 ] || [ "$backup_num" -gt ${#backups[@]} ]; then
        log_error "Invalid selection"
        exit 1
    fi
    
    backup_file="${backups[$((backup_num-1))]}"
fi

echo ""
log_info "Selected backup: $(basename "$backup_file")"
echo ""

# Confirm rollback
read -p "Rollback to this version? Current version will be backed up. (yes/no): " confirmation

if [ "$confirmation" != "yes" ]; then
    log_warning "Rollback cancelled"
    exit 0
fi

# Backup current version
current_backup="$pillar_path/_SYNTHESIS.backup.$(date +%Y%m%d-%H%M%S).md"
cp "$synthesis_file" "$current_backup"
log_info "Backed up current version: $(basename "$current_backup")"

# Restore from backup
cp "$backup_file" "$synthesis_file"
log_success "Rolled back to: $(basename "$backup_file")"

echo ""
log_success "Rollback complete!"
echo ""
log_info "Current synthesis: $(basename "$synthesis_file")"
log_info "Previous version: $(basename "$current_backup")"
echo ""

