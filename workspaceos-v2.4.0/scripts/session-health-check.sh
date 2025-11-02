#!/bin/bash
# session-health-check.sh - Session Document Compliance Validation
# Purpose: Validate documents created/modified in THIS conversation session
# Usage: Run at end of session via session-close.sh
# Updated: 2025-10-31 for current filing intelligence and architecture

set -e

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
BLUE='\033[0;34m'
NC='\033[0m'

WORKSPACE_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
REPORT_DIR="$WORKSPACE_ROOT/logs/session-compliance"
TIMESTAMP=$(date +"%Y-%m-%d-%H%M%S")
REPORT_FILE="$REPORT_DIR/session-health-$TIMESTAMP.md"

# Create report directory
mkdir -p "$REPORT_DIR"

# Counters
TOTAL_DOCS=0
COMPLIANT_DOCS=0
ISSUES_FOUND=0

echo ""
echo -e "${BLUE}═══════════════════════════════════════════════════════════${NC}"
echo -e "${BLUE}   SESSION DOCUMENT HEALTH CHECK${NC}"
echo -e "${BLUE}═══════════════════════════════════════════════════════════${NC}"
echo ""
echo "Validating documents from this conversation session..."
echo ""

# Initialize report
cat > "$REPORT_FILE" << EOF
# Session Document Health Check

**Date:** $(date +"%Y-%m-%d %H:%M:%S")
**Session:** $TIMESTAMP

---

## Documents Validated

EOF

# Find documents modified in last 4 hours (typical session length)
echo -e "${BLUE}[1/5] Finding session documents...${NC}"

SESSION_DOCS=()
while IFS= read -r file; do
    if [[ "$file" =~ \.archive/ ]] || [[ "$file" =~ node_modules/ ]] || [[ "$file" =~ \.git/ ]]; then
        continue
    fi
    SESSION_DOCS+=("$file")
    ((TOTAL_DOCS++))
done < <(find "$WORKSPACE_ROOT" -name "*.md" -type f -mmin -240 2>/dev/null)

if [ $TOTAL_DOCS -eq 0 ]; then
    echo -e "${GREEN}No documents modified in this session${NC}"
    cat >> "$REPORT_FILE" << EOF
**No documents modified in this session** (last 4 hours)

---

**Status:** ✓ PASS (nothing to validate)
EOF
    echo ""
    echo "Report saved to: $REPORT_FILE"
    exit 0
fi

echo -e "${GREEN}Found $TOTAL_DOCS session documents${NC}"
echo ""

# CHECK 1: Frontmatter Completeness
echo -e "${BLUE}[2/5] Checking frontmatter completeness...${NC}"

MISSING_FRONTMATTER=()
INCOMPLETE_FRONTMATTER=()

for file in "${SESSION_DOCS[@]}"; do
    if ! head -n 1 "$file" | grep -q "^---$"; then
        MISSING_FRONTMATTER+=("$file")
        ((ISSUES_FOUND++))
        continue
    fi
    
    # Check for all required fields
    FM=$(sed -n '/^---$/,/^---$/p' "$file" | sed '1d;$d')
    
    MISSING_FIELDS=""
    grep -q "^type:" <<< "$FM" || MISSING_FIELDS="$MISSING_FIELDS type"
    grep -q "^status:" <<< "$FM" || MISSING_FIELDS="$MISSING_FIELDS status"
    grep -q "^created:" <<< "$FM" || MISSING_FIELDS="$MISSING_FIELDS created"
    grep -q "^updated:" <<< "$FM" || MISSING_FIELDS="$MISSING_FIELDS updated"
    grep -q "^tags:" <<< "$FM" || MISSING_FIELDS="$MISSING_FIELDS tags"
    
    if [ -n "$MISSING_FIELDS" ]; then
        INCOMPLETE_FRONTMATTER+=("$file (missing:$MISSING_FIELDS)")
        ((ISSUES_FOUND++))
    else
        ((COMPLIANT_DOCS++))
    fi
done

