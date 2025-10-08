#!/bin/bash

# search-docs.sh
# Search documents by frontmatter fields (title, tags, summary) and content
# Return ranked results with relevance scoring

set -euo pipefail

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to print colored output
print_color() {
    local color=$1
    local message=$2
    echo -e "${color}${message}${NC}"
}

usage() {
    print_color $BLUE "🔍 Cursor Workspace Document Search"
    echo ""
    echo "Usage: $0 <query> [options]"
    echo ""
    echo "Options:"
    echo "  -t, --type <type>     Filter by document type (doc, decision, status, readme, log, template)"
    echo "  -p, --project <proj>  Filter by project name"
    echo "  -s, --status <status> Filter by document status"
    echo "  -m, --max <number>    Maximum results to show (default: 20)"
    echo "  -f, --format <fmt>    Output format (brief, detailed, json)"
    echo ""
    echo "Examples:"
    echo "  $0 \"email writing\"                    # Search for email writing content"
    echo "  $0 \"prompt engineering\" -t doc       # Search docs about prompt engineering"
    echo "  $0 \"communication\" -p cursor-workspace -m 10  # Search communication in workspace project"
    echo "  $0 \"sales\" -f json                    # Get sales content in JSON format"
    echo ""
    exit 1
}

# Check arguments
if [ $# -eq 0 ]; then
    usage
fi

query="$1"
shift

# Parse options
type_filter=""
project_filter=""
status_filter=""
max_results=20
format="brief"

while [ $# -gt 0 ]; do
    case $1 in
        -t|--type)
            type_filter="$2"
            shift 2
            ;;
        -p|--project)
            project_filter="$2"
            shift 2
            ;;
        -s|--status)
            status_filter="$2"
            shift 2
            ;;
        -m|--max)
            max_results="$2"
            shift 2
            ;;
        -f|--format)
            format="$2"
            shift 2
            ;;
        -h|--help)
            usage
            ;;
        *)
            print_color $RED "❌ Unknown option: $1"
            usage
            ;;
    esac
done

# Validate format
if [[ ! "$format" =~ ^(brief|detailed|json)$ ]]; then
    print_color $RED "❌ Invalid format: $format"
    print_color $YELLOW "Valid formats: brief, detailed, json"
    exit 1
fi

# Check if we're in the right directory
script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
workspace_root="$(dirname "$script_dir")"

if [ ! -d "$workspace_root/cursor-workspace" ]; then
    print_color $RED "❌ Error: Not in Cursor Workspace directory"
    exit 1
fi

cd "$workspace_root"

print_color $BLUE "🔍 Searching for: \"$query\""
echo ""

# Find all markdown files and apply filters in the loop
all_files=$(find cursor-workspace -name "*.md" -type f)

