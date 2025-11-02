#!/bin/bash
# validate-export-structure.sh - Validate WorkspaceOS export structure
# Purpose: Ensure professional export layout before GitHub deployment
# Usage: Run from export directory before pushing to production

set -e

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

echo ""
echo -e "${BLUE}═══════════════════════════════════════════════════════════${NC}"
echo -e "${BLUE}   EXPORT STRUCTURE VALIDATION${NC}"
echo -e "${BLUE}═══════════════════════════════════════════════════════════${NC}"
echo ""

ERRORS=0
WARNINGS=0

# ROOT DIRECTORY CHECK
echo -e "${BLUE}[1/6] Checking root directory...${NC}"
ROOT_FILES=$(find . -maxdepth 1 -type f | wc -l | tr -d ' ')
ROOT_DIRS=$(find . -maxdepth 1 -type d | wc -l | tr -d ' ')

if [ $ROOT_FILES -gt 10 ]; then
  echo -e "${RED}❌ ERROR: Too many files at root ($ROOT_FILES found)${NC}"
  echo -e "${RED}   Scripts should be in /scripts/, not at root${NC}"
  ((ERRORS++))
else
  echo -e "${GREEN}✓ Root file count acceptable ($ROOT_FILES files)${NC}"
fi

if [ $ROOT_FILES -eq 7 ] || [ $ROOT_FILES -eq 8 ]; then
  echo -e "${GREEN}✓ Root files correct ($ROOT_FILES files)${NC}"
else
  echo -e "${YELLOW}⚠ WARNING: Expected 7-8 root files, found $ROOT_FILES${NC}"
  ((WARNINGS++))
fi

echo ""

# DIRECTORY STRUCTURE CHECK
echo -e "${BLUE}[2/6] Checking directory structure...${NC}"

test -d scripts && echo -e "${GREEN}✓ /scripts/ present${NC}" || { echo -e "${RED}❌ /scripts/ MISSING${NC}"; ((ERRORS++)); }
test -d knowledge && echo -e "${GREEN}✓ /knowledge/ present${NC}" || { echo -e "${RED}❌ /knowledge/ MISSING${NC}"; ((ERRORS++)); }
test -d templates && echo -e "${GREEN}✓ /templates/ present${NC}" || { echo -e "${RED}❌ /templates/ MISSING${NC}"; ((ERRORS++)); }
test -d workflows && echo -e "${GREEN}✓ /workflows/ present${NC}" || { echo -e "${RED}❌ /workflows/ MISSING${NC}"; ((ERRORS++)); }
test -d docs && echo -e "${GREEN}✓ /docs/ present${NC}" || { echo -e "${RED}❌ /docs/ MISSING${NC}"; ((ERRORS++)); }
test -d .cursor && echo -e "${GREEN}✓ /.cursor/ present${NC}" || { echo -e "${RED}❌ /.cursor/ MISSING${NC}"; ((ERRORS++)); }

echo ""

