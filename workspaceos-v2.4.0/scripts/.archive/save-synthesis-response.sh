#!/bin/bash

# =============================================================================
# Save Synthesis Response Script
# =============================================================================
#
# Purpose: Save AI-generated synthesis response to draft file
#
# Usage:
#   ./scripts/save-synthesis-response.sh [pillar-name]
#   
#   Then paste AI response when prompted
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
    log_error "Usage: ./scripts/save-synthesis-response.sh [pillar-name]"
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

draft_file="${synthesis_file%.md}.DRAFT.md"

echo ""
echo "═══════════════════════════════════════════════════════════"
echo "  Save AI Synthesis Response: $pillar_name"
echo "═══════════════════════════════════════════════════════════"
echo ""
log_info "Paste AI response below (press Ctrl+D when done):"
echo ""

# Read AI response from stdin
response=$(cat)

if [ -z "$response" ]; then
    log_error "No response provided"
    exit 1
fi

# Save to draft file
echo "$response" > "$draft_file"

log_success "Synthesis saved to draft: $(basename "$draft_file")"
echo ""
log_info "Next steps:"
echo "  1. Review draft: open $draft_file"
echo "  2. Approve: ./scripts/approve-synthesis.sh $pillar_name"
echo "  3. Or reject: ./scripts/reject-synthesis.sh $pillar_name"
echo ""

