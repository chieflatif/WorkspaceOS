#!/bin/bash

# new-document.sh
# Interactive document creation with proper frontmatter
# Prompts for: title, type, project, tags, summary
# Generates document with frontmatter and validates before saving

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

print_color $BLUE "🚀 Cursor Workspace - Interactive Document Creator"
echo ""

# Prompt for document details
print_color $YELLOW "Creating a new document with proper frontmatter..."
echo ""

# Get title
while true; do
    read -p "Document title: " title
    if [ -n "$title" ] && [ ${#title} -ge 3 ]; then
        break
    else
        print_color $RED "❌ Title must be at least 3 characters long"
    fi
done

# Get type
echo ""
echo "Document type options:"
echo "  doc       - Standard document"
echo "  decision  - Decision record"
echo "  status    - Status update"
echo "  readme    - README file"
echo "  log       - Log entry"
echo "  template  - Template"
echo ""
while true; do
    read -p "Document type [doc]: " type
    type=${type:-doc}
    if [[ "$type" =~ ^(doc|decision|status|readme|log|template)$ ]]; then
        break
    else
        print_color $RED "❌ Invalid type. Choose: doc, decision, status, readme, log, template"
    fi
done

# Get project
echo ""
while true; do
    read -p "Project [cursor-workspace]: " project
    project=${project:-cursor-workspace}
    if [ -n "$project" ]; then
        break
    else
        print_color $RED "❌ Project cannot be empty"
    fi
done

# Get status
echo ""
echo "Status options:"
echo "  draft       - Work in progress"
echo "  in_progress - Currently being worked on"
echo "  approved    - Ready for use"
echo "  deprecated  - No longer recommended"
echo "  archived    - Historical record"
echo ""
while true; do
    read -p "Status [approved]: " status
    status=${status:-approved}
    if [[ "$status" =~ ^(draft|in_progress|approved|deprecated|archived)$ ]]; then
        break
    else
        print_color $RED "❌ Invalid status. Choose: draft, in_progress, approved, deprecated, archived"
    fi
done

# Get tags
echo ""
print_color $YELLOW "Tags help with organization and search (comma-separated):"
read -p "Tags [workspace]: " tags_input
tags_input=${tags_input:-workspace}
IFS=',' read -ra tags_array <<< "$tags_input"
tags=$(printf '"%s",' "${tags_array[@]}" | sed 's/,$//')

# Get summary
echo ""
print_color $YELLOW "Brief summary (10+ characters):"
while true; do
    read -p "Summary: " summary
    if [ -n "$summary" ] && [ ${#summary} -ge 10 ]; then
        break
    else
        print_color $RED "❌ Summary must be at least 10 characters long"
    fi
done

# Get related documents
echo ""
print_color $YELLOW "Related documents (comma-separated paths, optional):"
read -p "Related: " related_input
if [ -n "$related_input" ]; then
    IFS=',' read -ra related_array <<< "$related_input"
    related=$(printf '"%s",' "${related_array[@]}" | sed 's/,$//')
else
    related='["cursor-workspace/context-engineering/master-context.md"]'
fi

# Generate filename from title
filename=$(echo "$title" | tr '[:upper:]' '[:lower:]' | sed 's/[^a-z0-9]/-/g' | sed 's/--*/-/g' | sed 's/^-//;s/-$//')
current_date=$(date +%Y-%m-%d)
full_filename="${current_date}-${filename}.md"

# Create directory if it doesn't exist
script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
workspace_root="$(dirname "$script_dir")"
doc_path="$workspace_root"

# Determine project directory
if [ "$project" != "cursor-workspace" ]; then
    doc_path="$doc_path/cursor-workspace/$project"
else
    doc_path="$doc_path/cursor-workspace"
fi

# Ensure directory exists
mkdir -p "$doc_path"

full_path="$doc_path/$full_filename"

# Generate frontmatter
cat > "$full_path" << EOF
\`\`\`json frontmatter
{
  "schema": "cursor-workspace/context-engineering/critical-always/document-frontmatter.schema.json",
  "title": "$title",
  "type": "$type",
  "project": "$project",
  "owner": "Latif Horst",
  "created": "$current_date",
  "updated": "$current_date",
  "status": "$status",
  "tags": [$tags],
  "related": [$related],
  "externalLinks": [],
  "summary": "$summary",
  "canonical": true
}
\`\`\`

# $title

## Overview

[Document content goes here...]

## Next Steps

- [ ] Add detailed content
- [ ] Review and validate frontmatter
- [ ] Update related documents if needed
- [ ] Run validation scripts

---

*Created: $(date)*
*Status: $status*
EOF

# Validate the created file
print_color $GREEN "✅ Document created: $full_path"

# Run validation
print_color $BLUE "🔍 Running validation..."
if command -v jq >/dev/null 2>&1; then
    if ! head -n 20 "$full_path" | jq empty >/dev/null 2>&1; then
        print_color $RED "❌ Frontmatter validation failed!"
        print_color $YELLOW "The document was created but may need manual review."
    else
        print_color $GREEN "✅ Frontmatter validation passed!"
    fi
else
    print_color $YELLOW "⚠️  jq not available - skipping frontmatter validation"
fi

print_color $GREEN "🎉 Document creation complete!"
print_color $BLUE "📝 Edit the file at: $full_path"
print_color $BLUE "🔧 Next: Run validation scripts to ensure document graph integrity"
