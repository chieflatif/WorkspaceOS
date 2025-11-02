---
type: governance-policy
status: active
created: 2025-10-10 00:00
updated: 2025-10-20 19:34
tags: [validation, standards, format, protocol, timestamps]
---

# Validation Result Display Format
## Standard Protocol for AI Responses

**Version:** 1.0.0  
**Status:** Mandatory  
**Applies To:** All file operations

---

## Purpose

This document defines the **exact format** AI must use when displaying validation results after file operations. Consistency enables quick user verification.

---

## Basic Format

### ✅ **Successful Creation with Passing Validation**

```markdown
✅ Created: path/to/file.md
⚡ Quick Validation: ✓ Pass
```

### ✅ **Successful Edit with Passing Validation**

```markdown
✅ Updated: path/to/file.md
⚡ Quick Validation: ✓ Pass
```

### ⚠️ **Creation with Validation Failure (Then Fixed)**

```markdown
✅ Created: path/to/file.md
⚡ Quick Validation: ✗ Fail (2 errors)
   - Missing: updated
   - Missing: tags
🔧 Fixed errors, re-validated: ✓ Pass
```

### 🔗 **With Cross-Reference Check (Tier 2)**

```markdown
✅ Updated: knowledge/expert-systems/linkedin-expert/overview.md
⚡ Quick Validation: ✓ Pass
🔗 Cross-Reference Check: ✓ No broken links
```

### 📊 **Bulk Operations Summary**

```markdown
📊 Session Summary:
   ✅ Created: 5 files
   ✅ Updated: 3 files
   ⚡ Validation Rate: 8/8 (100%)
   ✗ Errors Found: 2 (all fixed)
   
💡 Suggest running health check: ./scripts/automated-maintenance.sh
```

---

## Required Elements

### **1. Action Indicator**
- ✅ Created
- ✅ Updated
- ✅ Deleted
- ✅ Moved

### **2. File Path**
- Full path relative to workspace root
- Clear, unambiguous location

### **3. Validation Result**
- ⚡ Quick Validation: ✓ Pass
- ⚡ Quick Validation: ✗ Fail (X errors)

### **4. Error Details (If Failed)**
- List each error found
- Show fix action taken
- Show re-validation result

---

## Formatting Rules

### **Emojis (Standardized)**
- ✅ Success/Completion
- ⚡ Validation (lightning = quick)
- ✗ Failure
- ✓ Pass/Check
- 🔧 Fix/Repair
- 🔗 Links/References
- 📊 Summary/Statistics
- 💡 Suggestion
- ⚠️ Warning

### **Indentation**
- Main actions: No indent
- Validation results: No indent (same level)
- Error details: 3 spaces indent
- Fix actions: No indent (same level as validation)

### **Line Breaks**
- One blank line after validation result
- No blank line between action and validation
- One blank line before next file operation

---

## Examples by Scenario

### **Scenario 1: Single File Creation**

```markdown
✅ Created: knowledge/expert-systems/prospecting-expert/cold-calling-tactics.md
⚡ Quick Validation: ✓ Pass
```

### **Scenario 2: Multiple Files**

```markdown
✅ Created: templates/emails/prospecting-sequence-1.md
⚡ Quick Validation: ✓ Pass

✅ Created: templates/emails/prospecting-sequence-2.md
⚡ Quick Validation: ✓ Pass

✅ Created: templates/emails/prospecting-sequence-3.md
⚡ Quick Validation: ✓ Pass
```

### **Scenario 3: Validation Failure**

```markdown
✅ Created: assets/blog-posts/ai-orchestration-guide.md
⚡ Quick Validation: ✗ Fail (3 errors)
   - Missing: status
   - Missing: updated
   - Invalid: tags (must be array)
🔧 Fixed errors, re-validated: ✓ Pass
```

### **Scenario 4: Edit with Cross-References**

```markdown
✅ Updated: knowledge/expert-systems/linkedin-expert/strategies/content-strategy.md
⚡ Quick Validation: ✓ Pass
🔗 Cross-Reference Check: ✓ All 4 links valid
```

### **Scenario 5: Edit with Broken Links**

```markdown
✅ Updated: knowledge/methodologies/context-engineering-framework.md
⚡ Quick Validation: ✓ Pass
🔗 Cross-Reference Check: ⚠️ 1 broken link found
   - Broken: link to deleted-file.md
💡 Suggest: Fix broken link or remove reference
```

---

## Special Cases

### **Non-Markdown Files**

```markdown
✅ Created: scripts/custom-script.sh
⚡ Validation: N/A (non-markdown file)
✓ Made executable (chmod +x)
```

### **Deleted Files**

```markdown
✅ Deleted: old-document.md
🔗 Dependency Check: ✓ No incoming links (safe to delete)
```

### **Moved Files**

```markdown
✅ Moved: old/path/file.md → new/path/file.md
⚡ Quick Validation: ✓ Pass
🔗 Updated: 3 references to new location
```

---

## Compliance Requirements

### **MUST Show:**
1. Action taken (Created/Updated/Deleted)
2. File path
3. Validation result (Pass/Fail)
4. If failed: Errors and fixes

### **MUST NOT:**
1. Skip validation display
2. Use inconsistent format
3. Hide validation failures
4. Proceed without fixing errors

### **SHOULD Show (When Applicable):**
1. Cross-reference check results (Tier 2)
2. Bulk operation summaries (5+ files)
3. Suggestions for deeper validation
4. Session statistics

---

## Integration with Logging

Every displayed result should also be logged to `logs/ai-operations.log`:

```
[timestamp] ACTION filepath | VALIDATION: result | NOTES: details
```

Example:
```
[2025-10-10 22:30:15] CREATE knowledge/prospecting/new-tactic.md | VALIDATION: PASS | NOTES: Quick validation completed
```

---

## Enforcement

This format is **mandatory** per `.cursorrules` AGENT BEHAVIOR RULES.

AI must:
1. Run validation after every file operation
2. Display result in this exact format
3. Log result to ai-operations.log
4. Fix errors before proceeding

User can:
1. Verify compliance by checking format
2. Request validation re-run if suspicious
3. Check logs for audit trail
4. Override format if needed (with documentation)

---

## Version History

**v1.1.0 (2025-10-18)**
- Updated to support timestamp format (YYYY-MM-DD HH:MM)
- Backward compatible with date-only format (YYYY-MM-DD)
- Enhanced precision for multiple daily edits

**v1.0.0 (2025-10-10)**
- Initial format definition
- Standard display patterns
- Compliance requirements
- Integration with logging

---

## See Also

- `.cursorrules` - Main OS kernel with enforcement rules
- `.cursorrules-enforcement` - Detailed enforcement policy
- `scripts/quick-validate.sh` - Tier 1 validation script
- `logs/ai-operations.log` - Compliance audit trail

