#!/bin/bash

# =============================================================================
# Knowledge Ingestion Script
# =============================================================================
# 
# Purpose: Automatically analyze, classify, and file expert knowledge documents
# 
# Usage:
#   ./scripts/ingest-knowledge.sh           - Process all files in raw/
#   ./scripts/ingest-knowledge.sh --watch   - Continuous monitoring mode
#
# =============================================================================

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Directories
WORKSPACE_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
RAW_DIR="$WORKSPACE_ROOT/knowledge-intake/raw"
PROCESSING_DIR="$WORKSPACE_ROOT/knowledge-intake/processing"
READY_DIR="$WORKSPACE_ROOT/knowledge-intake/ready"
QUARANTINE_DIR="$WORKSPACE_ROOT/knowledge-intake/quarantine"
KNOWLEDGE_DIR="$WORKSPACE_ROOT/knowledge-new"

# Ensure directories exist
mkdir -p "$RAW_DIR" "$PROCESSING_DIR" "$READY_DIR" "$QUARANTINE_DIR"

# =============================================================================
# Helper Functions
# =============================================================================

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

# =============================================================================
# Content Analysis Function
# =============================================================================

analyze_document() {
    local file_path="$1"
    local filename=$(basename "$file_path")
    
    log_info "Analyzing: $filename"
    
    # Extract content (first 2000 characters for analysis)
    local content=$(head -c 2000 "$file_path")
    
    # Initialize classification
    local pillar=""
    local subpillar=""
    local confidence="low"
    
    # Convert to lowercase for matching
    local content_lower=$(echo "$content" | tr '[:upper:]' '[:lower:]')
    
    # =============================================================================
    # PILLAR DETECTION LOGIC
    # =============================================================================
    
    # LinkedIn / Content Strategy Detection
    if echo "$content_lower" | grep -qiE 'linkedin|algorithm|social media|content strategy|post|engagement|reach|carousel|hook'; then
        pillar="content-strategy"
        if echo "$content_lower" | grep -qiE 'linkedin'; then
            subpillar="social-media/linkedin/research"
            confidence="high"
        else
            subpillar="social-media"
            confidence="medium"
        fi
    
    # Sales & GTM Technology Detection
    elif echo "$content_lower" | grep -qiE 'sales tool|crm|martech|vendor|tech stack|sales tech|go.to.market|gtm'; then
        pillar="sales-gtm-technology"
        confidence="high"
        
        if echo "$content_lower" | grep -qiE 'vendor|comparison'; then
            subpillar="vendor-analysis"
        elif echo "$content_lower" | grep -qiE 'tech stack|integration'; then
            subpillar="tech-stack-strategies"
        elif echo "$content_lower" | grep -qiE 'frustration|pain point|problem'; then
            subpillar="frustration-patterns"
        else
            subpillar="tool-comparisons"
        fi
    
    # AI Literacy & Governance Detection
    elif echo "$content_lower" | grep -qiE 'prompt engineering|ai literacy|governance|ai ethics|responsible ai'; then
        pillar="ai-literacy-governance"
        confidence="high"
        
        if echo "$content_lower" | grep -qiE 'prompt|prompting'; then
            subpillar="prompt-engineering/research"
        elif echo "$content_lower" | grep -qiE 'governance|policy|ethics'; then
            subpillar="governance-frameworks"
        else
            subpillar="literacy-training"
        fi
    
    # AI Workflows & Agents Detection
    elif echo "$content_lower" | grep -qiE 'custom gpt|workflow|automation|agent|gpt.*config|autonomous'; then
        pillar="ai-workflows-agents"
        confidence="high"
        
        if echo "$content_lower" | grep -qiE 'custom gpt|gpt.*build'; then
            subpillar="custom-gpts"
        elif echo "$content_lower" | grep -qiE 'automation|workflow'; then
            subpillar="automation-workflows"
        elif echo "$content_lower" | grep -qiE 'agent|autonomous'; then
            subpillar="agent-architectures"
        else
            subpillar="inspiration-builds"
        fi
    
    # Sales Matrix Detection
    elif echo "$content_lower" | grep -qiE 'prospect|qualification|discovery|negotiation|closing|sales stage|pipeline|sales.*process'; then
        pillar="sales-matrix"
        confidence="high"
        
        # Detect specific pipeline stage
        if echo "$content_lower" | grep -qiE 'prospect|lead generation'; then
            subpillar="pipeline-stages/1-prospecting"
        elif echo "$content_lower" | grep -qiE 'qualification|discovery|bant|meddic'; then
            subpillar="pipeline-stages/2-qualification"
        elif echo "$content_lower" | grep -qiE 'demo|solution.*design|presentation'; then
            subpillar="pipeline-stages/3-solution-design"
        elif echo "$content_lower" | grep -qiE 'proposal|value.*justification|business case|roi'; then
            subpillar="pipeline-stages/4-proposal"
        elif echo "$content_lower" | grep -qiE 'negotiation|commitment|objection'; then
            subpillar="pipeline-stages/5-negotiation"
        elif echo "$content_lower" | grep -qiE 'closing|handoff|contract'; then
            subpillar="pipeline-stages/6-closing"
        elif echo "$content_lower" | grep -qiE 'account.*management|expansion|upsell|renewal'; then
            subpillar="pipeline-stages/7-account-management"
        else
            # Check for methodology keywords
            if echo "$content_lower" | grep -qiE 'challenger|spin|sandler|methodology'; then
                subpillar="execution-toolkit"
            else
                subpillar="pipeline-stages"
            fi
        fi
    
    # Personal Context Detection (HIGHEST PRIORITY - check first)
    elif echo "$content_lower" | grep -qiE 'brand.*voice|tone|style|communication.*style|writing.*style'; then
        pillar="personal-context"
        subpillar="communication"
        confidence="high"
    
    elif echo "$content_lower" | grep -qiE 'background|mission|values|philosophy|approach|methodology|who.*i.*am|what.*i.*do'; then
        pillar="personal-context"
        subpillar="core-identity"
        confidence="high"
    
    elif echo "$content_lower" | grep -qiE 'clients|client.*work|portfolio|projects.*completed|business.*model'; then
        pillar="personal-context"
        subpillar="business"
        confidence="high"
    
    # Personal Story Detection
    elif echo "$content_lower" | grep -qiE 'personal.*story|journey|story|experience|interview|reflection'; then
        pillar="personal-story"
        confidence="medium"
        
        if echo "$content_lower" | grep -qiE 'interview'; then
            subpillar="interviews"
        elif echo "$content_lower" | grep -qiE 'reflection'; then
            subpillar="reflections"
        else
            subpillar="story-arcs"
        fi
    
    # Content Strategy / Brand Voice Detection
    elif echo "$content_lower" | grep -qiE 'brand.*voice|copywriting|tone|style|communication'; then
        pillar="content-strategy"
        
        if echo "$content_lower" | grep -qiE 'brand.*voice|tone|style'; then
            subpillar="brand-voice"
        else
            subpillar="copywriting"
        fi
        confidence="medium"
    
    else
        # Could not classify
        pillar="QUARANTINE"
        confidence="none"
    fi
    
    # Return results as pipe-delimited string (no log output in this function)
    echo "$pillar|$subpillar|$confidence"
}

