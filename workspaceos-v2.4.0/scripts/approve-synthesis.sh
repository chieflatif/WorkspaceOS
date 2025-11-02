#!/bin/bash

# =============================================================================
# Approve Synthesis Script
# =============================================================================
#
# Purpose: Approve draft synthesis and make it authoritative
#
# Usage:
#   ./scripts/approve-synthesis.sh [pillar-name]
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
    log_error "Usage: ./scripts/approve-synthesis.sh [pillar-name]"
    exit 1
fi

pillar_name="$1"
pillar_path="$KNOWLEDGE_DIR/$pillar_name"

if [ ! -d "$pillar_path" ]; then
    log_error "Pillar not found: $pillar_name"
    exit 1
fi

# Find draft and synthesis files
draft_file=$(find "$pillar_path" -maxdepth 1 -name "_SYNTHESIS*.DRAFT.md" -type f | head -n 1)
synthesis_file=$(find "$pillar_path" -maxdepth 1 -name "_SYNTHESIS*.md" ! -name "*.DRAFT.md" ! -name "*.backup.*" -type f | head -n 1)

if [ -z "$draft_file" ]; then
    log_error "No draft synthesis found in $pillar_name"
    log_info "Generate draft first: ./scripts/smart-synthesis-generator.py $pillar_name"
    exit 1
fi

if [ -z "$synthesis_file" ]; then
    log_error "No synthesis file found in $pillar_name"
    exit 1
fi

echo ""
echo "═══════════════════════════════════════════════════════════"
echo "  Approve Synthesis: $pillar_name"
echo "═══════════════════════════════════════════════════════════"
echo ""

# Show diff
log_info "Showing changes (diff)..."
echo ""

if command -v git &> /dev/null; then
    git diff --no-index --color=always "$synthesis_file" "$draft_file" || true
else
    diff -u "$synthesis_file" "$draft_file" || true
fi

echo ""
echo "─────────────────────────────────────────────────────────"
echo ""

# Confirm approval
read -p "Approve this synthesis? (yes/no): " confirmation

if [ "$confirmation" != "yes" ]; then
    log_warning "Approval cancelled"
    log_info "To reject and keep current: ./scripts/reject-synthesis.sh $pillar_name"
    exit 0
fi

# Backup current synthesis
backup_name="_SYNTHESIS.backup.$(date +%Y%m%d-%H%M%S).md"
backup_path="$pillar_path/$backup_name"

cp "$synthesis_file" "$backup_path"
log_info "Backed up current synthesis: $backup_name"

# Replace with draft
cp "$draft_file" "$synthesis_file"
log_success "Approved synthesis is now authoritative"

# Remove draft
rm "$draft_file"
log_info "Removed draft file"

# Update status in frontmatter
sed -i '' 's/status: draft/status: authoritative/g' "$synthesis_file"
log_info "Updated status to: authoritative"

echo ""
log_success "Synthesis approval complete!"
echo ""
log_info "Synthesis file: $(basename "$synthesis_file")"
log_info "Backup saved: $backup_name"
echo ""

