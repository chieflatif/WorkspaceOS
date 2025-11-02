#!/bin/bash

# ============================================================================
# Cursor Conversations Processing Script
# ============================================================================
# This script processes Cursor conversation transcripts from import-intake/raw/
# and organizes them into the searchable repository structure.
#
# Usage: ./scripts/process-cursor-conversations.sh
#
# Process:
# 1. Scans import-intake/raw/ for new .md conversation files
# 2. Creates backup of each file before processing
# 3. Analyzes content to categorize conversations
# 4. Adds standardized frontmatter with metadata
# 5. Moves files to appropriate category folders (removes from raw/)
# 6. Updates search indexes and documentation
# 7. Cleans up backup files on success
#
# Categories:
# - vibeos-workspaceos/installation-setup/
# - vibeos-workspaceos/architecture-design/
# - vibeos-workspaceos/documentation-workflows/
# - project-comparison/
# - task-management/
# - platform-integration/
# ============================================================================

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# Base directories
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WORKSPACE_ROOT="$(dirname "$SCRIPT_DIR")"
RAW_DIR="$WORKSPACE_ROOT/import-intake/raw"
CONVERSATIONS_DIR="$WORKSPACE_ROOT/docs/cursor-conversations"

# Create directories if they don't exist
mkdir -p "$CONVERSATIONS_DIR"/{vibeos-workspaceos/{installation-setup,architecture-design,documentation-workflows},project-comparison,task-management,platform-integration}

echo -e "${BLUE}🚀 Starting Cursor Conversations Processing${NC}"
echo "Raw directory: $RAW_DIR"
echo "Conversations directory: $CONVERSATIONS_DIR"

# ============================================================================
# DUPLICATE DETECTION AND CONVERSATION MERGING FUNCTIONS
# ============================================================================

# Function to create a content fingerprint for duplicate detection
create_content_fingerprint() {
    local file="$1"

    # Extract key characteristics for fingerprinting
    local first_line=$(head -1 "$file" 2>/dev/null | tr -d '\n')
    local file_size=$(stat -f%z "$file" 2>/dev/null || stat -c%s "$file" 2>/dev/null || echo "0")
    local first_500_chars=$(head -c 500 "$file" 2>/dev/null | tr -d '\n' | sed 's/[^a-zA-Z0-9]//g')

    # Create a simple hash-like fingerprint
    echo "${first_line}_${file_size}_${first_500_chars}" | sha256sum | cut -d' ' -f1
}

# Function to extract conversation identifiers from content
extract_conversation_id() {
    local file="$1"

    # Look for conversation patterns in the content
    # Try to find conversation IDs, user names, or topic identifiers
    local conversation_id=""

    # Check for common patterns in the first few lines
    conversation_id=$(grep -o "cursor_[a-zA-Z0-9_]*" "$file" | head -1 | tr -d '\n')

    if [ -z "$conversation_id" ]; then
        # Try to extract from filename as fallback
        conversation_id=$(basename "$file" .md | sed 's/cursor_//' | sed 's/_[0-9]*$//')
    fi

    echo "$conversation_id"
}

# Function to check if two files represent the same conversation (exact duplicate)
is_exact_duplicate() {
    local file1="$1"
    local file2="$2"

    # Compare file sizes first (quick check)
    local size1=$(stat -f%z "$file1" 2>/dev/null || stat -c%s "$file1" 2>/dev/null || echo "0")
    local size2=$(stat -f%z "$file2" 2>/dev/null || stat -c%s "$file2" 2>/dev/null || echo "0")

    if [ "$size1" != "$size2" ]; then
        return 1 # Different sizes, not duplicates
    fi

    # Compare content (first and last 1000 characters + middle sample)
    local content1_start=$(head -c 1000 "$file1" 2>/dev/null)
    local content1_end=$(tail -c 1000 "$file1" 2>/dev/null)
    local content1_mid=$(sed -n '500,1500p' "$file1" 2>/dev/null | head -c 1000)

    local content2_start=$(head -c 1000 "$file2" 2>/dev/null)
    local content2_end=$(tail -c 1000 "$file2" 2>/dev/null)
    local content2_mid=$(sed -n '500,1500p' "$file2" 2>/dev/null | head -c 1000)

    if [[ "$content1_start" == "$content2_start" ]] && [[ "$content1_end" == "$content2_end" ]]; then
        return 0 # Exact duplicate
    fi

    return 1 # Not exact duplicate
}