# SCRIPTS CHECK
echo -e "${BLUE}[3/6] Checking scripts...${NC}"
SCRIPT_COUNT=$(ls scripts/*.sh 2>/dev/null | wc -l | tr -d ' ')
if [ $SCRIPT_COUNT -ge 20 ]; then
  echo -e "${GREEN}✓ Scripts present ($SCRIPT_COUNT files)${NC}"
else
  echo -e "${YELLOW}⚠ WARNING: Expected 20+ scripts, found $SCRIPT_COUNT${NC}"
  ((WARNINGS++))
fi

# Check for key deployment scripts
test -f scripts/prepare-release.sh && echo -e "${GREEN}✓ prepare-release.sh present${NC}" || { echo -e "${YELLOW}⚠ prepare-release.sh missing${NC}"; ((WARNINGS++)); }
test -f scripts/quick-validate.sh && echo -e "${GREEN}✓ quick-validate.sh present${NC}" || { echo -e "${RED}❌ quick-validate.sh MISSING${NC}"; ((ERRORS++)); }
test -f scripts/automated-maintenance.sh && echo -e "${GREEN}✓ automated-maintenance.sh present${NC}" || { echo -e "${RED}❌ automated-maintenance.sh MISSING${NC}"; ((ERRORS++)); }

echo ""

# .CURSOR CHECK
echo -e "${BLUE}[4/6] Checking .cursor system...${NC}"
MDC_COUNT=$(ls .cursor/rules/*.mdc 2>/dev/null | wc -l | tr -d ' ')
if [ $MDC_COUNT -eq 8 ]; then
  echo -e "${GREEN}✓ .cursor/rules/ complete (8 .mdc files)${NC}"
elif [ $MDC_COUNT -gt 0 ]; then
  echo -e "${YELLOW}⚠ WARNING: .cursor/rules has $MDC_COUNT files (expected 8)${NC}"
  ((WARNINGS++))
else
  echo -e "${RED}❌ ERROR: .cursor/rules/ has no .mdc files${NC}"
  ((ERRORS++))
fi

test -f .cursor/MEMORY-DEFINITIONS.md && echo -e "${GREEN}✓ MEMORY-DEFINITIONS.md present${NC}" || { echo -e "${YELLOW}⚠ MEMORY-DEFINITIONS.md missing${NC}"; ((WARNINGS++)); }
test -f .cursor/README.md && echo -e "${GREEN}✓ .cursor/README.md present${NC}" || { echo -e "${YELLOW}⚠ .cursor/README.md missing${NC}"; ((WARNINGS++)); }

echo ""

# DOCUMENTATION CHECK
echo -e "${BLUE}[5/6] Checking documentation...${NC}"
test -f README.md && echo -e "${GREEN}✓ README.md present${NC}" || { echo -e "${RED}❌ README.md MISSING${NC}"; ((ERRORS++)); }
test -f SYSTEM-GUIDE.md && echo -e "${GREEN}✓ SYSTEM-GUIDE.md present${NC}" || { echo -e "${RED}❌ SYSTEM-GUIDE.md MISSING${NC}"; ((ERRORS++)); }

# Check if START-HERE.md exists (might not in all versions)
if [ -f START-HERE.md ]; then
  echo -e "${GREEN}✓ START-HERE.md present${NC}"
else
  echo -e "${YELLOW}⚠ START-HERE.md not found (optional)${NC}"
fi

echo ""

# INSTALLATION CHECK
echo -e "${BLUE}[6/6] Checking installation files...${NC}"
test -x install.sh && echo -e "${GREEN}✓ install.sh executable${NC}" || { echo -e "${RED}❌ install.sh not executable${NC}"; ((ERRORS++)); }
test -f .cursorrules && echo -e "${GREEN}✓ .cursorrules present${NC}" || { echo -e "${RED}❌ .cursorrules MISSING${NC}"; ((ERRORS++)); }
test -f .gitignore && echo -e "${GREEN}✓ .gitignore present${NC}" || { echo -e "${YELLOW}⚠ .gitignore missing${NC}"; ((WARNINGS++)); }

echo ""
echo -e "${BLUE}═══════════════════════════════════════════════════════════${NC}"

# SUMMARY
if [ $ERRORS -eq 0 ] && [ $WARNINGS -eq 0 ]; then
  echo -e "${GREEN}✅ EXPORT STRUCTURE VALIDATION PASSED${NC}"
  echo -e "${GREEN}   Ready for GitHub deployment${NC}"
  echo ""
  exit 0
elif [ $ERRORS -eq 0 ]; then
  echo -e "${YELLOW}⚠️  EXPORT STRUCTURE VALIDATION PASSED WITH WARNINGS${NC}"
  echo -e "${YELLOW}   Warnings: $WARNINGS${NC}"
  echo -e "${YELLOW}   Review warnings above${NC}"
  echo ""
  exit 0
else
  echo -e "${RED}❌ EXPORT STRUCTURE VALIDATION FAILED${NC}"
  echo -e "${RED}   Errors: $ERRORS${NC}"
  echo -e "${RED}   Warnings: $WARNINGS${NC}"
  echo ""
  echo -e "${RED}Fix errors above before GitHub deployment.${NC}"
  echo ""
  exit 1
fi





