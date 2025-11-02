#!/bin/bash
# scripts/validate-export-structure.sh
# Validates WorkspaceOS export structure for professional GitHub deployment
# Based on Part 11: Export & Deployment Process

echo "════════════════════════════════════════════════════════════"
echo "  WorkspaceOS Export Structure Validation"
echo "════════════════════════════════════════════════════════════"
echo ""

VALIDATION_FAILED=0

# ROOT DIRECTORY CHECK
echo "[1/6] Checking root directory structure..."
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

ROOT_FILES=$(find . -maxdepth 1 -type f -not -name ".*" | wc -l | tr -d ' ')
ROOT_DIRS=$(find . -maxdepth 1 -type d -not -name "." -not -name ".." -not -name ".*" | wc -l | tr -d ' ')

echo "Root files: $ROOT_FILES"
echo "Root directories: $ROOT_DIRS"
echo ""

if [ $ROOT_FILES -gt 10 ]; then
  echo "❌ ERROR: Too many files at root ($ROOT_FILES found)"
  echo "   Expected: 7-8 files"
  echo "   Scripts should be in /scripts/, not at root"
  echo "   Documentation should be in /docs/, not at root"
  VALIDATION_FAILED=1
elif [ $ROOT_FILES -ge 7 ] && [ $ROOT_FILES -le 8 ]; then
  echo "✓ Root file count correct ($ROOT_FILES files)"
else
  echo "⚠️  WARNING: Unexpected root file count ($ROOT_FILES found, expected 7-8)"
fi

if [ $ROOT_DIRS -ge 6 ] && [ $ROOT_DIRS -le 7 ]; then
  echo "✓ Root directory count correct ($ROOT_DIRS directories)"
else
  echo "⚠️  WARNING: Unexpected directory count ($ROOT_DIRS found, expected 6-7)"
fi

echo ""

# REQUIRED DIRECTORIES CHECK
echo "[2/6] Checking required directories..."
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

REQUIRED_DIRS=("scripts" "knowledge" "templates" "workflows" "docs" ".cursor")

for dir in "${REQUIRED_DIRS[@]}"; do
  if [ -d "$dir" ]; then
    echo "✓ /$dir/ present"
  else
    echo "❌ ERROR: /$dir/ MISSING"
    VALIDATION_FAILED=1
  fi
done

echo ""

# SCRIPTS CHECK
echo "[3/6] Checking scripts directory..."
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

