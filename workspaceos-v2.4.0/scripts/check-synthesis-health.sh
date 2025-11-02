#!/bin/bash

# =============================================================================
# Synthesis Health Check Script
# =============================================================================
#
# Purpose: Check health of all syntheses and flag which need regeneration
#
# Usage:
#   ./scripts/check-synthesis-health.sh           - Check all syntheses
#   ./scripts/check-synthesis-health.sh linkedin  - Check specific pillar
#
# =============================================================================

set -e

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# Directories
WORKSPACE_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
KNOWLEDGE_DIR="$WORKSPACE_ROOT/knowledge-new"

# Thresholds
NEW_DOCS_THRESHOLD=3  # Flag for review when 3+ new docs added

# =============================================================================
# Helper Functions
# =============================================================================

log_info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

log_success() {
    echo -e "${GREEN}[✓]${NC} $1"
}

log_warning() {
    echo -e "${YELLOW}[!]${NC} $1"
}

log_action() {
    echo -e "${CYAN}[ACTION]${NC} $1"
}

# =============================================================================
# Get Synthesis Last Updated Date
# =============================================================================

get_synthesis_date() {
    local synthesis_file="$1"
    
    if [ ! -f "$synthesis_file" ]; then
        echo "never"
        return
    fi
    
    # Extract updated date from frontmatter
    local updated_date=$(grep "^updated:" "$synthesis_file" | cut -d':' -f2- | tr -d ' ')
    
    if [ -z "$updated_date" ]; then
        # Fall back to file modification time
        updated_date=$(date -r "$synthesis_file" +%Y-%m-%d 2>/dev/null || stat -f %Sm -t %Y-%m-%d "$synthesis_file" 2>/dev/null || echo "unknown")
    fi
    
    echo "$updated_date"
}

# =============================================================================
# Count New Research Documents
# =============================================================================

count_new_docs() {
    local pillar_path="$1"
    local since_date="$2"
    
    if [ "$since_date" = "never" ] || [ "$since_date" = "unknown" ]; then
        # Count all docs
        find "$pillar_path" -path "*/research/*.md" -type f 2>/dev/null | wc -l | tr -d ' '
        return
    fi
    
    # Convert date to epoch for comparison
    local since_epoch=$(date -j -f "%Y-%m-%d" "$since_date" +%s 2>/dev/null || echo "0")
    
    # Count files modified after synthesis date
    local count=0
    while IFS= read -r file; do
        local file_epoch=$(stat -f %m "$file" 2>/dev/null || echo "0")
        if [ "$file_epoch" -gt "$since_epoch" ]; then
            ((count++))
        fi
    done < <(find "$pillar_path" -path "*/research/*.md" -type f 2>/dev/null)
    
    echo "$count"
}

# =============================================================================
# Check Single Pillar
# =============================================================================

check_pillar() {
    local pillar_path="$1"
    local pillar_name=$(basename "$pillar_path")
    
    # Find synthesis file
    local synthesis_file=$(find "$pillar_path" -maxdepth 1 -name "_SYNTHESIS*.md" -type f 2>/dev/null | head -n 1)
    
    if [ -z "$synthesis_file" ]; then
        return  # Skip if no synthesis file
    fi
    
    # Get synthesis date
    local last_updated=$(get_synthesis_date "$synthesis_file")
    
    # Count new documents
    local new_docs=$(count_new_docs "$pillar_path" "$last_updated")
    
    # Count total research docs
    local total_docs=$(find "$pillar_path" -path "*/research/*.md" -type f 2>/dev/null | wc -l | tr -d ' ')
    
    # Determine status
    local status="up-to-date"
    local action=""
    
    if [ "$last_updated" = "never" ]; then
        status="never-generated"
        action="Generate initial synthesis"
    elif [ "$new_docs" -ge "$NEW_DOCS_THRESHOLD" ]; then
        status="needs-update"
        action="Regeneration recommended"
    elif [ "$new_docs" -gt 0 ]; then
        status="minor-update"
        action="Minor update suggested"
    fi
    
    # Output
    echo ""
    echo "─────────────────────────────────────────────────────────"
    echo -e "${CYAN}${pillar_name}${NC}"
    echo "─────────────────────────────────────────────────────────"
    echo "  Synthesis: $(basename "$synthesis_file")"
    echo "  Last updated: $last_updated"
    echo "  Total research docs: $total_docs"
    echo "  New docs since update: $new_docs"
    
    case "$status" in
        "up-to-date")
            log_success "Up to date"
            ;;
        "minor-update")
            log_warning "Minor update available"
            log_action "$action"
            echo "  Command: ./scripts/smart-synthesis-generator.py $pillar_name"
            ;;
        "needs-update")
            log_warning "Update recommended ($new_docs new documents)"
            log_action "$action"
            echo "  Command: ./scripts/smart-synthesis-generator.py $pillar_name"
            ;;
        "never-generated")
            log_warning "Never generated"
            log_action "$action"
            echo "  Command: ./scripts/smart-synthesis-generator.py $pillar_name"
            ;;
    esac
    
    # Return status code for automation
    if [ "$status" = "needs-update" ] || [ "$status" = "never-generated" ]; then
        return 1  # Needs attention
    else
        return 0  # OK
    fi
}

# =============================================================================
# Main Execution
# =============================================================================

main() {
    echo ""
    echo "═══════════════════════════════════════════════════════════"
    echo "  Synthesis Health Check"
    echo "═══════════════════════════════════════════════════════════"
    
    local needs_attention=0
    local total_checked=0
    
    if [ $# -gt 0 ]; then
        # Check specific pillar
        pillar_path="$KNOWLEDGE_DIR/$1"
        
        if [ ! -d "$pillar_path" ]; then
            log_error "Pillar not found: $1"
            exit 1
        fi
        
        check_pillar "$pillar_path"
        exit_code=$?
        
        if [ $exit_code -ne 0 ]; then
            ((needs_attention++))
        fi
        ((total_checked++))
    else
        # Check all pillars
        for pillar_path in "$KNOWLEDGE_DIR"/*; do
            if [ -d "$pillar_path" ] && [[ ! "$(basename "$pillar_path")" =~ ^_ ]]; then
                check_pillar "$pillar_path"
                exit_code=$?
                
                if [ $exit_code -ne 0 ]; then
                    ((needs_attention++))
                fi
                ((total_checked++))
            fi
        done
    fi
    
    # Summary
    echo ""
    echo "═══════════════════════════════════════════════════════════"
    echo "  Summary"
    echo "═══════════════════════════════════════════════════════════"
    echo "  Pillars checked: $total_checked"
    
    if [ $needs_attention -eq 0 ]; then
        log_success "All syntheses up to date"
    else
        log_warning "$needs_attention synthesis(es) need attention"
        echo ""
        log_action "Run regeneration commands above to update"
    fi
    
    echo ""
}

main "$@"

