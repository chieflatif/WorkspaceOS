#!/bin/bash
#
# Automated Maintenance Script
# 
# Purpose: Run comprehensive system health checks every 24 hours
# Created: 2025-01-08 18:10 PST
# Version: 1.0.0
# 
# This script performs automated monitoring and generates reports
# Run via cron: 0 2 * * * cd /path/to/workspace && ./scripts/automated-maintenance.sh
#
# Exit codes:
#   0 - All checks passed
#   1 - Critical issues found
#   2 - Warnings found
#

set -euo pipefail

# Configuration
WORKSPACE_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
REPORT_DIR="$WORKSPACE_ROOT/logs"
REPORT_FILE="$REPORT_DIR/maintenance-report-$(date +%Y-%m-%d).md"
TIMESTAMP=$(date +"%Y-%m-%d %H:%M:%S %Z")

# Colors for output
RED='\033[0;31m'
YELLOW='\033[1;33m'
GREEN='\033[0;32m'
NC='\033[0m' # No Color

# Counters
CRITICAL_COUNT=0
WARNING_COUNT=0
INFO_COUNT=0

# Ensure logs directory exists
mkdir -p "$REPORT_DIR"

# ==============================================================================
# HELPER FUNCTIONS
# ==============================================================================

check_synthesis_health() {
    echo ""
    echo "Checking synthesis health..."
    
    if [ ! -f "$WORKSPACE_ROOT/scripts/check-synthesis-health.sh" ]; then
        echo "  Synthesis health check script not found (skipping)"
        return 0
    fi
    
    # Run synthesis health check (capture output)
    local health_output=$("$WORKSPACE_ROOT/scripts/check-synthesis-health.sh" 2>&1 || true)
    
    # Check if any syntheses need attention
    if echo "$health_output" | grep -q "need attention"; then
        local needs_count=$(echo "$health_output" | grep -o "[0-9]* synthesis(es) need attention" | grep -o "[0-9]*" | head -n 1)
        echo -e "  ${YELLOW}⚠${NC} $needs_count synthesis(es) need regeneration"
        ((WARNING_COUNT++))
        
        cat >> "$REPORT_FILE" << EOF

### Synthesis Health

**Status:** ⚠ WARNING

$needs_count synthesis(es) have new research and need regeneration.

**Action:** Run \`./scripts/check-synthesis-health.sh\` for details.

EOF
    else
        echo -e "  ${GREEN}✓${NC} All syntheses up to date"
        
        cat >> "$REPORT_FILE" << EOF

### Synthesis Health

**Status:** ✓ PASS

All syntheses are up to date.

EOF
    fi
}

# Initialize report
cat > "$REPORT_FILE" << EOF
# Automated Maintenance Report

**Date:** $TIMESTAMP
**Workspace:** $WORKSPACE_ROOT

---

## Executive Summary

EOF

echo -e "${GREEN}Starting automated maintenance check...${NC}"
echo "Report will be saved to: $REPORT_FILE"
echo ""

#
# CHECK 1: Orphan Document Detection
#
echo -e "${GREEN}[1/11] Checking root directory organization...${NC}"
echo -e "${GREEN}[2/11] Checking for orphan documents...${NC}"
cat >> "$REPORT_FILE" << EOF
## Check 1: Orphan Document Detection

EOF

ORPHAN_COUNT=0
ORPHAN_LIST=""

# Find all markdown files
while IFS= read -r file; do
    # Skip certain directories
    if [[ "$file" =~ \.archive/ ]] || [[ "$file" =~ node_modules/ ]] || [[ "$file" =~ \.git/ ]]; then
        continue
    fi
    
    # Check if file has frontmatter
    if ! head -n 1 "$file" | grep -q "^---$\|^\`\`\`json frontmatter$"; then
        continue
    fi
    
    # Extract related field from frontmatter
    RELATED=$(sed -n '/^---$/,/^---$/p; /^\`\`\`json frontmatter$/,/^\`\`\`$/p' "$file" | grep -A 10 "related" | grep -v "related:" | grep -v "^\`\`\`" | grep -v "^---$" | tr -d ' "[],' | grep -v "^$")
    
    # Check if related field is empty
    if [ -z "$RELATED" ]; then
        ORPHAN_COUNT=$((ORPHAN_COUNT + 1))
        ORPHAN_LIST="$ORPHAN_LIST\n- $file"
    fi
done < <(find "$WORKSPACE_ROOT" -name "*.md" -type f)

if [ $ORPHAN_COUNT -eq 0 ]; then
    echo -e "${GREEN}✓ No orphan documents found${NC}"
    cat >> "$REPORT_FILE" << EOF
**Status:** ✓ PASS
**Orphan Documents:** 0

No documents without cross-references found.

EOF
else
    echo -e "${YELLOW}⚠ Found $ORPHAN_COUNT orphan documents${NC}"
    WARNING_COUNT=$((WARNING_COUNT + 1))
    cat >> "$REPORT_FILE" << EOF
**Status:** ⚠ WARNING
**Orphan Documents:** $ORPHAN_COUNT

The following documents have no cross-references:
$ORPHAN_LIST

**Action Required:** Add at least one related link to each document.

EOF
fi

#
# CHECK 2: Broken Link Detection
#
echo -e "${GREEN}[2/10] Checking for broken links...${NC}"
cat >> "$REPORT_FILE" << EOF
## Check 2: Broken Link Detection

EOF

BROKEN_COUNT=0
BROKEN_LIST=""
FILE_COUNT=0
MAX_FILES=2000  # Safety limit to prevent hangs
START_TIME=$(date +%s)

# Find all markdown files and check their related links with timeout protection
while IFS= read -r file; do
    if [[ "$file" =~ \.archive/ ]] || [[ "$file" =~ node_modules/ ]] || \
        [[ "$file" =~ knowledge-intake/quarantine/ ]] || [[ "$file" =~ knowledge-intake/raw/ ]]; then
        continue
    fi

    FILE_COUNT=$((FILE_COUNT + 1))

    # Safety check: if we've processed too many files, warn and continue
    if [ $FILE_COUNT -gt $MAX_FILES ]; then
        echo -e "${YELLOW}⚠ Processed $MAX_FILES files, stopping to prevent timeout${NC}"
        break
    fi

    # Timeout check: if script has been running too long, exit gracefully
    CURRENT_TIME=$(date +%s)
    ELAPSED=$((CURRENT_TIME - START_TIME))
    if [ $ELAPSED -gt 300 ]; then  # 5 minute timeout
        echo -e "${YELLOW}⚠ Script timeout after 5 minutes, stopping gracefully${NC}"
        break
    fi

    # Extract related links with error handling
    if [[ -f "$file" ]] && [[ -r "$file" ]]; then
        # Use timeout to prevent hanging on individual files
        RELATED_LINKS=$(timeout 10 sed -n '/^---$/,/^---$/p; /^\`\`\`json frontmatter$/,/^\`\`\`$/p' "$file" 2>/dev/null | grep -A 10 "related" | grep -v "related:" | grep -v "^\`\`\`" | grep -v "^---$" | tr -d ' "[],' | grep -v "^$" || echo "")

        # Check each link
        while IFS= read -r link; do
            if [ -n "$link" ]; then
                # Resolve relative path
                FILE_DIR=$(dirname "$file")
                LINK_PATH="$FILE_DIR/$link"

                if [ ! -f "$LINK_PATH" ]; then
                    BROKEN_COUNT=$((BROKEN_COUNT + 1))
                    BROKEN_LIST="$BROKEN_LIST\n- $file → $link (not found)"
                fi
            fi
        done <<< "$RELATED_LINKS"
    fi
done < <(find "$WORKSPACE_ROOT" -name "*.md" -type f)

if [ $BROKEN_COUNT -eq 0 ]; then
    echo -e "${GREEN}✓ No broken links found${NC}"
    cat >> "$REPORT_FILE" << EOF
**Status:** ✓ PASS
**Broken Links:** 0

All cross-references are valid.

EOF
else
    echo -e "${RED}✗ Found $BROKEN_COUNT broken links${NC}"
    CRITICAL_COUNT=$((CRITICAL_COUNT + 1))
    cat >> "$REPORT_FILE" << EOF
**Status:** ✗ CRITICAL
**Broken Links:** $BROKEN_COUNT

The following links are broken:
$BROKEN_LIST

EOF
fi

# Add timeout warnings to report if applicable
if [ $FILE_COUNT -ge $MAX_FILES ] || [ $ELAPSED -ge 300 ]; then
    cat >> "$REPORT_FILE" << EOF
**Warning:** Broken link check was stopped early due to safety limits.
- Files processed: $FILE_COUNT (max: $MAX_FILES)
- Time elapsed: $ELAPSED seconds (max: 300)

**Action Required:** Run check manually to verify remaining files.

EOF
fi

#
# CHECK 3: Frontmatter Compliance
#
echo -e "${GREEN}[3/10] Checking frontmatter compliance...${NC}"
cat >> "$REPORT_FILE" << EOF
## Check 3: Frontmatter Compliance

EOF

TOTAL_DOCS=0
COMPLIANT_DOCS=0
NON_COMPLIANT_LIST=""

while IFS= read -r file; do
    if [[ "$file" =~ \.archive/ ]] || [[ "$file" =~ node_modules/ ]]; then
        continue
    fi
    
    TOTAL_DOCS=$((TOTAL_DOCS + 1))
    
    # Check if file has frontmatter
    if head -n 1 "$file" | grep -q "^---$\|^\`\`\`json frontmatter$"; then
        COMPLIANT_DOCS=$((COMPLIANT_DOCS + 1))
    else
        NON_COMPLIANT_LIST="$NON_COMPLIANT_LIST\n- $file"
    fi
done < <(find "$WORKSPACE_ROOT" -name "*.md" -type f)

NON_COMPLIANT=$((TOTAL_DOCS - COMPLIANT_DOCS))
COMPLIANCE_RATE=$((COMPLIANT_DOCS * 100 / TOTAL_DOCS))

if [ $NON_COMPLIANT -eq 0 ]; then
    echo -e "${GREEN}✓ 100% frontmatter compliance${NC}"
    cat >> "$REPORT_FILE" << EOF
**Status:** ✓ PASS
**Total Documents:** $TOTAL_DOCS
**Compliant:** $COMPLIANT_DOCS (100%)
**Non-Compliant:** 0

All documents have proper frontmatter.

EOF
else
    echo -e "${YELLOW}⚠ $COMPLIANCE_RATE% frontmatter compliance ($NON_COMPLIANT missing)${NC}"
    WARNING_COUNT=$((WARNING_COUNT + 1))
    cat >> "$REPORT_FILE" << EOF
**Status:** ⚠ WARNING
**Total Documents:** $TOTAL_DOCS
**Compliant:** $COMPLIANT_DOCS ($COMPLIANCE_RATE%)
**Non-Compliant:** $NON_COMPLIANT

The following documents are missing frontmatter:
$NON_COMPLIANT_LIST

**Action Required:** Add frontmatter to all documents.

EOF
fi

#
# CHECK 4: Stale Documents
#
echo -e "${GREEN}[4/10] Checking for stale documents...${NC}"
cat >> "$REPORT_FILE" << EOF
## Check 4: Stale Documents

EOF

STALE_COUNT=0
STALE_LIST=""
STALE_THRESHOLD=90 # days

# Find documents not updated in 90+ days
while IFS= read -r file; do
    if [[ "$file" =~ \.archive/ ]] || [[ "$file" =~ node_modules/ ]]; then
        continue
    fi
    
    # Get last modified date
    if [[ "$OSTYPE" == "darwin"* ]]; then
        LAST_MODIFIED=$(stat -f "%m" "$file")
    else
        LAST_MODIFIED=$(stat -c "%Y" "$file")
    fi
    
    CURRENT_TIME=$(date +%s)
    DAYS_OLD=$(( (CURRENT_TIME - LAST_MODIFIED) / 86400 ))
    
    if [ $DAYS_OLD -gt $STALE_THRESHOLD ]; then
        STALE_COUNT=$((STALE_COUNT + 1))
        STALE_LIST="$STALE_LIST\n- $file ($DAYS_OLD days old)"
    fi
done < <(find "$WORKSPACE_ROOT" -name "*.md" -type f)

if [ $STALE_COUNT -eq 0 ]; then
    echo -e "${GREEN}✓ No stale documents found${NC}"
    cat >> "$REPORT_FILE" << EOF
**Status:** ✓ PASS
**Stale Documents:** 0

No documents older than $STALE_THRESHOLD days.

EOF
else
    echo -e "${YELLOW}⚠ Found $STALE_COUNT stale documents${NC}"
    INFO_COUNT=$((INFO_COUNT + 1))
    cat >> "$REPORT_FILE" << EOF
**Status:** ℹ INFO
**Stale Documents:** $STALE_COUNT
**Threshold:** $STALE_THRESHOLD days

The following documents haven't been updated recently:
$STALE_LIST

**Action Suggested:** Review and update or archive these documents.

EOF
fi

#
# CHECK 5: Naming Convention Violations
#
echo -e "${GREEN}[5/10] Checking naming conventions...${NC}"
cat >> "$REPORT_FILE" << EOF
## Check 5: Naming Convention Violations

EOF

NAMING_VIOLATIONS=0
NAMING_LIST=""

while IFS= read -r file; do
    if [[ "$file" =~ \.archive/ ]] || [[ "$file" =~ node_modules/ ]]; then
        continue
    fi
    
    FILENAME=$(basename "$file")
    
    # Check if filename is kebab-case (lowercase with hyphens)
    if ! echo "$FILENAME" | grep -qE '^[a-z0-9-]+\.md$'; then
        NAMING_VIOLATIONS=$((NAMING_VIOLATIONS + 1))
        NAMING_LIST="$NAMING_LIST\n- $file (should be kebab-case)"
    fi
done < <(find "$WORKSPACE_ROOT" -name "*.md" -type f)

if [ $NAMING_VIOLATIONS -eq 0 ]; then
    echo -e "${GREEN}✓ All files follow naming conventions${NC}"
    cat >> "$REPORT_FILE" << EOF
**Status:** ✓ PASS
**Violations:** 0

All files use kebab-case naming.

EOF
else
    echo -e "${YELLOW}⚠ Found $NAMING_VIOLATIONS naming violations${NC}"
    WARNING_COUNT=$((WARNING_COUNT + 1))
    cat >> "$REPORT_FILE" << EOF
**Status:** ⚠ WARNING
**Violations:** $NAMING_VIOLATIONS

The following files don't follow kebab-case convention:
$NAMING_LIST

**Action Required:** Rename files to use lowercase with hyphens.

EOF
fi

#
# CHECK 6: Folder Structure Integrity
#
echo -e "${GREEN}[6/10] Checking folder structure...${NC}"
cat >> "$REPORT_FILE" << EOF
## Check 6: Folder Structure Integrity

EOF

REQUIRED_FOLDERS=(
    "personal-context"
    "knowledge"
    "projects"
    "templates"
    "scripts"
    "logs"
)

MISSING_FOLDERS=""
MISSING_COUNT=0

for folder in "${REQUIRED_FOLDERS[@]}"; do
    if [ ! -d "$WORKSPACE_ROOT/$folder" ]; then
        MISSING_COUNT=$((MISSING_COUNT + 1))
        MISSING_FOLDERS="$MISSING_FOLDERS\n- $folder"
    fi
done

if [ $MISSING_COUNT -eq 0 ]; then
    echo -e "${GREEN}✓ All required folders present${NC}"
    cat >> "$REPORT_FILE" << EOF
**Status:** ✓ PASS
**Missing Folders:** 0

All required folders are present.

EOF
else
    echo -e "${RED}✗ Missing $MISSING_COUNT required folders${NC}"
    CRITICAL_COUNT=$((CRITICAL_COUNT + 1))
    cat >> "$REPORT_FILE" << EOF
**Status:** ✗ CRITICAL
**Missing Folders:** $MISSING_COUNT

The following required folders are missing:
$MISSING_FOLDERS

**Action Required:** Create missing folders immediately.

EOF
fi

#
# CHECK 7: README File Presence
#
echo -e "${GREEN}[7/10] Checking README files...${NC}"
cat >> "$REPORT_FILE" << EOF
## Check 7: README File Presence

EOF

FOLDERS_WITHOUT_README=0
README_LIST=""

while IFS= read -r dir; do
    if [[ "$dir" =~ \.archive/ ]] || [[ "$dir" =~ node_modules/ ]] || [[ "$dir" =~ \.git/ ]]; then
        continue
    fi
    
    if [ ! -f "$dir/README.md" ]; then
        FOLDERS_WITHOUT_README=$((FOLDERS_WITHOUT_README + 1))
        README_LIST="$README_LIST\n- $dir"
    fi
done < <(find "$WORKSPACE_ROOT" -type d -mindepth 1 -maxdepth 3)

if [ $FOLDERS_WITHOUT_README -eq 0 ]; then
    echo -e "${GREEN}✓ All folders have README files${NC}"
    cat >> "$REPORT_FILE" << EOF
**Status:** ✓ PASS
**Folders Without README:** 0

All folders have README.md files.

EOF
else
    echo -e "${YELLOW}⚠ $FOLDERS_WITHOUT_README folders missing README${NC}"
    INFO_COUNT=$((INFO_COUNT + 1))
    cat >> "$REPORT_FILE" << EOF
**Status:** ℹ INFO
**Folders Without README:** $FOLDERS_WITHOUT_README

The following folders are missing README.md:
$README_LIST

**Action Suggested:** Add README.md to document folder purpose.

EOF
fi

#
# CHECK 8: Git Status
#
echo -e "${GREEN}[8/10] Checking git status...${NC}"
cat >> "$REPORT_FILE" << EOF
## Check 8: Git Status

EOF

cd "$WORKSPACE_ROOT"

if [ -d ".git" ]; then
    UNCOMMITTED=$(git status --porcelain | wc -l | tr -d ' ')
    
    if [ "$UNCOMMITTED" -eq 0 ]; then
        echo -e "${GREEN}✓ No uncommitted changes${NC}"
        cat >> "$REPORT_FILE" << EOF
**Status:** ✓ PASS
**Uncommitted Changes:** 0

Working directory is clean.

EOF
    else
        echo -e "${YELLOW}⚠ $UNCOMMITTED uncommitted changes${NC}"
        INFO_COUNT=$((INFO_COUNT + 1))
        cat >> "$REPORT_FILE" << EOF
**Status:** ℹ INFO
**Uncommitted Changes:** $UNCOMMITTED

There are uncommitted changes in the workspace.

**Action Suggested:** Review and commit changes.

\`\`\`
$(git status --short)
\`\`\`

EOF
    fi
else
    echo -e "${RED}✗ No git repository found${NC}"
    CRITICAL_COUNT=$((CRITICAL_COUNT + 1))
    cat >> "$REPORT_FILE" << EOF
**Status:** ✗ CRITICAL
**Git Repository:** Not found

No git repository initialized.

**Action Required:** Initialize git repository immediately.

EOF
fi

#
# CHECK 9: Disk Space Usage
#
echo -e "${GREEN}[9/10] Checking disk space...${NC}"
cat >> "$REPORT_FILE" << EOF
## Check 9: Disk Space Usage

EOF

WORKSPACE_SIZE=$(du -sh "$WORKSPACE_ROOT" | cut -f1)
DISK_USAGE=$(df -h "$WORKSPACE_ROOT" | tail -1 | awk '{print $5}' | tr -d '%')

echo -e "${GREEN}✓ Workspace size: $WORKSPACE_SIZE${NC}"
cat >> "$REPORT_FILE" << EOF
**Status:** ✓ PASS
**Workspace Size:** $WORKSPACE_SIZE
**Disk Usage:** $DISK_USAGE%

EOF

if [ "$DISK_USAGE" -gt 90 ]; then
    echo -e "${RED}✗ Disk usage critical: $DISK_USAGE%${NC}"
    CRITICAL_COUNT=$((CRITICAL_COUNT + 1))
    cat >> "$REPORT_FILE" << EOF
**Warning:** Disk usage is above 90%. Consider cleaning up or expanding storage.

EOF
elif [ "$DISK_USAGE" -gt 80 ]; then
    echo -e "${YELLOW}⚠ Disk usage high: $DISK_USAGE%${NC}"
    WARNING_COUNT=$((WARNING_COUNT + 1))
    cat >> "$REPORT_FILE" << EOF
**Warning:** Disk usage is above 80%. Monitor closely.

EOF
fi

#
# CHECK 10: Script Executability
#
echo -e "${GREEN}[10/10] Checking script permissions...${NC}"
cat >> "$REPORT_FILE" << EOF
## Check 10: Script Executability

EOF

NON_EXECUTABLE=0
SCRIPT_LIST=""

while IFS= read -r script; do
    if [ ! -x "$script" ]; then
        NON_EXECUTABLE=$((NON_EXECUTABLE + 1))
        SCRIPT_LIST="$SCRIPT_LIST\n- $script"
    fi
done < <(find "$WORKSPACE_ROOT/scripts" -name "*.sh" -type f 2>/dev/null)

if [ $NON_EXECUTABLE -eq 0 ]; then
    echo -e "${GREEN}✓ All scripts are executable${NC}"
    cat >> "$REPORT_FILE" << EOF
**Status:** ✓ PASS
**Non-Executable Scripts:** 0

All scripts have execute permissions.

EOF
else
    echo -e "${YELLOW}⚠ $NON_EXECUTABLE scripts not executable${NC}"
    WARNING_COUNT=$((WARNING_COUNT + 1))
    cat >> "$REPORT_FILE" << EOF
**Status:** ⚠ WARNING
**Non-Executable Scripts:** $NON_EXECUTABLE

The following scripts need execute permissions:
$SCRIPT_LIST

**Action Required:** Run \`chmod +x <script>\` for each.

EOF
fi

# Run synthesis health check
check_synthesis_health

#
# CHECK 11: Recently Changed Documents (Filing Intelligence)
#
echo -e "${GREEN}[11/14] Checking recently changed documents...${NC}"
cat >> "$REPORT_FILE" << EOF
## Check 11: Recently Changed Documents

EOF

RECENT_DOCS=0
MISFILED_DOCS=0
MISFILED_LIST=""

# Find documents modified in last 24 hours
while IFS= read -r file; do
    if [[ "$file" =~ \.archive/ ]] || [[ "$file" =~ node_modules/ ]] || [[ "$file" =~ \.git/ ]]; then
        continue
    fi
    
    RECENT_DOCS=$((RECENT_DOCS + 1))
    
    # Check filing location against rules
    # Client deliverables should be in /assets/
    if grep -q "type: deliverable\|type: email\|type: proposal\|type: blog-post" "$file" 2>/dev/null; then
        if [[ ! "$file" =~ /assets/ ]]; then
            MISFILED_DOCS=$((MISFILED_DOCS + 1))
            MISFILED_LIST="$MISFILED_LIST\n- $file (deliverable should be in /assets/)"
        fi
    fi
    
    # Project work should be in /projects/active/
    if grep -q "type: project\|type: planning" "$file" 2>/dev/null; then
        if [[ ! "$file" =~ /projects/active/ ]]; then
            MISFILED_DOCS=$((MISFILED_DOCS + 1))
            MISFILED_LIST="$MISFILED_LIST\n- $file (project should be in /projects/active/)"
        fi
    fi
    
    # Best practices should be in /knowledge/best-practices/
    if grep -q "type: best-practice" "$file" 2>/dev/null; then
        if [[ ! "$file" =~ /knowledge/best-practices/ ]]; then
            MISFILED_DOCS=$((MISFILED_DOCS + 1))
            MISFILED_LIST="$MISFILED_LIST\n- $file (best practice should be in /knowledge/best-practices/)"
        fi
    fi
    
done < <(find "$WORKSPACE_ROOT" -name "*.md" -type f -mtime -1 2>/dev/null)

echo -e "${GREEN}✓ Scanned $RECENT_DOCS recently changed documents${NC}"

if [ $MISFILED_DOCS -eq 0 ]; then
    cat >> "$REPORT_FILE" << EOF
**Status:** ✓ PASS
**Recently Changed:** $RECENT_DOCS documents (last 24 hours)
**Misfiled:** 0

All recently changed documents are properly filed.

EOF
else
    echo -e "${YELLOW}⚠ Found $MISFILED_DOCS misfiled documents${NC}"
    WARNING_COUNT=$((WARNING_COUNT + 1))
    cat >> "$REPORT_FILE" << EOF
**Status:** ⚠ WARNING
**Recently Changed:** $RECENT_DOCS documents (last 24 hours)
**Misfiled:** $MISFILED_DOCS

The following documents may be misfiled:
$MISFILED_LIST

**Action Required:** Move documents to correct locations per file-organization.mdc

EOF
fi

#
# CHECK 12: Enhanced Frontmatter Validation
#
echo -e "${GREEN}[12/14] Validating frontmatter completeness...${NC}"
cat >> "$REPORT_FILE" << EOF
## Check 12: Enhanced Frontmatter Validation

EOF

INCOMPLETE_FRONTMATTER=0
INCOMPLETE_LIST=""

while IFS= read -r file; do
    if [[ "$file" =~ \.archive/ ]] || [[ "$file" =~ node_modules/ ]]; then
        continue
    fi
    
    # Check for required fields
    HAS_TYPE=false
    HAS_STATUS=false
    HAS_CREATED=false
    HAS_UPDATED=false
    HAS_TAGS=false
    
    if head -n 1 "$file" | grep -q "^---$"; then
        # Extract frontmatter
        FM=$(sed -n '/^---$/,/^---$/p' "$file" | sed '1d;$d')
        
        grep -q "^type:" <<< "$FM" && HAS_TYPE=true
        grep -q "^status:" <<< "$FM" && HAS_STATUS=true
        grep -q "^created:" <<< "$FM" && HAS_CREATED=true
        grep -q "^updated:" <<< "$FM" && HAS_UPDATED=true
        grep -q "^tags:" <<< "$FM" && HAS_TAGS=true
        
        # Check if all required fields present
        if ! $HAS_TYPE || ! $HAS_STATUS || ! $HAS_CREATED || ! $HAS_UPDATED || ! $HAS_TAGS; then
            INCOMPLETE_FRONTMATTER=$((INCOMPLETE_FRONTMATTER + 1))
            MISSING=""
            $HAS_TYPE || MISSING="$MISSING type"
            $HAS_STATUS || MISSING="$MISSING status"
            $HAS_CREATED || MISSING="$MISSING created"
            $HAS_UPDATED || MISSING="$MISSING updated"
            $HAS_TAGS || MISSING="$MISSING tags"
            INCOMPLETE_LIST="$INCOMPLETE_LIST\n- $file (missing:$MISSING)"
        fi
    fi
done < <(find "$WORKSPACE_ROOT" -name "*.md" -type f -mtime -7 2>/dev/null)

if [ $INCOMPLETE_FRONTMATTER -eq 0 ]; then
    echo -e "${GREEN}✓ All recent documents have complete frontmatter${NC}"
    cat >> "$REPORT_FILE" << EOF
**Status:** ✓ PASS
**Incomplete Frontmatter:** 0

All recently changed documents have required fields.

EOF
else
    echo -e "${YELLOW}⚠ Found $INCOMPLETE_FRONTMATTER documents with incomplete frontmatter${NC}"
    WARNING_COUNT=$((WARNING_COUNT + 1))
    cat >> "$REPORT_FILE" << EOF
**Status:** ⚠ WARNING
**Incomplete Frontmatter:** $INCOMPLETE_FRONTMATTER

The following documents are missing required fields:
$INCOMPLETE_LIST

**Required Fields:** type, status, created, updated, tags

**Action Required:** Add missing fields to frontmatter.

EOF
fi

#
# CHECK 13: Knowledge Graph Integrity
#
echo -e "${GREEN}[13/14] Checking knowledge graph integrity...${NC}"
cat >> "$REPORT_FILE" << EOF
## Check 13: Knowledge Graph Integrity

EOF

DOCS_WITH_RELATIONS=0
DOCS_WITHOUT_RELATIONS=0
BROKEN_RELATIONS=0
BROKEN_RELATIONS_LIST=""

while IFS= read -r file; do
    if [[ "$file" =~ \.archive/ ]] || [[ "$file" =~ node_modules/ ]]; then
        continue
    fi
    
    # Check if file has relations field
    if head -n 20 "$file" | grep -q "^relations:"; then
        DOCS_WITH_RELATIONS=$((DOCS_WITH_RELATIONS + 1))
        
        # Extract and verify each relation
        RELATIONS=$(sed -n '/^relations:$/,/^[a-z].*:$/p' "$file" | grep "^  -" | sed 's/^  - //' | tr -d '"')
        
        while IFS= read -r relation; do
            if [ -n "$relation" ] && [[ ! "$relation" =~ ^[a-z].*: ]]; then
                # Resolve relative path
                FILE_DIR=$(dirname "$file")
                RELATION_PATH="$FILE_DIR/$relation"
                
                if [ ! -f "$RELATION_PATH" ]; then
                    BROKEN_RELATIONS=$((BROKEN_RELATIONS + 1))
                    BROKEN_RELATIONS_LIST="$BROKEN_RELATIONS_LIST\n- $file → $relation (not found)"
                fi
            fi
        done <<< "$RELATIONS"
    else
        DOCS_WITHOUT_RELATIONS=$((DOCS_WITHOUT_RELATIONS + 1))
    fi
done < <(find "$WORKSPACE_ROOT" -name "*.md" -type f)

TOTAL_CHECKED=$((DOCS_WITH_RELATIONS + DOCS_WITHOUT_RELATIONS))
GRAPH_COVERAGE=$((DOCS_WITH_RELATIONS * 100 / TOTAL_CHECKED))

echo -e "${GREEN}✓ Knowledge graph coverage: $GRAPH_COVERAGE%${NC}"

if [ $BROKEN_RELATIONS -eq 0 ]; then
    cat >> "$REPORT_FILE" << EOF
**Status:** ✓ PASS
**Documents with Relations:** $DOCS_WITH_RELATIONS
**Coverage:** $GRAPH_COVERAGE%
**Broken Relations:** 0

Knowledge graph is healthy.

EOF
else
    echo -e "${YELLOW}⚠ Found $BROKEN_RELATIONS broken relations${NC}"
    WARNING_COUNT=$((WARNING_COUNT + 1))
    cat >> "$REPORT_FILE" << EOF
**Status:** ⚠ WARNING
**Documents with Relations:** $DOCS_WITH_RELATIONS
**Coverage:** $GRAPH_COVERAGE%
**Broken Relations:** $BROKEN_RELATIONS

The following relations are broken:
$BROKEN_RELATIONS_LIST

**Action Required:** Fix or remove broken relations.

EOF
fi

#
# CHECK 14: Workspace Intelligence Summary
#
echo -e "${GREEN}[14/14] Generating workspace intelligence summary...${NC}"
cat >> "$REPORT_FILE" << EOF
## Check 14: Workspace Intelligence Summary

**Filing System:**
- Recently changed documents: $RECENT_DOCS (last 24 hours)
- Misfiled documents: $MISFILED_DOCS
- Frontmatter compliance: $(( (TOTAL_DOCS - INCOMPLETE_FRONTMATTER) * 100 / TOTAL_DOCS ))%

**Knowledge Graph:**
- Documents with relations: $DOCS_WITH_RELATIONS
- Graph coverage: $GRAPH_COVERAGE%
- Broken relations: $BROKEN_RELATIONS

**System Health:**
- Critical issues: $CRITICAL_COUNT
- Warnings: $WARNING_COUNT
- Info items: $INFO_COUNT

EOF

echo -e "${GREEN}✓ Workspace intelligence analysis complete${NC}"

#
# SUMMARY
#
echo ""
echo -e "${GREEN}Maintenance check complete!${NC}"
echo ""

# Update executive summary
sed -i.bak '/^## Executive Summary$/,/^---$/c\
## Executive Summary\
\
**Critical Issues:** '"$CRITICAL_COUNT"'\
**Warnings:** '"$WARNING_COUNT"'\
**Info Items:** '"$INFO_COUNT"'\
\
' "$REPORT_FILE"

if [ $CRITICAL_COUNT -gt 0 ]; then
    echo -e "${RED}✗ $CRITICAL_COUNT critical issues found${NC}"
    cat >> "$REPORT_FILE" << EOF
**Overall Status:** ✗ CRITICAL - Immediate action required

---

## Recommended Actions

1. Fix all critical issues immediately
2. Address warnings within 24 hours
3. Review info items within 1 week

EOF
    exit 1
elif [ $WARNING_COUNT -gt 0 ]; then
    echo -e "${YELLOW}⚠ $WARNING_COUNT warnings found${NC}"
    cat >> "$REPORT_FILE" << EOF
**Overall Status:** ⚠ WARNING - Action recommended

---

## Recommended Actions

1. Address warnings within 24 hours
2. Review info items within 1 week
3. Continue monitoring

EOF
    exit 2
else
    echo -e "${GREEN}✓ All checks passed!${NC}"
    cat >> "$REPORT_FILE" << EOF
**Overall Status:** ✓ PASS - System healthy

---

## Next Maintenance Check

Scheduled for: $(date -d "+1 day" +"%Y-%m-%d %H:%M:%S %Z" 2>/dev/null || date -v+1d +"%Y-%m-%d %H:%M:%S %Z")

EOF
    exit 0
fi

# Commit report to git
if [ -d ".git" ]; then
    git add "$REPORT_FILE"
    git commit -m "chore: Automated maintenance report $(date +%Y-%m-%d)" || true
fi

echo ""
echo "Report saved to: $REPORT_FILE"