if [ -d "scripts" ]; then
  SCRIPT_COUNT=$(ls scripts/*.sh 2>/dev/null | wc -l | tr -d ' ')
  
  if [ $SCRIPT_COUNT -ge 39 ]; then
    echo "✓ Scripts present ($SCRIPT_COUNT files)"
  elif [ $SCRIPT_COUNT -ge 35 ]; then
    echo "⚠️  WARNING: Only $SCRIPT_COUNT scripts found (expected 39+)"
  else
    echo "❌ ERROR: Not enough scripts ($SCRIPT_COUNT found, expected 39+)"
    VALIDATION_FAILED=1
  fi
  
  # Check if scripts are executable
  NON_EXECUTABLE=$(find scripts -name "*.sh" ! -perm -111 2>/dev/null | wc -l | tr -d ' ')
  if [ $NON_EXECUTABLE -gt 0 ]; then
    echo "⚠️  WARNING: $NON_EXECUTABLE scripts are not executable"
    echo "   Run: chmod +x scripts/*.sh"
  else
    echo "✓ All scripts are executable"
  fi
else
  echo "❌ ERROR: scripts/ directory missing"
  VALIDATION_FAILED=1
fi

echo ""

# THREE-TIER SYSTEM CHECK
echo "[4/6] Checking three-tier system (.cursor/)..."
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

if [ -d ".cursor" ]; then
  # Check .mdc files
  if [ -d ".cursor/rules" ]; then
    MDC_COUNT=$(ls .cursor/rules/*.mdc 2>/dev/null | wc -l | tr -d ' ')
    
    if [ $MDC_COUNT -eq 8 ]; then
      echo "✓ .cursor/rules/ complete (8 .mdc files)"
    else
      echo "❌ ERROR: .cursor/rules has $MDC_COUNT .mdc files, expected 8"
      VALIDATION_FAILED=1
    fi
  else
    echo "❌ ERROR: .cursor/rules/ directory missing"
    VALIDATION_FAILED=1
  fi
  
  # Check required .cursor files
  CURSOR_FILES=("MEMORY-DEFINITIONS.md" "USER-RULES-SETUP.md" "MIGRATION-GUIDE.md" "README.md")
  
  for file in "${CURSOR_FILES[@]}"; do
    if [ -f ".cursor/$file" ]; then
      echo "✓ .cursor/$file present"
    else
      echo "❌ ERROR: .cursor/$file MISSING"
      VALIDATION_FAILED=1
    fi
  done
else
  echo "❌ ERROR: .cursor/ directory missing"
  VALIDATION_FAILED=1
fi

echo ""

# DOCUMENTATION CHECK
echo "[5/6] Checking documentation..."
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

DOC_FILES=("README.md" "START-HERE.md" "SYSTEM-GUIDE.md" "PACKAGE-MANIFEST.md")

for file in "${DOC_FILES[@]}"; do
  if [ -f "$file" ]; then
    echo "✓ $file present"
  else
    echo "❌ ERROR: $file MISSING"
    VALIDATION_FAILED=1
  fi
done

echo ""

# INSTALLATION FILES CHECK
echo "[6/6] Checking installation files..."
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

if [ -f "install.sh" ]; then
  if [ -x "install.sh" ]; then
    echo "✓ install.sh present and executable"
  else
    echo "⚠️  WARNING: install.sh not executable"
    echo "   Run: chmod +x install.sh"
  fi
else
  echo "❌ ERROR: install.sh MISSING"
  VALIDATION_FAILED=1
fi

if [ -f ".cursorrules" ]; then
  echo "✓ .cursorrules present"
else
  echo "❌ ERROR: .cursorrules MISSING"
  VALIDATION_FAILED=1
fi

if [ -f ".gitignore" ]; then
  echo "✓ .gitignore present"
else
  echo "⚠️  WARNING: .gitignore missing (optional but recommended)"
fi

echo ""

# UNWANTED FILES CHECK
echo "Checking for unwanted files..."
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

UNWANTED_FOUND=0

# Check for personal directories
UNWANTED_DIRS=("projects" "personal-context" "assets" "import-intake" "logs" "dist" ".archive")

for dir in "${UNWANTED_DIRS[@]}"; do
  if [ -d "$dir" ]; then
    echo "❌ ERROR: Unwanted directory found: /$dir/"
    echo "   This should NOT be in production export"
    VALIDATION_FAILED=1
    UNWANTED_FOUND=1
  fi
done

# Check for .git directory
if [ -d ".git" ]; then
  echo "⚠️  WARNING: .git directory present"
  echo "   Production export should start with clean git history"
fi

# Check for system files
if ls -a | grep -q "\.DS_Store"; then
  echo "⚠️  WARNING: .DS_Store files found"
  echo "   Run: find . -name .DS_Store -delete"
fi

if [ $UNWANTED_FOUND -eq 0 ]; then
  echo "✓ No unwanted directories found"
fi

echo ""

# FINAL VERDICT
echo "════════════════════════════════════════════════════════════"

if [ $VALIDATION_FAILED -eq 0 ]; then
  echo "✅ EXPORT STRUCTURE VALIDATION PASSED"
  echo ""
  echo "This export is ready for GitHub deployment."
  echo "Professional structure confirmed."
  echo ""
  echo "Next steps:"
  echo "1. Review files manually"
  echo "2. Copy to production repository"
  echo "3. Commit and push to GitHub"
  echo "════════════════════════════════════════════════════════════"
  exit 0
else
  echo "❌ EXPORT STRUCTURE VALIDATION FAILED"
  echo ""
  echo "Fix the errors above before deploying to GitHub."
  echo "This export does NOT meet professional standards."
  echo ""
  echo "Common fixes:"
  echo "• Remove personal directories (projects/, personal-context/)"
  echo "• Remove temporary directories (logs/, dist/)"
  echo "• Ensure all scripts are in /scripts/ (not at root)"
  echo "• Verify .cursor/ has 8 .mdc files"
  echo "• Run: chmod +x scripts/*.sh install.sh"
  echo "════════════════════════════════════════════════════════════"
  exit 1
fi

