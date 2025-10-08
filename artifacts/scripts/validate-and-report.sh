#!/bin/bash

# validate-and-report.sh
# Run all validations and generate comprehensive report

set -euo pipefail

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${BLUE}=========================================${NC}"
echo -e "${BLUE}Workspace Validation Report${NC}"
echo -e "${BLUE}=========================================${NC}"
echo "Generated: $(date)"
echo ""

# Check if we're in the right directory
if [ ! -f "scripts/validate-frontmatter.sh" ]; then
    echo -e "${RED}Error: Must run from workspace root${NC}"
    echo "Expected to find: scripts/validate-frontmatter.sh"
    exit 1
fi

# Initialize counters
total_errors=0
total_warnings=0

# 1. Frontmatter Validation
echo -e "${BLUE}1. Frontmatter Validation${NC}"
echo "-------------------------------------------"

if [ -f "scripts/validate-frontmatter.sh" ]; then
    if ./scripts/validate-frontmatter.sh > /tmp/frontmatter-validation.log 2>&1; then
        echo -e "${GREEN}✓ Frontmatter validation passed${NC}"
    else
        echo -e "${RED}✗ Frontmatter validation failed${NC}"
        cat /tmp/frontmatter-validation.log
        ((total_errors++))
    fi
else
    echo -e "${YELLOW}⚠ Frontmatter validation script not found${NC}"
    ((total_warnings++))
fi
echo ""

# 2. Document Graph Building
echo -e "${BLUE}2. Document Graph Validation${NC}"
echo "-------------------------------------------"

if [ -f "scripts/build-doc-graph.sh" ]; then
    if ./scripts/build-doc-graph.sh > /tmp/graph-build.log 2>&1; then
        echo -e "${GREEN}✓ Document graph built successfully${NC}"
        
        # Check for orphans
        if [ -f "graph-docs.json" ]; then
            orphan_count=$(grep -o "ORPHAN" /tmp/graph-build.log | wc -l | tr -d ' ')
            if [ "$orphan_count" -gt 0 ]; then
                echo -e "${YELLOW}⚠ Found $orphan_count orphan documents${NC}"
                grep "ORPHAN" /tmp/graph-build.log
                ((total_warnings++))
            else
                echo -e "${GREEN}✓ No orphan documents found${NC}"
            fi
        fi
    else
        echo -e "${RED}✗ Document graph build failed${NC}"
        cat /tmp/graph-build.log
        ((total_errors++))
    fi
else
    echo -e "${YELLOW}⚠ Graph build script not found${NC}"
    ((total_warnings++))
fi
echo ""

# 3. Frontmatter Compliance Rate
echo -e "${BLUE}3. Frontmatter Compliance${NC}"
echo "-------------------------------------------"

total_md=$(find cursor-workspace -name "*.md" -type f 2>/dev/null | wc -l | tr -d ' ')
with_frontmatter=$(grep -r "json frontmatter" cursor-workspace --include="*.md" 2>/dev/null | wc -l | tr -d ' ')

if [ "$total_md" -gt 0 ]; then
    compliance_rate=$((with_frontmatter * 100 / total_md))
    echo "Total markdown files: $total_md"
    echo "With frontmatter: $with_frontmatter"
    echo "Compliance rate: $compliance_rate%"
    
    if [ "$compliance_rate" -eq 100 ]; then
        echo -e "${GREEN}✓ 100% frontmatter compliance${NC}"
    elif [ "$compliance_rate" -ge 80 ]; then
        echo -e "${YELLOW}⚠ $compliance_rate% compliance (target: 100%)${NC}"
        ((total_warnings++))
    else
        echo -e "${RED}✗ Only $compliance_rate% compliance (target: 100%)${NC}"
        ((total_errors++))
    fi
else
    echo -e "${YELLOW}⚠ No markdown files found${NC}"
fi
echo ""

# 4. File Organization Check
echo -e "${BLUE}4. File Organization${NC}"
echo "-------------------------------------------"

# Check for system files
ds_store_count=$(find . -name ".DS_Store" 2>/dev/null | wc -l | tr -d ' ')
if [ "$ds_store_count" -gt 0 ]; then
    echo -e "${YELLOW}⚠ Found $ds_store_count .DS_Store files${NC}"
    ((total_warnings++))