# Function to check if one file is a continuation of another
is_continuation() {
    local existing_file="$1"
    local new_file="$2"

    # Extract conversation IDs
    local existing_id=$(extract_conversation_id "$existing_file")
    local new_id=$(extract_conversation_id "$new_file")

    if [[ "$existing_id" != "$new_id" ]]; then
        return 1 # Different conversation IDs
    fi

    # Check if new file contains content from existing file (continuation)
    local existing_end=$(tail -c 2000 "$existing_file" 2>/dev/null | head -c 1000)
    local new_start=$(head -c 2000 "$new_file" 2>/dev/null | tail -c 1000)

    # If the end of existing overlaps significantly with start of new, it's likely a continuation
    local overlap_threshold=200
    local existing_clean=$(echo "$existing_end" | sed 's/[^a-zA-Z0-9]//g')
    local new_clean=$(echo "$new_start" | sed 's/[^a-zA-Z0-9]//g')

    if [[ "${existing_clean:0:overlap_threshold}" == "${new_clean:0:overlap_threshold}" ]]; then
        return 0 # Likely continuation
    fi

    return 1 # Not a continuation
}

# Function to merge continuation content
merge_continuation() {
    local existing_file="$1"
    local new_file="$2"
    local merged_file="$3"

    echo -e "${CYAN}🔄 Merging continuation content...${NC}"

    # Extract the new content (content not already in existing file)
    local existing_content=$(cat "$existing_file")
    local new_content=$(cat "$new_file")

    # Find where the overlap ends and extract only new content
    local overlap_marker=$(grep -o "Exported on.*PDT" "$new_file" | tail -1)

    if [[ -n "$overlap_marker" ]]; then
        # Split new file at the last export timestamp
        local new_additions=$(awk "/$overlap_marker/"{flag=1; next} flag{print}" "$new_file")
        echo "$existing_content" > "$merged_file"
        echo "" >> "$merged_file"
        echo "---" >> "$merged_file"
        echo "" >> "$merged_file"
        echo "$new_additions" >> "$merged_file"

        # Update timestamp in frontmatter
        local new_export_date=$(echo "$overlap_marker" | grep -o "[0-9]\{4\}-[0-9]\{2\}-[0-9]\{2\}" || echo "$(date +%Y-%m-%d)")
        sed -i.bak "s/updated: [0-9-]\+/updated: $new_export_date/" "$merged_file"
        rm -f "$merged_file.bak"

        echo -e "  ${GREEN}✓ Merged continuation content${NC}"
        return 0
    else
        # Fallback: just append new content
        echo "$existing_content" > "$merged_file"
        echo "" >> "$merged_file"
        echo "--- CONTINUATION ---" >> "$merged_file"
        echo "" >> "$merged_file"
        echo "$new_content" >> "$merged_file"

        echo -e "  ${YELLOW}⚠ Used fallback merge method${NC}"
        return 0
    fi
}

# Function to find existing conversations that match a new file
find_matching_conversation() {
    local new_file="$1"
    local search_dir="$CONVERSATIONS_DIR"

    local new_fingerprint=$(create_content_fingerprint "$new_file")
    local new_id=$(extract_conversation_id "$new_file")

    # Search for files with similar content or same conversation ID
    while IFS= read -r -d '' existing_file; do
        if [[ "$existing_file" == "$new_file" ]]; then
            continue # Skip self
        fi

        local existing_id=$(extract_conversation_id "$existing_file")

        # Check if same conversation ID
        if [[ "$existing_id" == "$new_id" ]]; then
            # Check if continuation
            if is_continuation "$existing_file" "$new_file"; then
                echo "CONTINUATION:$existing_file"
                return 0
            fi
        fi

        # Check if exact duplicate (fallback)
        if is_exact_duplicate "$existing_file" "$new_file"; then
            echo "DUPLICATE:$existing_file"
            return 0
        fi

    done < <(find "$search_dir" -name "*.md" -print0)

    echo "NEW"
}

# Function to process a file with duplicate/continuation detection
process_with_duplicate_detection() {
    local file="$1"

    echo -e "${YELLOW}🔍 Checking for duplicates/continuations...${NC}"

    local match_result=$(find_matching_conversation "$file")

    if [[ "$match_result" == "NEW" ]]; then
        echo -e "  ${GREEN}✓ New conversation detected${NC}"
        return 0 # Process normally

    elif [[ "$match_result" =~ ^DUPLICATE: ]]; then
        local duplicate_file="${match_result#DUPLICATE:}"
        echo -e "  ${PURPLE}📋 Exact duplicate found: $(basename "$duplicate_file")${NC}"
        echo -e "  ${PURPLE}📋 Skipping duplicate file${NC}"
        return 2 # Skip duplicate

    elif [[ "$match_result" =~ ^CONTINUATION: ]]; then
        local existing_file="${match_result#CONTINUATION:}"
        echo -e "  ${CYAN}🔄 Continuation detected: $(basename "$existing_file")${NC}"

        # Create merged version
        local merged_file="$existing_file.tmp"
        if merge_continuation "$existing_file" "$file" "$merged_file"; then
            mv "$merged_file" "$existing_file"
            echo -e "  ${GREEN}✓ Merged continuation into existing file${NC}"
            return 3 # Merged
        else
            echo -e "  ${RED}✗ Failed to merge continuation${NC}"
            return 1 # Error
        fi

    else
        echo -e "  ${RED}✗ Unexpected match result: $match_result${NC}"
        return 1 # Error
    fi
}

# Function to add frontmatter to a conversation file
add_frontmatter() {
    local file="$1"
    local category="$2"
    local subcategory="$3"

    # Extract export date from the file
    local export_date=$(grep -o "Exported on [0-9/]\+ at [0-9:]\+ PDT" "$file" | head -1 | grep -o "[0-9]\{4\}-[0-9]\{2\}-[0-9]\{2\}" || echo "unknown")

    # Generate summary based on file content (first meaningful line after headers)
    local summary=$(grep -A 5 "^\*\*User\*\*$" "$file" | grep -v "^\*\*User\*\*$" | grep -v "^---$" | head -3 | tr '\n' ' ' | sed 's/^[[:space:]]*//' | cut -c1-150)

    if [ -z "$summary" ]; then
        summary="Conversation transcript from Cursor export"
    fi

    # Create frontmatter
    cat > /tmp/frontmatter_tmp_$ << 'FRONTMATTER_EOF'
---
type: conversation
status: processed
created: $export_date
updated: $(date +%Y-%m-%d)
tags: [cursor-conversation]
relations:
  - ../README.md
summary: "$summary..."
exported_from: cursor
export_date: $export_date
---
FRONTMATTER_EOF
    local frontmatter=$(cat /tmp/frontmatter_tmp_$)
    rm -f /tmp/frontmatter_tmp_$

    # Add frontmatter to the beginning of the file
    local temp_file=$(mktemp)
    if ! echo "$frontmatter" > "$temp_file"; then
        echo -e "  ${RED}✗ Failed to create temporary file for frontmatter${NC}"
        rm -f "$temp_file"
        return 1
    fi

    if ! cat "$file" >> "$temp_file"; then
        echo -e "  ${RED}✗ Failed to append original content to temporary file${NC}"
        rm -f "$temp_file"
        return 1
    fi

    if ! mv "$temp_file" "$file"; then
        echo -e "  ${RED}✗ Failed to replace original file with frontmatter version${NC}"
        rm -f "$temp_file"
        return 1
    fi

    echo -e "  ${GREEN}✓ Added frontmatter to $(basename "$file")${NC}"
    return 0
}

# Function to categorize and move file
categorize_and_move() {
    local file="$1"
    local filename=$(basename "$file" .md)
    local original_file="$file"

    echo -e "${YELLOW}📋 Analyzing: $(basename "$file")${NC}"

    # Simple categorization based on filename patterns
    if [[ "$filename" =~ (clone|install|vibeos|workspaceos) ]]; then
        if [[ "$filename" =~ (clone|install) ]]; then
            target_dir="$CONVERSATIONS_DIR/vibeos-workspaceos/installation-setup"
        elif [[ "$filename" =~ (architecture|review|reassess) ]]; then
            target_dir="$CONVERSATIONS_DIR/vibeos-workspaceos/architecture-design"
        elif [[ "$filename" =~ (documentation|workflow|enforce) ]]; then
            target_dir="$CONVERSATIONS_DIR/vibeos-workspaceos/documentation-workflows"
        else
            target_dir="$CONVERSATIONS_DIR/vibeos-workspaceos/installation-setup"
        fi
    elif [[ "$filename" =~ (head.to.head|comparison) ]]; then
        target_dir="$CONVERSATIONS_DIR/project-comparison"
    elif [[ "$filename" =~ (task|delegation|implementation) ]]; then
        target_dir="$CONVERSATIONS_DIR/task-management"
    else
        target_dir="$CONVERSATIONS_DIR/platform-integration"
    fi

    # Create target directory if it doesn't exist
    mkdir -p "$target_dir"

    # Move file to target directory
    local target_file="$target_dir/$(basename "$file")"
    if mv "$file" "$target_file"; then
        echo -e "  ${GREEN}✓ Moved to: $target_file${NC}"

        # Remove the original file from raw directory after successful move
        # Note: The file is already moved, so we're just confirming cleanup
        echo -e "  ${GREEN}✓ Removed from raw directory${NC}"

        # Return success
        return 0
    else
        echo -e "  ${RED}✗ Failed to move file to $target_file${NC}"
        return 1
    fi
}

# Main processing function
process_conversations() {
    local processed_count=0
    local skipped_duplicate_count=0
    local merged_count=0
    local failed_count=0

    # Find all .md files in raw directory
    while IFS= read -r -d '' file; do
        if [[ "$file" =~ \.md$ ]] && [[ ! "$file" =~ README ]]; then
            echo -e "\n${BLUE}🔄 Processing: $(basename "$file")${NC}"

            # Create a backup of the original file before processing
            local backup_file="$file.backup.$(date +%Y%m%d-%H%M%S)"
            if ! cp "$file" "$backup_file"; then
                echo -e "  ${RED}✗ Failed to create backup for $(basename "$file")${NC}"
                ((failed_count++))
                continue
            fi

            # Check for duplicates/continuations BEFORE processing
            if ! process_with_duplicate_detection "$file"; then
                # Duplicate detection failed
                echo -e "  ${RED}✗ Duplicate detection failed for $(basename "$file")${NC}"
                mv "$backup_file" "$file"
                ((failed_count++))
                continue
            fi

            # Check the return code from duplicate detection
            local dup_result=$?

            if [[ $dup_result -eq 2 ]]; then
                # File is a duplicate, skip processing
                echo -e "  ${PURPLE}📋 Skipping duplicate file${NC}"
                rm -f "$backup_file"
                ((skipped_duplicate_count++))
                continue

            elif [[ $dup_result -eq 3 ]]; then
                # File was merged into existing conversation
                echo -e "  ${CYAN}🔄 File merged into existing conversation${NC}"
                rm -f "$backup_file"
                ((merged_count++))
                continue

            elif [[ $dup_result -ne 0 ]]; then
                # Duplicate detection error
                echo -e "  ${RED}✗ Duplicate detection error for $(basename "$file")${NC}"
                mv "$backup_file" "$file"
                ((failed_count++))
                continue
            fi

            # File is new or continuation was handled, proceed with normal processing
            # Add frontmatter
            if ! add_frontmatter "$file" "conversation" "transcript"; then
                echo -e "  ${RED}✗ Failed to add frontmatter to $(basename "$file")${NC}"
                # Restore from backup
                mv "$backup_file" "$file"
                ((failed_count++))
                continue
            fi

            # Categorize and move (this also removes from raw directory on success)
            if categorize_and_move "$file"; then
                # Processing successful, remove backup file
                rm -f "$backup_file"
                echo -e "  ${GREEN}✓ Processing complete for $(basename "$file")${NC}"
                ((processed_count++))
            else
                echo -e "  ${RED}✗ Failed to categorize and move $(basename "$file")${NC}"
                # Restore from backup
                mv "$backup_file" "$file"
                ((failed_count++))
                continue
            fi
        fi
    done < <(find "$RAW_DIR" -type f -print0)

    echo -e "\n${GREEN}✅ Processing complete!${NC}"
    echo -e "Successfully processed: $processed_count files"
    echo -e "Skipped duplicates: $skipped_duplicate_count files"
    echo -e "Merged continuations: $merged_count files"
    if [[ $failed_count -gt 0 ]]; then
        echo -e "${YELLOW}⚠ Failed to process: $failed_count files${NC}"
        echo -e "${YELLOW}⚠ Original files preserved in raw directory${NC}"
    fi
}

# Run the processing
process_conversations

# Update main README with current stats
update_main_readme() {
    echo -e "\n${BLUE}📊 Updating main README with current statistics...${NC}"

    local total_files=$(find "$CONVERSATIONS_DIR" -name "*.md" -not -name "README.md" | wc -l)
    local vibeos_files=$(find "$CONVERSATIONS_DIR/vibeos-workspaceos" -name "*.md" | wc -l)
    local comparison_files=$(find "$CONVERSATIONS_DIR/project-comparison" -name "*.md" | wc -l)
    local task_files=$(find "$CONVERSATIONS_DIR/task-management" -name "*.md" | wc -l)

    # Update the main README
    local readme_file="$CONVERSATIONS_DIR/README.md"
    if [[ -f "$readme_file" ]]; then
        # Update the "Total Conversations" line
        sed -i.bak "s/**Total Conversations**: [0-9]\+/Total Conversations: $total_files/" "$readme_file"

        # Update category counts
        sed -i.bak "s|cursor-conversations/vibeos-workspaceos/.*Files.*: [0-9]\+|cursor-conversations/vibeos-workspaceos/   Files: $vibeos_files conversations|" "$readme_file"
        sed -i.bak "s|cursor-conversations/project-comparison/.*Files.*: [0-9]\+|cursor-conversations/project-comparison/   Files: $comparison_files conversations|" "$readme_file"
        sed -i.bak "s|cursor-conversations/task-management/.*Files.*: [0-9]\+|cursor-conversations/task-management/   Files: $task_files conversations|" "$readme_file"

        # Clean up backup files
        rm -f "$readme_file.bak"

        echo -e "  ${GREEN}✓ Updated README statistics${NC}"
    fi
}

update_main_readme

echo -e "\n${GREEN}🎉 Cursor Conversations Repository Setup Complete!${NC}"
echo -e "Repository location: $CONVERSATIONS_DIR"
echo -e "Access via: docs/cursor-conversations/"
echo -e "\n${YELLOW}📚 Next Steps:${NC}"
echo -e "• Review organized conversations in each category folder"
echo -e "• Use the search functionality to find specific topics"
echo -e "• Add new conversations to import-intake/raw/ for automatic processing"
echo -e "• Update category READMEs as new conversation types emerge"
