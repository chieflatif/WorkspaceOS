#!/bin/bash

# validate-and-update.sh
# Run frontmatter validation, build document graph, and report any issues
# Suggest fixes for common problems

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

print_color $BLUE "🔧 Cursor Workspace - Validate and Update System"
echo ""

# Check if we're in the right directory
script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
workspace_root="$(dirname "$script_dir")"

if [ ! -d "$workspace_root/cursor-workspace" ]; then
    print_color $RED "❌ Error: Not in Cursor Workspace directory"
    print_color $YELLOW "Please run this script from the Cursor Workspace root directory"
    exit 1
fi

cd "$workspace_root"

# Check for required tools
missing_tools=()
command -v jq >/dev/null 2>&1 || missing_tools+=("jq")
command -v python3 >/dev/null 2>&1 || missing_tools+=("python3")

if [ ${#missing_tools[@]} -ne 0 ]; then
    print_color $RED "❌ Missing required tools: ${missing_tools[*]}"
    print_color $YELLOW "Please install the missing tools and try again"
    exit 1
fi

print_color $BLUE "📋 Running comprehensive validation..."

# Step 1: Frontmatter validation
print_color $YELLOW "Step 1: Validating frontmatter..."
echo ""

validation_output=$(./scripts/validate-frontmatter.sh 2>&1 || true)
validation_exit_code=$?

if [ $validation_exit_code -eq 0 ]; then
    print_color $GREEN "✅ Frontmatter validation: PASSED"
    echo ""
else
    print_color $RED "❌ Frontmatter validation: FAILED"
    echo "$validation_output" | head -20
    echo ""
    print_color $YELLOW "💡 Common fixes:"
    print_color $BLUE "   - Add JSON frontmatter block at the top of markdown files"
    print_color $BLUE "   - Ensure all required fields are present"
    print_color $BLUE "   - Check JSON syntax with 'jq' tool"
    print_color $BLUE "   - Run: ./scripts/validate-frontmatter.sh for details"
    echo ""
fi

# Step 2: Build document graph
print_color $YELLOW "Step 2: Building document graph..."
echo ""

graph_output=$(./scripts/build-doc-graph.sh 2>&1 || true)
graph_exit_code=$?

if [ $graph_exit_code -eq 0 ]; then
    print_color $GREEN "✅ Document graph: BUILT SUCCESSFULLY"
    echo ""
else
    print_color $RED "❌ Document graph: BUILD FAILED"
    echo "$graph_output" | head -10
    echo ""
    print_color $YELLOW "💡 Common fixes:"
    print_color $BLUE "   - Fix JSON parsing errors in frontmatter"
    print_color $BLUE "   - Ensure all related document paths are correct"
    print_color $BLUE "   - Check for missing files referenced in relationships"
    echo ""
fi

# Step 3: Check for orphans
print_color $YELLOW "Step 3: Checking for orphan documents..."
echo ""

if [ -f "graph-docs.json" ]; then
    orphan_count=$(jq '[.nodes[] | select([.edges[] | select(.source==.id or .target==.id)] | length == 0)] | length' graph-docs.json)

    if [ "$orphan_count" -eq 0 ]; then
        print_color $GREEN "✅ No orphan documents found"
    else
        print_color $RED "❌ Found $orphan_count orphan documents"
        print_color $YELLOW "💡 Fix: Add 'related' links to connect orphan documents to the graph"
        echo ""
        # Show first few orphans
        jq -r '[.nodes[] | select([.edges[] | select(.source==.id or .target==.id)] | length == 0)] | .[0:5][] | .id' graph-docs.json | while read orphan; do
            print_color $BLUE "   Orphan: $orphan"
        done
        if [ "$orphan_count" -gt 5 ]; then
            print_color $BLUE "   ... and $((orphan_count - 5)) more"
        fi
    fi
else
    print_color $YELLOW "⚠️  Graph not built - skipping orphan check"
fi
echo ""

# Step 4: Compliance check
print_color $YELLOW "Step 4: Checking overall compliance..."
echo ""

total_files=$(find cursor-workspace -name "*.md" -type f | wc -l)
compliant_files=$(grep -r "json frontmatter" cursor-workspace --include="*.md" | wc -l)
compliance_percent=$(echo "scale=1; $compliant_files * 100 / $total_files" | bc)

print_color $BLUE "📊 Compliance: $compliant_files / $total_files files ($(echo "$compliance_percent")%)"

if [ "$compliance_percent" = "100.0" ]; then
    print_color $GREEN "🎉 PERFECT COMPLIANCE ACHIEVED!"
else
    remaining=$((total_files - compliant_files))
    print_color $YELLOW "📋 $remaining files still need frontmatter"
    print_color $BLUE "💡 Use: ./cursor-workspace/scripts/new-document.sh to create new docs"
    print_color $BLUE "💡 Use: ./scripts/validate-frontmatter.sh to identify missing frontmatter"
fi
echo ""

# Step 5: Summary and recommendations
print_color $BLUE "📋 VALIDATION SUMMARY"
echo ""

if [ $validation_exit_code -eq 0 ] && [ $graph_exit_code -eq 0 ] && [ "$orphan_count" -eq 0 ] && [ "$compliance_percent" = "100.0" ]; then
    print_color $GREEN "🎉 ALL SYSTEMS OPERATIONAL!"
    print_color $BLUE "✨ Your workspace is fully validated and operational"
    print_color $BLUE "🚀 Ready for productive work"
else
    print_color $YELLOW "⚠️  Some issues found - review the recommendations above"
fi

echo ""
print_color $BLUE "🔧 QUICK COMMANDS:"
print_color $GREEN "   Create document: ./cursor-workspace/scripts/new-document.sh"
print_color $GREEN "   Validate only:   ./scripts/validate-frontmatter.sh"
print_color $GREEN "   Build graph:     ./scripts/build-doc-graph.sh"
print_color $GREEN "   Search docs:     ./cursor-workspace/scripts/search-docs.sh \"query\""

echo ""
print_color $BLUE "📚 DOCUMENTATION:"
print_color $GREEN "   Context Engineering: cursor-workspace/context-engineering/"
print_color $GREEN "   Best Practices:      cursor-workspace/best-practices/"
print_color $GREEN "   Research Hub:        cursor-workspace/research/"

print_color $BLUE "🎯 Next: Continue building your knowledge base or start a new project!"