# =============================================================================
# File Movement Function
# =============================================================================

file_document() {
    local file_path="$1"
    local filename=$(basename "$file_path")
    local analysis="$2"
    
    # Parse analysis results (strip any extra output)
    analysis=$(echo "$analysis" | tail -n 1)
    IFS='|' read -r pillar subpillar confidence <<< "$analysis"
    
    if [ "$pillar" = "QUARANTINE" ]; then
        log_warning "Could not classify: $filename → Moving to quarantine"
        mv "$file_path" "$QUARANTINE_DIR/"
        
        # Create analysis report
        cat > "$QUARANTINE_DIR/${filename}.analysis.txt" << EOF
CLASSIFICATION FAILED
=====================
File: $filename
Reason: Could not determine appropriate pillar
Confidence: none

Action Required: Manual review needed

Suggested steps:
1. Review document content
2. Determine correct pillar manually
3. Move to: $KNOWLEDGE_DIR/[pillar]/[subpillar]/
4. Or re-run ingestion with more context
EOF
        return 1
    fi
    
    # Construct destination path
    local dest_dir="$KNOWLEDGE_DIR/$pillar"
    if [ -n "$subpillar" ]; then
        dest_dir="$dest_dir/$subpillar"
    fi
    
    # Ensure destination exists
    mkdir -p "$dest_dir"
    
    # Move file
    mv "$file_path" "$dest_dir/"
    
    log_success "Filed: $filename → $pillar/$subpillar (confidence: $confidence)"
    
    # Log to ingestion history
    echo "$(date '+%Y-%m-%d %H:%M:%S') | $filename | $pillar/$subpillar | $confidence" >> "$WORKSPACE_ROOT/logs/ingestion-history.log"
    
    return 0
}

# =============================================================================
# Process Single File
# =============================================================================

process_file() {
    local file_path="$1"
    local filename=$(basename "$file_path")
    
    # Skip hidden files and README
    if [[ "$filename" == .* ]] || [[ "$filename" == "README.md" ]]; then
        return 0
    fi
    
    # Skip non-markdown/text files (for now)
    if [[ ! "$filename" =~ \.(md|txt|pdf)$ ]]; then
        log_warning "Skipping non-text file: $filename"
        return 0
    fi
    
    log_info "Processing: $filename"
    
    # Move to processing
    mv "$file_path" "$PROCESSING_DIR/"
    local processing_path="$PROCESSING_DIR/$filename"
    
    # Analyze
    local analysis=$(analyze_document "$processing_path")
    
    # File document
    file_document "$processing_path" "$analysis"
    
    return $?
}

# =============================================================================
# Process All Files in Raw
# =============================================================================

process_all() {
    log_info "Processing all files in $RAW_DIR"
    
    local count=0
    local success=0
    local failed=0
    
    for file in "$RAW_DIR"/*; do
        if [ -f "$file" ]; then
            ((count++))
            if process_file "$file"; then
                ((success++))
            else
                ((failed++))
            fi
        fi
    done
    
    echo ""
    log_info "=========================="
    log_info "Ingestion Complete"
    log_info "=========================="
    log_info "Total files: $count"
    log_success "Successfully filed: $success"
    if [ $failed -gt 0 ]; then
        log_warning "Quarantined: $failed"
    fi
    echo ""
}

# =============================================================================
# Watch Mode
# =============================================================================

watch_mode() {
    log_info "Starting watch mode (monitoring $RAW_DIR)"
    log_info "Press Ctrl+C to stop"
    echo ""
    
    while true; do
        # Check for new files
        for file in "$RAW_DIR"/*; do
            if [ -f "$file" ]; then
                process_file "$file"
            fi
        done
        
        # Wait 5 seconds before checking again
        sleep 5
    done
}

# =============================================================================
# Main Execution
# =============================================================================

main() {
    echo ""
    echo "========================================="
    echo "  Knowledge Ingestion System"
    echo "========================================="
    echo ""
    
    # Ensure log directory exists
    mkdir -p "$WORKSPACE_ROOT/logs"
    
    # Check for watch mode
    if [ "$1" = "--watch" ]; then
        watch_mode
    else
        process_all
    fi
}

main "$@"

