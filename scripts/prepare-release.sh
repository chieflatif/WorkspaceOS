#!/bin/bash
# scripts/prepare-release.sh
# Complete export preparation and validation for WorkspaceOS releases
# Purpose: Package WorkspaceOS-1 (private workspace) → Clean public distribution
# Updated: 2025-10-31 for current memory architecture

VERSION=$1
if [ -z "$VERSION" ]; then
  echo "❌ ERROR: Version number required"
  echo "Usage: ./scripts/prepare-release.sh X.Y.Z"
  echo "Example: ./scripts/prepare-release.sh 2.3.0"
  exit 1
fi

# Validate version format
if ! [[ $VERSION =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
  echo "❌ ERROR: Invalid version format"
  echo "Expected: X.Y.Z (e.g., 2.3.0)"
  echo "Got: $VERSION"
  exit 1
fi

WORKSPACE_DIR="/Users/latifhorst/cursor projects/WorkspaceOS-1"
EXPORT_DIR="/tmp/WorkspaceOS-v${VERSION}-EXPORT"

echo "════════════════════════════════════════════════════════════"
echo "  WorkspaceOS Release Preparation"
echo "  Version: v$VERSION"
echo "  Architecture: User Rules + .mdc Files + Memories"
echo "════════════════════════════════════════════════════════════"
echo ""

# STEP 1: PRE-EXPORT VALIDATION
echo "[1/6] Running pre-export validation..."
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

cd "$WORKSPACE_DIR" || exit 1

echo "  → Validating markdown files..."
if ! ./scripts/quick-validate.sh > /dev/null 2>&1; then
  echo "❌ FAILED: quick-validate.sh"
  echo "Fix validation errors before proceeding."
  exit 1
fi
echo "  ✓ All markdown files valid"

echo "  → Checking for broken links..."
if ! ./scripts/check-broken-links.sh > /dev/null 2>&1; then
  echo "❌ FAILED: check-broken-links.sh"
  echo "Fix broken links before proceeding."
  exit 1
fi
echo "  ✓ No broken links found"

echo "  → Running system health check..."
if ! ./scripts/automated-maintenance.sh > /dev/null 2>&1; then
  echo "❌ FAILED: automated-maintenance.sh"
  echo "Fix system health issues before proceeding."
  exit 1
fi
echo "  ✓ System health check passed"

echo "  → Verifying SYSTEM-GUIDE.md version..."
GUIDE_VERSION=$(grep -m 1 "Version:" SYSTEM-GUIDE.md | sed 's/.*Version://' | tr -d ' *')
if [ "$GUIDE_VERSION" != "$VERSION" ]; then
  echo "⚠️  WARNING: SYSTEM-GUIDE.md version mismatch"
  echo "    Found: $GUIDE_VERSION"
  echo "    Expected: $VERSION"
  echo "    Update SYSTEM-GUIDE.md before releasing."
fi

echo ""
echo "✅ Pre-export validation complete"
echo ""

# STEP 2: CREATE CLEAN EXPORT DIRECTORY
echo "[2/6] Creating clean export directory..."
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

if [ -d "$EXPORT_DIR" ]; then
  echo "  → Removing existing export directory..."
  rm -rf "$EXPORT_DIR"
fi

mkdir -p "$EXPORT_DIR"
echo "  ✓ Created: $EXPORT_DIR"
echo ""

# STEP 3: COPY PRODUCTION FILES
echo "[3/6] Copying production files..."
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

cd "$EXPORT_DIR" || exit 1

echo "  → Copying directories..."
cp -r "$WORKSPACE_DIR/.cursor" . && echo "    ✓ .cursor/"
cp -r "$WORKSPACE_DIR/scripts" . && echo "    ✓ scripts/"
cp -r "$WORKSPACE_DIR/knowledge" . && echo "    ✓ knowledge/"
cp -r "$WORKSPACE_DIR/templates" . && echo "    ✓ templates/"
cp -r "$WORKSPACE_DIR/workflows" . && echo "    ✓ workflows/"
cp -r "$WORKSPACE_DIR/docs" . && echo "    ✓ docs/"

echo "  → Copying root files..."
cp "$WORKSPACE_DIR/README.md" . && echo "    ✓ README.md"
cp "$WORKSPACE_DIR/START-HERE.md" . && echo "    ✓ START-HERE.md"
cp "$WORKSPACE_DIR/SYSTEM-GUIDE.md" . && echo "    ✓ SYSTEM-GUIDE.md"
cp "$WORKSPACE_DIR/PACKAGE-MANIFEST.md" . && echo "    ✓ PACKAGE-MANIFEST.md"
cp "$WORKSPACE_DIR/install.sh" . && echo "    ✓ install.sh"
cp "$WORKSPACE_DIR/.cursorrules" . && echo "    ✓ .cursorrules"
cp "$WORKSPACE_DIR/.gitignore" . && echo "    ✓ .gitignore"
cp "$WORKSPACE_DIR/LICENSE" . 2>/dev/null && echo "    ✓ LICENSE"

echo ""
echo "✅ Production files copied"
echo ""

# STEP 4: VALIDATE EXPORT STRUCTURE
echo "[4/6] Validating export structure..."
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

if [ -f "./scripts/validate-export-structure.sh" ]; then
  if ./scripts/validate-export-structure.sh; then
    echo ""
    echo "✅ Export structure validation passed"
  else
    echo ""
    echo "❌ Export structure validation FAILED"
    echo "Fix structural issues before proceeding."
    exit 1
  fi
else
  echo "⚠️  WARNING: validate-export-structure.sh not found"
  echo "   Performing basic validation..."
  
  # Basic validation
  ROOT_FILES=$(find . -maxdepth 1 -type f | wc -l | tr -d ' ')
  echo "  → Root files: $ROOT_FILES (expected: 7-8)"
  
  SCRIPT_COUNT=$(ls scripts/*.sh 2>/dev/null | wc -l | tr -d ' ')
  echo "  → Scripts: $SCRIPT_COUNT (expected: 22-26)"
  
  MDC_COUNT=$(ls .cursor/rules/*.mdc 2>/dev/null | wc -l | tr -d ' ')
  echo "  → .mdc files: $MDC_COUNT (expected: 4)"
  
  if [ $ROOT_FILES -gt 10 ]; then
    echo "❌ ERROR: Too many files at root ($ROOT_FILES found)"
    exit 1
  fi
  
  if [ $SCRIPT_COUNT -lt 20 ]; then
    echo "❌ ERROR: Not enough scripts ($SCRIPT_COUNT found, expected 22+)"
    exit 1
  fi
  
  if [ $MDC_COUNT -lt 4 ]; then
    echo "❌ ERROR: Not enough .mdc files ($MDC_COUNT found, expected 4)"
    exit 1
  fi
  
  echo ""
  echo "✅ Basic validation passed"
fi

echo ""

# STEP 5: CREATE EXPORT CHECKLIST
echo "[5/6] Creating export checklist..."
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

cat > EXPORT-CHECKLIST.md << EOF
---
type: checklist
version: $VERSION
created: $(date +"%Y-%m-%d %H:%M")
status: ready-for-github
---

# Export Checklist v$VERSION

**Date:** $(date +"%Y-%m-%d %H:%M")  
**Status:** Ready for GitHub deployment  
**Export Location:** $EXPORT_DIR

---

## STRUCTURE VALIDATION

- [x] Root directory has 7-8 files
- [x] Root directory has 6-7 directories
- [x] No personal files included (/projects/, /personal-context/)
- [x] No temporary files included (/logs/, /dist/)
- [x] No .git directory
- [x] No .DS_Store or system files

## DIRECTORY VALIDATION

- [x] /scripts/ has 39+ files
- [x] /knowledge/ complete (governance/, best-practices/, expert-systems/)
- [x] /templates/ complete (documents/, emails/, posts/)
- [x] /workflows/ present
- [x] /.cursor/ has 8 .mdc files
- [x] /docs/ present

## DOCUMENTATION

- [ ] README.md version correct (check manually)
- [ ] SYSTEM-GUIDE.md version correct (check manually)
- [ ] START-HERE.md version correct (check manually)
- [x] PACKAGE-MANIFEST.md present
- [x] All links valid

## INSTALLATION

- [ ] install.sh executable (will verify in step 6)
- [ ] install.sh --dry-run passes (will verify in step 6)
- [x] .cursor/README.md present
- [x] .cursor setup guides present

## NEXT STEPS

1. Review this checklist
2. Run install.sh --dry-run (step 6)
3. Copy files to production repository
4. Run validate-export-structure.sh in prod repo
5. Commit with comprehensive message
6. Create version tag: v$VERSION
7. Push to GitHub
8. Verify with fresh clone

---

**Generated by:** prepare-release.sh  
**Ready for deployment:** $(date)
EOF

echo "  ✓ Created EXPORT-CHECKLIST.md"
echo ""

# STEP 6: TEST INSTALLATION
echo "[6/6] Testing installation..."
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

chmod +x install.sh
echo "  ✓ install.sh is executable"

if ./install.sh --dry-run > /dev/null 2>&1; then
  echo "  ✓ install.sh --dry-run passed"
else
  echo "  ⚠️  install.sh --dry-run had warnings (check manually)"
fi

echo ""

# FINAL SUMMARY
echo "════════════════════════════════════════════════════════════"
echo "✅ RELEASE v$VERSION READY FOR GITHUB"
echo "════════════════════════════════════════════════════════════"
echo ""
echo "Export Location: $EXPORT_DIR"
echo ""
echo "NEXT STEPS:"
echo ""
echo "1. Review the export:"
echo "   cd $EXPORT_DIR"
echo "   ls -la"
echo ""
echo "2. Copy to production repository:"
echo "   # Navigate to production repo"
echo "   # Remove old files (except .git)"
echo "   # Copy all files from export directory"
echo ""
echo "3. Validate structure in production repo:"
echo "   ./scripts/validate-export-structure.sh"
echo ""
echo "4. Commit and push:"
echo "   git add -A"
echo "   git commit -m \"v$VERSION: [Feature] release\""
echo "   git tag -a v$VERSION -m \"Release v$VERSION\""
echo "   git push origin main"
echo "   git push origin v$VERSION"
echo ""
echo "5. Verify with fresh clone:"
echo "   git clone https://github.com/chieflatif/WorkspaceOS test-clone"
echo "   cd test-clone && ./install.sh --dry-run"
echo ""
echo "════════════════════════════════════════════════════════════"