# Execute search and process results
results=""
while IFS= read -r file; do
    # Skip if file doesn't exist or isn't readable
    [ -f "$file" ] || continue

    # Extract frontmatter
    fm=$(awk '/^```json frontmatter/{flag=1;next}/^```/{if(flag){flag=0;print "__END__"}}flag' "$file") || true
    if [ -z "$fm" ]; then
        continue
    fi

    # Parse JSON
    title=$(echo "$fm" | jq -r '.title // "Untitled"' 2>/dev/null || echo "Untitled")
    project=$(echo "$fm" | jq -r '.project // "unknown"' 2>/dev/null || echo "unknown")
    status=$(echo "$fm" | jq -r '.status // "unknown"' 2>/dev/null || echo "unknown")
    tags=$(echo "$fm" | jq -r '.tags // []' 2>/dev/null || echo "[]")
    summary=$(echo "$fm" | jq -r '.summary // ""' 2>/dev/null || echo "")

    # Apply filters if provided
    skip_file=false

    if [ -n "$type_filter" ] && [ "$type_filter" != "$(echo "$fm" | jq -r '.type // ""' 2>/dev/null || echo "")" ]; then
        skip_file=true
    fi

    if [ -n "$project_filter" ] && [ "$project_filter" != "$project" ]; then
        skip_file=true
    fi

    if [ -n "$status_filter" ] && [ "$status_filter" != "$status" ]; then
        skip_file=true
    fi

    if [ "$skip_file" = true ]; then
        continue
    fi

    # Calculate relevance score based on matches in title, tags, summary, and content
    score=0
    rel_path=$(python3 - "$file" "$workspace_root" <<'PY'
import os, sys
print(os.path.relpath(sys.argv[1], sys.argv[2]))
PY
)

    # Check title match
    if echo "$title" | grep -i -q "$query"; then
        score=$((score + 10))
    fi

    # Check tags match
    tag_count=$(echo "$tags" | jq -r '.[]' 2>/dev/null | grep -i -c "$query" || echo "0")
    score=$((score + tag_count * 5))

    # Check summary match
    if echo "$summary" | grep -i -q "$query"; then
        score=$((score + 3))
    fi

    # Check content match (sample first 50 lines)
    if head -50 "$file" | grep -i -q "$query"; then
        score=$((score + 1))
    fi

    if [ "$score" -gt 0 ]; then
        if [ -n "$results" ]; then
            results="$results"$'\n'"$score|$rel_path|$title|$project|$status|$summary"
        else
            results="$score|$rel_path|$title|$project|$status|$summary"
        fi
    fi
done <<< "$all_files"

# Sort by score (highest first) and limit results
sorted_results=($(echo "$results" | sort -nr | head -"$max_results"))

if [ ${#sorted_results[@]} -eq 0 ]; then
    print_color $YELLOW "🔍 No results found for query: \"$query\""
    echo ""
    print_color $BLUE "💡 Try:"
    print_color $BLUE "   - Different keywords"
    print_color $BLUE "   - Check spelling"
    print_color $BLUE "   - Use broader search terms"
    exit 0
fi

print_color $GREEN "📋 Found ${#sorted_results[@]} results:"
echo ""

# Output results based on format
case $format in
    "brief")
        printf "%-50s %-15s %-10s %s\n" "TITLE" "PROJECT" "STATUS" "PATH"
        printf "%-50s %-15s %-10s %s\n" "─────────────────────────────────────────────────" "───────────────" "──────────" "────────────────────────────────"
        for result in "${sorted_results[@]}"; do
            IFS='|' read -r score path title project status summary <<< "$result"
            printf "%-50s %-15s %-10s %s\n" "${title:0:49}" "$project" "$status" "$path"
        done
        ;;
    "detailed")
        for result in "${sorted_results[@]}"; do
            IFS='|' read -r score path title project status summary <<< "$result"
            echo "─────────────────────────────────────────────────"
            print_color $GREEN "📄 $title"
            print_color $BLUE "   Path: $path"
            print_color $BLUE "   Project: $project"
            print_color $BLUE "   Status: $status"
            if [ -n "$summary" ]; then
                print_color $YELLOW "   Summary: $summary"
            fi
            echo ""
        done
        ;;
    "json")
        echo "["
        first=true
        for result in "${sorted_results[@]}"; do
            IFS='|' read -r score path title project status summary <<< "$result"
            if [ "$first" = false ]; then echo ","; fi
            # Escape JSON strings properly
            title_json=$(echo "$title" | jq -R .)
            path_json=$(echo "$path" | jq -R .)
            project_json=$(echo "$project" | jq -R .)
            status_json=$(echo "$status" | jq -R .)
            summary_json=$(echo "$summary" | jq -R .)
            cat << EOF
  {
    "title": $title_json,
    "path": $path_json,
    "project": $project_json,
    "status": $status_json,
    "summary": $summary_json,
    "relevance_score": $score
  }
EOF
            first=false
        done
        echo "]"
        ;;
esac

echo ""
print_color $BLUE "💡 Tips:"
print_color $BLUE "   Use quotes for multi-word queries"
print_color $BLUE "   Add filters for more targeted results"
print_color $BLUE "   Try different formats: -f brief|detailed|json"