if [ ${#MISSING_FRONTMATTER[@]} -eq 0 ] && [ ${#INCOMPLETE_FRONTMATTER[@]} -eq 0 ]; then
    echo -e "${GREEN}✓ All documents have complete frontmatter${NC}"
    cat >> "$REPORT_FILE" << EOF
### Frontmatter Validation

**Status:** ✓ PASS
- All $TOTAL_DOCS documents have complete frontmatter
- Required fields: type, status, created, updated, tags

EOF
else
    echo -e "${RED}✗ Found frontmatter issues${NC}"
    cat >> "$REPORT_FILE" << EOF
### Frontmatter Validation

**Status:** ✗ ISSUES FOUND

EOF
    
    if [ ${#MISSING_FRONTMATTER[@]} -gt 0 ]; then
        echo -e "${RED}  Missing frontmatter: ${#MISSING_FRONTMATTER[@]} files${NC}"
        cat >> "$REPORT_FILE" << EOF
**Missing Frontmatter (${#MISSING_FRONTMATTER[@]} files):**
EOF
        for file in "${MISSING_FRONTMATTER[@]}"; do
            echo "    - $file"
            echo "- $file" >> "$REPORT_FILE"
        done
        echo "" >> "$REPORT_FILE"
    fi
    
    if [ ${#INCOMPLETE_FRONTMATTER[@]} -gt 0 ]; then
        echo -e "${YELLOW}  Incomplete frontmatter: ${#INCOMPLETE_FRONTMATTER[@]} files${NC}"
        cat >> "$REPORT_FILE" << EOF
**Incomplete Frontmatter (${#INCOMPLETE_FRONTMATTER[@]} files):**
EOF
        for file in "${INCOMPLETE_FRONTMATTER[@]}"; do
            echo "    - $file"
            echo "- $file" >> "$REPORT_FILE"
        done
        echo "" >> "$REPORT_FILE"
    fi
fi

echo ""

# CHECK 2: Filing Location Validation
echo -e "${BLUE}[3/5] Validating filing locations...${NC}"

MISFILED=()

for file in "${SESSION_DOCS[@]}"; do
    # Check filing location against rules (simplified from file-organization.mdc)
    
    # Deliverables should be in /assets/
    if grep -q "type: deliverable\|type: email\|type: proposal\|type: blog-post" "$file" 2>/dev/null; then
        if [[ ! "$file" =~ /assets/ ]]; then
            MISFILED+=("$file (deliverable should be in /assets/)")
            ((ISSUES_FOUND++))
        fi
    fi
    
    # Project work should be in /projects/active/
    if grep -q "type: project\|type: planning" "$file" 2>/dev/null; then
        if [[ ! "$file" =~ /projects/active/ ]]; then
            MISFILED+=("$file (project should be in /projects/active/)")
            ((ISSUES_FOUND++))
        fi
    fi
    
    # Best practices should be in /knowledge/best-practices/
    if grep -q "type: best-practice" "$file" 2>/dev/null; then
        if [[ ! "$file" =~ /knowledge/best-practices/ ]]; then
            MISFILED+=("$file (best practice should be in /knowledge/best-practices/)")
            ((ISSUES_FOUND++))
        fi
    fi
    
    # Documentation should be in /docs/
    if grep -q "type: documentation\|type: guide" "$file" 2>/dev/null; then
        if [[ ! "$file" =~ /docs/ ]] && [[ ! "$file" =~ /knowledge/ ]]; then
            MISFILED+=("$file (documentation should be in /docs/ or /knowledge/)")
            ((ISSUES_FOUND++))
        fi
    fi
done

if [ ${#MISFILED[@]} -eq 0 ]; then
    echo -e "${GREEN}✓ All documents properly filed${NC}"
    cat >> "$REPORT_FILE" << EOF
### Filing Location Validation

**Status:** ✓ PASS
- All documents filed in correct locations per file-organization.mdc

EOF
else
    echo -e "${YELLOW}⚠ Found misfiled documents: ${#MISFILED[@]}${NC}"
    cat >> "$REPORT_FILE" << EOF
### Filing Location Validation

**Status:** ⚠ WARNING
**Misfiled Documents:** ${#MISFILED[@]}

EOF
    for file in "${MISFILED[@]}"; do
        echo "    - $file"
        echo "- $file" >> "$REPORT_FILE"
    done
    echo "" >> "$REPORT_FILE"
fi

echo ""

# CHECK 3: Knowledge Graph Relations
echo -e "${BLUE}[4/5] Validating knowledge graph relations...${NC}"

MISSING_RELATIONS=()
BROKEN_RELATIONS=()

for file in "${SESSION_DOCS[@]}"; do
    # Check if file has relations field
    if ! head -n 20 "$file" | grep -q "^relations:"; then
        MISSING_RELATIONS+=("$file")
        ((ISSUES_FOUND++))
    else
        # Extract and verify each relation
        RELATIONS=$(sed -n '/^relations:$/,/^[a-z].*:$/p' "$file" | grep "^  -" | sed 's/^  - //' | tr -d '"')
        
        while IFS= read -r relation; do
            if [ -n "$relation" ] && [[ ! "$relation" =~ ^[a-z].*: ]]; then
                # Resolve relative path
                FILE_DIR=$(dirname "$file")
                RELATION_PATH="$FILE_DIR/$relation"
                
                if [ ! -f "$RELATION_PATH" ]; then
                    BROKEN_RELATIONS+=("$file → $relation (not found)")
                    ((ISSUES_FOUND++))
                fi
            fi
        done <<< "$RELATIONS"
    fi
done

if [ ${#MISSING_RELATIONS[@]} -eq 0 ] && [ ${#BROKEN_RELATIONS[@]} -eq 0 ]; then
    echo -e "${GREEN}✓ Knowledge graph relations valid${NC}"
    cat >> "$REPORT_FILE" << EOF
### Knowledge Graph Validation

**Status:** ✓ PASS
- All documents have relations field
- All relations point to existing files

EOF
else
    cat >> "$REPORT_FILE" << EOF
### Knowledge Graph Validation

**Status:** ⚠ WARNING

EOF
    
    if [ ${#MISSING_RELATIONS[@]} -gt 0 ]; then
        echo -e "${YELLOW}  Missing relations: ${#MISSING_RELATIONS[@]} files${NC}"
        cat >> "$REPORT_FILE" << EOF
**Missing Relations (${#MISSING_RELATIONS[@]} files):**
EOF
        for file in "${MISSING_RELATIONS[@]}"; do
            echo "    - $file"
            echo "- $file" >> "$REPORT_FILE"
        done
        echo "" >> "$REPORT_FILE"
    fi
    
    if [ ${#BROKEN_RELATIONS[@]} -gt 0 ]; then
        echo -e "${YELLOW}  Broken relations: ${#BROKEN_RELATIONS[@]}${NC}"
        cat >> "$REPORT_FILE" << EOF
**Broken Relations (${#BROKEN_RELATIONS[@]}):**
EOF
        for relation in "${BROKEN_RELATIONS[@]}"; do
            echo "    - $relation"
            echo "- $relation" >> "$REPORT_FILE"
        done
        echo "" >> "$REPORT_FILE"
    fi
fi

echo ""

# CHECK 4: Naming Conventions
echo -e "${BLUE}[5/5] Checking naming conventions...${NC}"

INVALID_NAMES=()

for file in "${SESSION_DOCS[@]}"; do
    filename=$(basename "$file")
    
    # Check if filename is kebab-case (lowercase with hyphens)
    if ! echo "$filename" | grep -qE '^[a-z0-9-]+\.md$'; then
        INVALID_NAMES+=("$file")
        ((ISSUES_FOUND++))
    fi
    
    # Check for discouraged patterns
    if [[ "$filename" =~ (FINAL|COMPLETE|DEFINITIVE|ULTIMATE) ]]; then
        INVALID_NAMES+=("$file (contains discouraged pattern)")
        ((ISSUES_FOUND++))
    fi
done

if [ ${#INVALID_NAMES[@]} -eq 0 ]; then
    echo -e "${GREEN}✓ All files follow naming conventions${NC}"
    cat >> "$REPORT_FILE" << EOF
### Naming Convention Validation

**Status:** ✓ PASS
- All files use kebab-case naming
- No discouraged naming patterns

EOF
else
    echo -e "${YELLOW}⚠ Found naming violations: ${#INVALID_NAMES[@]}${NC}"
    cat >> "$REPORT_FILE" << EOF
### Naming Convention Validation

**Status:** ⚠ WARNING
**Violations:** ${#INVALID_NAMES[@]}

EOF
    for file in "${INVALID_NAMES[@]}"; do
        echo "    - $file"
        echo "- $file" >> "$REPORT_FILE"
    done
    echo "" >> "$REPORT_FILE"
fi

echo ""

# SUMMARY
echo -e "${BLUE}═══════════════════════════════════════════════════════════${NC}"

COMPLIANCE_RATE=0
if [ $TOTAL_DOCS -gt 0 ]; then
    COMPLIANCE_RATE=$((COMPLIANT_DOCS * 100 / TOTAL_DOCS))
fi

cat >> "$REPORT_FILE" << EOF

---

## Summary

**Total Documents:** $TOTAL_DOCS
**Fully Compliant:** $COMPLIANT_DOCS
**Issues Found:** $ISSUES_FOUND
**Compliance Rate:** $COMPLIANCE_RATE%

EOF

if [ $ISSUES_FOUND -eq 0 ]; then
    echo -e "${GREEN}✅ SESSION HEALTH CHECK: PASS${NC}"
    echo -e "${GREEN}   All $TOTAL_DOCS documents are compliant${NC}"
    cat >> "$REPORT_FILE" << EOF
**Overall Status:** ✅ PASS

All session documents follow WorkspaceOS standards.

EOF
    EXIT_CODE=0
else
    echo -e "${YELLOW}⚠️  SESSION HEALTH CHECK: ISSUES FOUND${NC}"
    echo -e "${YELLOW}   Issues: $ISSUES_FOUND${NC}"
    echo -e "${YELLOW}   Compliance: $COMPLIANCE_RATE%${NC}"
    cat >> "$REPORT_FILE" << EOF
**Overall Status:** ⚠ ISSUES FOUND

Review issues above and fix before session close.

**Action Required:**
1. Add missing frontmatter fields
2. Move misfiled documents to correct locations
3. Add relations fields to documents
4. Fix broken relations
5. Rename files to kebab-case

EOF
    EXIT_CODE=1
fi

echo ""
echo "Report saved to: $REPORT_FILE"
echo ""

exit $EXIT_CODE
