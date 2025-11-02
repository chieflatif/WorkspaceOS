#!/bin/bash
# analyze-session-compliance.sh - Session Compliance Analyzer
# Purpose: Analyze how well AI followed WorkspaceOS rules during session
# Usage: Run at end of session via session-close.sh
# Updated: 2025-10-31 for current architecture

set -e

WORKSPACE_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OUTPUT_DIR="$WORKSPACE_ROOT/logs/session-compliance"
TIMESTAMP=$(date +"%Y-%m-%d-%H%M%S")
REPORT_FILE="$OUTPUT_DIR/compliance-report-$TIMESTAMP.md"

# Create output directory
mkdir -p "$OUTPUT_DIR"

echo ""
echo "🔍 Session Compliance Analysis"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "Analyzing agent behavior for THIS conversation..."
echo ""

# Create compliance analysis report
cat > "$REPORT_FILE" << 'EOF'
---
type: compliance-report
status: active
created: TIMESTAMP_PLACEHOLDER
updated: TIMESTAMP_PLACEHOLDER
tags: [compliance, session-analysis, agent-behavior]
relations:
  - ../../.cursor/rules/file-organization.mdc
  - ../session-health-TIMESTAMP_SHORT.md
summary: "Agent behavior compliance audit for this session"
---

# Session Compliance Analysis

**Date:** DATE_PLACEHOLDER
**Session:** TIMESTAMP_SHORT_PLACEHOLDER

---

## COMPLIANCE CHECKLIST

### 1. User Rules Compliance

**Did the agent follow all 7 User Rules?**

- [ ] Rule 1: Acted as workspace assistant (not coding assistant)
- [ ] Rule 2: Created artifacts as primary output (not just discussion)
- [ ] Rule 3: Validated every file operation with scripts
- [ ] Rule 4: Filed documents in correct locations (file-organization.mdc)
- [ ] Rule 5: Executed immediately when clear, asked when complex
- [ ] Rule 6: Framed actions as operations (showed results, not process)
- [ ] Rule 7: Maintained workspace intelligence (updated relations)

**Rating:** _/7 rules followed

---

### 2. File Organization Compliance

**Did the agent use file-organization.mdc decision tree?**

Check recent documents:
- [ ] Client deliverables → /assets/
- [ ] Project work → /projects/active/
- [ ] Best practices → /knowledge/best-practices/
- [ ] Documentation → /docs/
- [ ] Standalone reference → Correct location per Q1-Q4

**Issues Found:**
- (List any misfiled documents)

---

### 3. Document Standards Compliance

**Did all created documents have:**
- [ ] Complete frontmatter (type, status, created, updated, tags)
- [ ] Kebab-case naming
- [ ] Relations field (knowledge graph)
- [ ] Proper location

**Issues Found:**
- (List any non-compliant documents)

---

### 4. Workflow Compliance

**Did the agent:**
- [ ] Run quick-validate.sh after file creation?
- [ ] Update cross-references when creating documents?
- [ ] Follow protection protocol for .mdc files?
- [ ] Use appropriate .mdc workflow files?

---

### 5. Memory Activation

**Which memories were triggered this session?**

- [ ] Memory: "Read .mdc files before responding"
- [ ] Memory: "After creating files, run validation"
- [ ] Memory: "Use file-organization.mdc for filing"
- [ ] Memory: "Conversation not documents (unless requested)"
- [ ] Memory: "When user says 'just had call' - execute intake workflow"

**Rating:** _/relevant memories activated

---

## BEHAVIOR ANALYSIS

### What Went Well
- (List good agent behaviors)
- 

### Issues / Violations
- (List where agent didn't follow rules)
- 

### Failure Modes Detected
- (List any systematic failures)
- 

---

## RECOMMENDATIONS

### For User Rules
- (Suggest rule improvements if needed)

### For .mdc Files
- (Suggest .mdc updates if patterns emerge)

### For Memories
- (Suggest new memories if gaps found)

### For Agent Training
- (Note patterns for system improvement)

---

## OVERALL COMPLIANCE RATING

**Score:** __/10

**Status:** ✅ Excellent | ⚠️ Needs Improvement | ❌ Non-Compliant

**Summary:**
(1-2 sentence summary of agent performance this session)

---

## NEXT SESSION IMPROVEMENTS

1. 
2. 
3. 

---

**Report Generated:** DATE_PLACEHOLDER TIME_PLACEHOLDER
**Audit Complete**
EOF

# Replace placeholders
sed -i.bak "s/TIMESTAMP_PLACEHOLDER/$(date +"%Y-%m-%d %H:%M")/g" "$REPORT_FILE"
sed -i.bak "s/TIMESTAMP_SHORT_PLACEHOLDER/$TIMESTAMP/g" "$REPORT_FILE"
sed -i.bak "s/TIMESTAMP_SHORT/$TIMESTAMP/g" "$REPORT_FILE"
sed -i.bak "s/DATE_PLACEHOLDER/$(date +"%Y-%m-%d")/g" "$REPORT_FILE"
sed -i.bak "s/TIME_PLACEHOLDER/$(date +"%H:%M:%S")/g" "$REPORT_FILE"
rm -f "$REPORT_FILE.bak"

echo "✅ Compliance analysis template generated"
echo ""
echo "Report created: $REPORT_FILE"
echo ""
echo "📋 NEXT STEPS:"
echo "   1. Review this conversation"
echo "   2. Fill in the checklist"
echo "   3. Rate agent compliance"
echo "   4. Note improvements for next session"
echo ""
echo "This report helps identify where the system needs improvement."
echo ""

exit 0