else
    echo -e "${GREEN}✓ No .DS_Store files found${NC}"
fi

# Check for deep nesting (>3 levels)
deep_nesting=$(find cursor-workspace -type d -mindepth 4 2>/dev/null | wc -l | tr -d ' ')
if [ "$deep_nesting" -gt 0 ]; then
    echo -e "${YELLOW}⚠ Found $deep_nesting directories deeper than 3 levels${NC}"
    ((total_warnings++))
else
    echo -e "${GREEN}✓ No excessive directory nesting${NC}"
fi

# Check for legacy .txt files
txt_count=$(find cursor-workspace -name "*.txt" -type f 2>/dev/null | wc -l | tr -d ' ')
if [ "$txt_count" -gt 0 ]; then
    echo -e "${YELLOW}⚠ Found $txt_count legacy .txt files${NC}"
    ((total_warnings++))
else
    echo -e "${GREEN}✓ No legacy .txt files found${NC}"
fi
echo ""

# 5. Critical Files Check
echo -e "${BLUE}5. Critical Files${NC}"
echo "-------------------------------------------"

critical_files=(
    ".cursorrules"
    "cursor-workspace/context-engineering/critical-always/documentation-governance.md"
    "cursor-workspace/context-engineering/critical-always/document-frontmatter.schema.json"
    "cursor-workspace/context-engineering/master-context.md"
    "cursor-workspace/context-engineering/memory-bank/active_context.md"
    "cursor-workspace/context-engineering/memory-bank/progress.md"
)

for file in "${critical_files[@]}"; do
    if [ -f "$file" ]; then
        echo -e "${GREEN}✓ $file${NC}"
    else
        echo -e "${RED}✗ Missing: $file${NC}"
        ((total_errors++))
    fi
done
echo ""

# 6. Context Engineering Structure
echo -e "${BLUE}6. Context Engineering Structure${NC}"
echo "-------------------------------------------"

required_dirs=(
    "cursor-workspace/context-engineering/critical-always"
    "cursor-workspace/context-engineering/memory-bank"
    "cursor-workspace/context-engineering/knowledge-base"
    "cursor-workspace/context-engineering/preferences"
    "cursor-workspace/context-engineering/interaction-history"
)

for dir in "${required_dirs[@]}"; do
    if [ -d "$dir" ]; then
        file_count=$(find "$dir" -type f 2>/dev/null | wc -l | tr -d ' ')
        echo -e "${GREEN}✓ $dir ($file_count files)${NC}"
    else
        echo -e "${RED}✗ Missing: $dir${NC}"
        ((total_errors++))
    fi
done
echo ""

# 7. UYSP Extraction Check
echo -e "${BLUE}7. UYSP Extraction Status${NC}"
echo "-------------------------------------------"

uysp_refs=$(grep -r "UYSP" cursor-workspace/context-engineering/critical-always/ 2>/dev/null | wc -l | tr -d ' ')
if [ "$uysp_refs" -gt 0 ]; then
    echo -e "${YELLOW}⚠ Found $uysp_refs UYSP references in critical-always${NC}"
    echo "UYSP-specific content should be extracted to project-specific locations"
    ((total_warnings++))
else
    echo -e "${GREEN}✓ No UYSP references in critical-always (clean extraction)${NC}"
fi
echo ""

# Summary
echo -e "${BLUE}=========================================${NC}"
echo -e "${BLUE}Validation Summary${NC}"
echo -e "${BLUE}=========================================${NC}"
echo ""

if [ "$total_errors" -eq 0 ] && [ "$total_warnings" -eq 0 ]; then
    echo -e "${GREEN}✓ All validations passed!${NC}"
    echo -e "${GREEN}✓ Workspace is in excellent condition${NC}"
    exit 0
elif [ "$total_errors" -eq 0 ]; then
    echo -e "${YELLOW}⚠ $total_warnings warnings found${NC}"
    echo "Warnings should be addressed but are not critical"
    exit 0
else
    echo -e "${RED}✗ $total_errors errors found${NC}"
    echo -e "${YELLOW}⚠ $total_warnings warnings found${NC}"
    echo ""
    echo "Please address errors before proceeding"
    exit 1
fi
