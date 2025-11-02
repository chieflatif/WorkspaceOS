#!/bin/bash

# =============================================================================
# Reject Synthesis Script
# =============================================================================
#
# Purpose: Reject draft synthesis and keep current version
#
# Usage:
#   ./scripts/reject-synthesis.sh [pillar-name]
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

# Directories
WORKSPACE_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
KNOWLEDGE_DIR="$WORKSPACE_ROOT/knowledge-new"

# =============================================================================
# Main
# =============================================================================

if [ $# -lt 1 ]; then
    log_warning "Usage: ./scripts/reject-synthesis.sh [pillar-name]"
    exit 1
fi

pillar_name="$1"
pillar_path="$KNOWLEDGE_DIR/$pillar_name"

if [ ! -d "$pillar_path" ]; then
    log_warning "Pillar not found: $pillar_name"
    exit 1
fi

# Find draft file
draft_file=$(find "$pillar_path" -maxdepth 1 -name "_SYNTHESIS*.DRAFT.md" -type f | head -n 1)

if [ -z "$draft_file" ]; then
    log_warning "No draft synthesis found in $pillar_name"
    exit 0
fi

echo ""
echo "═══════════════════════════════════════════════════════════"
echo "  Reject Synthesis: $pillar_name"
echo "═══════════════════════════════════════════════════════════"
echo ""

# Confirm rejection
read -p "Reject draft synthesis? Current version will be kept. (yes/no): " confirmation

if [ "$confirmation" != "yes" ]; then
    log_info "Rejection cancelled"
    exit 0
fi

# Move draft to rejected folder
rejected_dir="$pillar_path/REJECTED-DRAFTS"
mkdir -p "$rejected_dir"

rejected_name="$(basename "$draft_file" .DRAFT.md).rejected.$(date +%Y%m%d-%H%M%S).md"
rejected_path="$rejected_dir/$rejected_name"

mv "$draft_file" "$rejected_path"

log_success "Draft synthesis rejected"
log_info "Moved to: REJECTED-DRAFTS/$rejected_name"
log_info "Current synthesis remains unchanged"

echo ""

