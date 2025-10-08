# Refactor Execution Plan - Complete the Workspace Vision

This is the master execution plan for refactoring the Cursor Workspace from its UYSP-specific origins into a clean, universal, voice-enabled knowledge management system.

## Mission Overview

**What We're Doing:**
- Extracting universal patterns from UYSP-specific implementation
- Removing project-specific cruft that leaked into workspace governance
- Adding voice dictation + effort assessment layers
- Completing the original workspace vision that was never finished

**What We're NOT Doing:**
- Rebuilding from scratch (preserve what works)
- Losing valuable content (archive, don't delete)
- Breaking existing workflows (progressive enhancement)

## Phase 0: Immediate Operational (Days 1-2)

**Goal:** Get the system working with new behaviors TODAY

### Task 0.1: Deploy Enhanced .cursorrules ✅

**What:**
- Replace root `.cursorrules` with `.cursorrules-enhanced`
- Keep workspace-level `.cursorrules` for now (will merge later)

**Actions:**
```bash
# Backup existing
cp .cursorrules .cursorrules-backup-$(date +%Y%m%d)

# Deploy enhanced version
cp artifacts/.cursorrules-enhanced .cursorrules

# Test
# Ask a question and verify:
# - Voice dictation correction happens silently
# - Effort assessment works (quick vs significant)
# - Knowledge base search works for high-relevance topics
```

**Validation:**
- ✅ Voice dictation errors corrected invisibly
- ✅ Quick tasks execute immediately
- ✅ Significant tasks ask 2-3 clarifying questions
- ✅ High-relevance topics search workspace first

**Requirements:** 2, 5, 13

---

### Task 0.2: Create Essential Context Documents ✅

**What:**
- Add the 3 missing context intelligence documents

**Actions:**
```bash
# Create context directory if needed
mkdir -p cursor-workspace/context-engineering/context-intelligence/

# Copy documents
cp artifacts/context-hierarchy.md cursor-workspace/context-engineering/context-intelligence/
cp artifacts/topic-classification.md cursor-workspace/context-engineering/context-intelligence/
cp artifacts/prompt-engineering-system.md cursor-workspace/context-engineering/methodologies/

# Add proper frontmatter to each (use document template)
```

**Frontmatter Template:**
```json
{
  "schema": "cursor-workspace/context-engineering/critical-always/document-frontmatter.schema.json",
  "title": "[Document Title]",
  "type": "doc",
  "project": "cursor-workspace",
  "owner": "Latif Horst",
  "created": "2025-01-12",
  "updated": "2025-01-12",
  "status": "approved",
  "tags": ["context-engineering", "governance"],
  "related": ["cursor-workspace/context-engineering/master-context.md"],
  "externalLinks": [],
  "summary": "[One-paragraph summary]",
  "canonical": true
}
```

**Validation:**
- ✅ All 3 documents created with proper frontmatter
- ✅ Linked to master-context.md
- ✅ Validation scripts pass

**Requirements:** 2, 6, 13

---

### Task 0.3: Clean Up System Files ✅

**What:**
- Remove 8 .DS_Store files
- Clean up loose files in root (NormalizeLead.js, twoSum.js, etc.)

**Actions:**
```bash
# Remove system files
find . -name ".DS_Store" -type f -delete

# Move loose files to appropriate locations or archive
mkdir -p cursor-workspace/.archive/loose-files-$(date +%Y%m%d)
mv NormalizeLead.js cursor-workspace/.archive/loose-files-*/
mv twoSum.js cursor-workspace/.archive/loose-files-*/
# ... repeat for other loose files
```

**Validation:**
- ✅ No .DS_Store files remain
- ✅ Root directory clean
- ✅ Loose files archived with date stamp

**Requirements:** 1, 4

---

### Task 0.4: Test Operational Readiness ✅

**What:**
- Test all new behaviors with real tasks

**Test Cases:**
1. **Voice Dictation Test:**
   - Dictate a prompt with obvious errors
   - Verify silent correction and invisible optimization
   - Confirm execution without showing corrections

2. **Effort Assessment Test:**
   - Quick task: "Fix typo in email template" → Should execute immediately
   - Significant task: "Create new GTM framework document" → Should ask 2-3 questions

3. **Knowledge Base Intelligence Test:**
   - High-relevance: "How should I write a LinkedIn post?" → Should search workspace
   - Low-relevance: "What's the syntax for Python list comprehension?" → Should use general knowledge

4. **Context Loading Test:**
   - Email writing task → Should load communication-style.md, email-excellence.md, brand-voice.md
   - Development task → Should load development/ folder, skip email best practices

**Validation:**
- ✅ All 4 test cases pass
- ✅ System feels seamless and intelligent
- ✅ No errors or unexpected behaviors

**Requirements:** 2, 5, 13

---

## Phase 1: UYSP Extraction & Cleanup (Days 3-5)

**Goal:** Remove UYSP-specific cruft and complete governance compliance

### Task 1.1: Extract UYSP-Specific Content ✅

**What:**
- Remove UYSP Context Check Protocol from root `.cursorrules`
- Move Airtable CRM filing rules to project-specific location
- Archive UYSP-specific memory bank entries

**Actions:**

**1. UYSP Context Check Protocol:**
```bash
# Already removed in .cursorrules-enhanced
# Verify it's gone:
grep -n "UYSP" .cursorrules
# Should return nothing

# If UYSP is still referenced anywhere in governance:
grep -r "UYSP" cursor-workspace/context-engineering/critical-always/
# Move any UYSP-specific docs to:
mkdir -p cursor-workspace/.archive/uysp-specific-$(date +%Y%m%d)
```

**2. Airtable CRM Filing Rules:**
```bash
# Move from critical-always to project-specific
mv cursor-workspace/context-engineering/critical-always/airtable-crm-filing-rules.md \
   cursor-workspace/development/coding-projects/airtable-crm/docs/

# Update frontmatter:
# - project: "airtable-crm" (not "cursor-workspace")
# - related: link to airtable project README
```

**3. UYSP Memory Bank Entries:**
```bash
# Search for UYSP-specific memories
grep -r "UYSP" cursor-workspace/context-engineering/memory-bank/

# Archive any found:
mkdir -p cursor-workspace/context-engineering/memory-bank/archive/uysp-$(date +%Y%m%d)
# Move UYSP-specific entries there
```

**Validation:**
- ✅ No UYSP references in root governance
- ✅ Airtable rules moved to project-specific location
- ✅ UYSP memories archived
- ✅ Validation scripts still pass

**Requirements:** 1, 4, 10

---

### Task 1.2: Fix Governance Documents Frontmatter ✅

**What:**
- Add proper frontmatter to governance docs that lack it
- Specifically: communication-rules.md, airtable-crm-filing-rules.md (if not moved)

**Actions:**
```bash
# List governance docs without frontmatter
cd cursor-workspace/context-engineering/critical-always/
for file in *.md; do
  if ! head -n 1 "$file" | grep -q "json frontmatter"; then
    echo "Missing frontmatter: $file"
  fi
done

# For each file missing frontmatter:
# 1. Add JSON frontmatter block at line 1
# 2. Use document template from artifacts
# 3. Fill in appropriate values
# 4. Ensure at least one 'related' link
```

**Template to Use:**
```json frontmatter
{
  "schema": "cursor-workspace/context-engineering/critical-always/document-frontmatter.schema.json",
  "title": "[Document Title]",
  "type": "doc",
  "project": "cursor-workspace",
  "owner": "Latif Horst",
  "created": "2025-01-12",
  "updated": "2025-01-12",
  "status": "approved",
  "tags": ["governance", "critical-always"],
  "related": ["cursor-workspace/context-engineering/critical-always/documentation-governance.md"],
  "externalLinks": [],
  "summary": "[One-paragraph summary of the document]",
  "canonical": true
}
```

**Validation:**
```bash
# Run validation
./scripts/validate-frontmatter.sh

# Should pass with zero errors
```

**Requirements:** 1, 4

---

### Task 1.3: Add Frontmatter to High-Priority Documents ✅

**What:**
- Add frontmatter to context/, best-practices/, prompts/, research/ documents

**Priority Order:**
1. `context/` (4 files) - Personal context
2. `best-practices/` (4 files) - Domain expertise
3. `prompts/` (4 files) - AI prompts
4. `research/` (15 files) - Knowledge gathering

**Actions:**
```bash
# Use the batch script (see scripts section)
./artifacts/scripts/add-frontmatter-batch.sh cursor-workspace/context/
./artifacts/scripts/add-frontmatter-batch.sh cursor-workspace/best-practices/
./artifacts/scripts/add-frontmatter-batch.sh cursor-workspace/prompts/
./artifacts/scripts/add-frontmatter-batch.sh cursor-workspace/research/
```

**Manual Steps for Each File:**
1. Open file
2. Add JSON frontmatter block at line 1
3. Fill in fields:
   - title: Human-readable title
   - type: Usually "doc"
   - project: Appropriate project folder
   - created/updated: Use file timestamps or estimate
   - status: "approved" for established docs, "in_progress" for drafts
   - tags: Relevant topics
   - related: At least one related document
   - summary: 1-3 sentence summary
4. Save and validate

**Validation:**
```bash
# After each directory
./scripts/validate-frontmatter.sh

# Check progress
find cursor-workspace -name "*.md" -type f | wc -l  # Total
grep -r "json frontmatter" cursor-workspace --include="*.md" | wc -l  # With frontmatter
```

**Requirements:** 1, 4

---

### Task 1.4: Validate and Build Graph ✅

**What:**
- Run validation scripts
- Build document graph
- Fix any orphans or broken links

**Actions:**
```bash
# Run frontmatter validation
./scripts/validate-frontmatter.sh

# If errors, fix them before proceeding

# Build document graph
./scripts/build-doc-graph.sh

# Check for orphans
# Script will report orphan count

# For each orphan:
# 1. Add at least one 'related' link to a relevant document
# 2. Update the related document to link back (bidirectional)
# 3. Rebuild graph
```

**Orphan Resolution Strategy:**
- Context docs → Link to master-context.md
- Best practices → Link to best-practices/README.md
- Research → Link to related project or knowledge-base
- Project docs → Link to project README
- Templates → Link to documentation-governance.md

**Validation:**
```bash
# Final validation
./scripts/validate-frontmatter.sh
./scripts/build-doc-graph.sh

# Should report:
# - Zero validation errors
# - Zero orphan documents
# - Graph built successfully
```

**Requirements:** 1, 4, 8

---

## Phase 2: Legacy Content Processing (Days 6-8)

**Goal:** Process 72+ legacy .txt files and complete frontmatter compliance

### Task 2.1: Process Legacy Client Work (UYSP) ✅

**What:**
- Process 72+ .txt files in `pipeline-rebel/clients/Ian Koniak/CHATBOT/`
- Extract valuable patterns and insights
- Summarize into governed markdown documents
- Archive original .txt files

**Actions:**
```bash
# Use the legacy processing script
./artifacts/scripts/process-legacy-txt.sh \
  cursor-workspace/pipeline-rebel/clients/Ian\ Koniak/CHATBOT/

# Script will:
# 1. Scan all .txt files
# 2. Identify valuable content
# 3. Create summary markdown documents
# 4. Add proper frontmatter
# 5. Archive original .txt files
```

**Manual Review Process:**
1. **Scan .txt files** - Identify themes and patterns
2. **Create summary documents:**
   - `uysp-learnings-summary.md` - Key learnings from UYSP project
   - `uysp-pattern-library.md` - Reusable patterns extracted
   - `uysp-client-insights.md` - Client-specific insights
3. **Add frontmatter** to each summary document
4. **Archive originals:**
   ```bash
   mkdir -p cursor-workspace/.archive/uysp-chatbot-logs-$(date +%Y%m%d)
   mv cursor-workspace/pipeline-rebel/clients/Ian\ Koniak/CHATBOT/*.txt \
      cursor-workspace/.archive/uysp-chatbot-logs-*/
   ```

**Validation:**
- ✅ All .txt files processed or archived
- ✅ Summary documents created with frontmatter
- ✅ Valuable content preserved
- ✅ Original files archived with date stamp

**Requirements:** 1, 5

---

### Task 2.2: Process OLD UYSP Documentation ✅

**What:**
- Review `OLD UYSP Lead Qualification Agent/` directory
- Extract unique insights not in current version
- Archive entire OLD directory

**Actions:**
```bash
# Review for unique content
cd cursor-workspace/pipeline-rebel/clients/Ian\ Koniak/OLD\ UYSP\ Lead\ Qualification\ Agent/

# Check Learnings/ and Pattern Libraries/ directories
# Extract any content not already documented

# Create summary if valuable content found
# Otherwise, archive entire directory

mkdir -p cursor-workspace/.archive/old-uysp-$(date +%Y%m%d)
mv cursor-workspace/pipeline-rebel/clients/Ian\ Koniak/OLD\ UYSP\ Lead\ Qualification\ Agent/ \
   cursor-workspace/.archive/old-uysp-*/
```

**Validation:**
- ✅ OLD directory reviewed
- ✅ Unique content extracted (if any)
- ✅ Entire OLD directory archived

**Requirements:** 1, 5

---

### Task 2.3: Flatten Deep Nesting ✅

**What:**
- Restructure `pipeline-rebel/clients/` to maximum 3 levels deep
- Move valuable content up
- Archive deep nested legacy

**Current Structure (6+ levels):**
```
pipeline-rebel/clients/Ian Koniak/CHATBOT/Learnings/Pattern Libraries/...
```

**Target Structure (3 levels max):**
```
pipeline-rebel/clients/ian-koniak/
├── README.md (client overview)
├── learnings/ (extracted insights)
├── patterns/ (reusable patterns)
└── proposals/ (client proposals)
```

**Actions:**
```bash
# For each client directory:
# 1. Create clean 3-level structure
# 2. Move valuable content to appropriate level
# 3. Archive deep nested legacy

# Example:
mkdir -p cursor-workspace/pipeline-rebel/clients/ian-koniak/{learnings,patterns,proposals}

# Move content up
# Archive deep nesting
mkdir -p cursor-workspace/.archive/deep-nesting-$(date +%Y%m%d)
```

**Validation:**
- ✅ No directories deeper than 3 levels
- ✅ Valuable content preserved
- ✅ Deep nesting archived
- ✅ Client folders have README.md

**Requirements:** 1, 10

---

### Task 2.4: Add Frontmatter to Remaining Documents ✅

**What:**
- Add frontmatter to remaining 80+ markdown files
- Prioritize by usage frequency

**Priority Order:**
1. Project README files
2. Active project documentation
3. Transcripts (if keeping)
4. Examples and templates
5. Archive candidates

**Actions:**
```bash
# Find all markdown files without frontmatter
find cursor-workspace -name "*.md" -type f | while read file; do
  if ! head -n 1 "$file" | grep -q "json frontmatter"; then
    echo "$file"
  fi
done > missing-frontmatter.txt

# Process in batches
./artifacts/scripts/add-frontmatter-batch.sh --file-list missing-frontmatter.txt
```

**Validation:**
```bash
# Check compliance rate
total=$(find cursor-workspace -name "*.md" -type f | wc -l)
compliant=$(grep -r "json frontmatter" cursor-workspace --include="*.md" | wc -l)
echo "Compliance: $compliant / $total"

# Target: 100% compliance
```

**Requirements:** 1, 4

---

## Phase 3: Intelligence Layer (Days 9-12)

**Goal:** Make the system smart about context loading and suggestions

### Task 3.1: Implement Context Intelligence ✅

**What:**
- Deploy context-hierarchy.md and topic-classification.md
- Integrate with .cursorrules-enhanced (already done)
- Test context loading for various task types

**Actions:**
```bash
# Documents already created in Phase 0
# Now test integration

# Test cases:
# 1. Email writing → Should load communication-style, email-excellence, brand-voice
# 2. LinkedIn content → Should load brand-voice, best-practices, project context
# 3. Development → Should load development/, skip email best practices
# 4. General question → Should use general knowledge, skip workspace
```

**Validation:**
- ✅ Context loading works correctly for each task type
- ✅ High-relevance topics search workspace first
- ✅ Low-relevance topics use general knowledge
- ✅ Context hierarchy resolves conflicts correctly

**Requirements:** 2, 13

---

### Task 3.2: Enhance Document Graph with Relationships ✅

**What:**
- Add relationship types to frontmatter
- Update graph builder to parse relationships

**New Frontmatter Fields:**
```json
{
  "relationships": {
    "prerequisite": ["path/to/doc.md"],
    "complements": ["path/to/doc.md"],
    "supersedes": ["path/to/doc.md"]
  },
  "applies-to": ["project-name", "use-case"],
  "requires": ["tool", "knowledge"]
}
```

**Actions:**
1. Update `document-frontmatter.schema.json` to include new fields
2. Update `build-doc-graph.sh` to parse relationship types
3. Add relationships to key documents
4. Rebuild graph

**Validation:**
- ✅ Schema updated
- ✅ Graph builder parses relationships
- ✅ Graph visualization shows relationship types
- ✅ No validation errors

**Requirements:** 2, 3, 10

---

### Task 3.3: Implement Document Chunking for Large Files ✅

**What:**
- Add table of contents requirement for large documents (>1000 lines)
- Create executive summary requirement for expert systems
- Implement smart loading (summary first, then sections)

**Actions:**
1. **Identify large documents:**
   ```bash
   find cursor-workspace -name "*.md" -type f -exec wc -l {} \; | \
     awk '$1 > 1000 {print $2, $1}' | sort -k2 -nr
   ```

2. **For each large document:**
   - Add table of contents at top (after frontmatter)
   - Add executive summary section
   - Use markdown headers for sections
   - Update frontmatter with `large-document: true`

3. **Update .cursorrules-enhanced:**
   - Add smart loading logic for large documents
   - Load summary first, then full content if needed

**Validation:**
- ✅ All large documents have TOC and summary
- ✅ Smart loading works (summary first)
- ✅ Full content loads when needed

**Requirements:** 2, 13

---

## Phase 4: Automation & Polish (Days 13-16)

**Goal:** Add automation and optimize based on usage

### Task 4.1: Create Workflow Automation Scripts ✅

**What:**
- Create helper scripts for common tasks

**Scripts to Create:**

**1. new-document.sh:**
```bash
#!/bin/bash
# Interactive document creation with proper frontmatter
# Prompts for: title, type, project, tags, summary
# Generates document with frontmatter
# Validates before saving
```

**2. validate-and-update.sh:**
```bash
#!/bin/bash
# Run frontmatter validation
# Build document graph
# Report any issues
# Suggest fixes
```

**3. search-docs.sh:**
```bash
#!/bin/bash
# Search by frontmatter fields (title, tags, summary)
# Search by content
# Return ranked results
```

**Actions:**
```bash
# Create scripts in cursor-workspace/scripts/
# Make executable
chmod +x cursor-workspace/scripts/*.sh

# Test each script
./cursor-workspace/scripts/new-document.sh
./cursor-workspace/scripts/validate-and-update.sh
./cursor-workspace/scripts/search-docs.sh "email writing"
```

**Validation:**
- ✅ All scripts created and executable
- ✅ Scripts work as expected
- ✅ Documentation added for each script

**Requirements:** 1, 4, 5, 8, 10, 16

---

### Task 4.2: Optimize Based on Usage ✅

**What:**
- Review actual usage patterns over first 2 weeks
- Identify friction points
- Refine .cursorrules based on real behavior
- Update documentation with learnings

**Actions:**
1. **Review memory-bank/progress.md** - What tasks were common?
2. **Identify patterns:**
   - Which contexts loaded most frequently?
   - Which topics searched most often?
   - What effort assessments were accurate?
   - Any false positives/negatives in topic classification?
3. **Refine systems:**
   - Update topic-classification.md with new patterns
   - Adjust context-hierarchy.md based on usage
   - Fine-tune effort assessment thresholds
   - Update .cursorrules-enhanced if needed
4. **Document learnings:**
   - Add to memory-bank/learnings/
   - Update learned-patterns.md
   - Create decision records for major changes

**Validation:**
- ✅ Usage patterns reviewed
- ✅ Friction points identified and addressed
- ✅ Systems refined based on real usage
- ✅ Learnings documented

**Requirements:** All

---

## Success Criteria

### Phase 0 Complete (Day 2)
- ✅ Enhanced .cursorrules deployed and working
- ✅ AI asks clarifying questions for big lifts
- ✅ AI searches knowledge base for relevant topics
- ✅ AI handles voice dictation errors invisibly
- ✅ You can create content using the system

### Phase 1 Complete (Day 5)
- ✅ UYSP-specific content extracted and archived
- ✅ Governance documents have proper frontmatter
- ✅ High-priority documents (context, best-practices, prompts, research) have frontmatter
- ✅ Document graph has zero orphans
- ✅ Validation scripts pass cleanly

### Phase 2 Complete (Day 8)
- ✅ All 72+ legacy .txt files processed or archived
- ✅ Deep nesting flattened (max 3 levels)
- ✅ 100% frontmatter compliance across all documents
- ✅ Structure simplified and clean

### Phase 3 Complete (Day 12)
- ✅ Context intelligence working (hierarchy + classification)
- ✅ AI automatically suggests relevant contexts for tasks
- ✅ Large documents load intelligently (summary first)
- ✅ Knowledge graph enhanced with relationships

### Phase 4 Complete (Day 16)
- ✅ All workflow scripts created and working
- ✅ System optimized based on actual usage
- ✅ Documentation complete and accurate
- ✅ Workspace fully operational and intelligent

---

## Implementation Notes

### For the Cursor AI Agent

**Approach:**
1. **Assess first** - Review what exists before making changes
2. **Preserve value** - Keep all high-quality content
3. **Be aggressive** - Don't be precious about UYSP legacy content
4. **Test frequently** - Validate after each major change
5. **Document decisions** - Use decision records for major choices

**Decision Points:**
- **UYSP content** - Extract universal patterns, archive project-specific
- **Legacy .txt files** - Summarize valuable content, archive the rest
- **Deep nesting** - Flatten to max 3 levels, move content up
- **Duplicate structures** - Consolidate, keep better organized version
- **Empty directories** - Use them or remove them

**Validation Checkpoints:**
- After Phase 0: Test AI behavior with real tasks
- After Phase 1: Run validation scripts, verify zero orphans
- After Phase 2: Verify all legacy content processed
- After Phase 3: Test context suggestions with various tasks
- After Phase 4: Verify all automation working

### Progressive Enhancement

Each phase builds on the previous without breaking what works:
- Phase 0: Core behavior (use immediately)
- Phase 1: UYSP extraction + governance completion
- Phase 2: Legacy cleanup (no debt)
- Phase 3: Intelligence (smart suggestions)
- Phase 4: Automation (streamlined workflows)

### Risk Mitigation

- **Backup before refactor** - Commit current state to git
- **Test after each phase** - Verify nothing broken
- **Keep decision log** - Document major choices in memory-bank/decisions/
- **Rollback plan** - Git history allows reverting if needed

---

## Quick Reference

**Key Files:**
- `.cursorrules-enhanced` - Main system governance
- `context-hierarchy.md` - Context loading logic
- `topic-classification.md` - Knowledge base search logic
- `prompt-engineering-system.md` - Anti-hallucination framework

**Key Scripts:**
- `validate-frontmatter.sh` - Validate all frontmatter
- `build-doc-graph.sh` - Build document graph
- `add-frontmatter-batch.sh` - Batch add frontmatter
- `process-legacy-txt.sh` - Process legacy text files

**Key Directories:**
- `context-engineering/critical-always/` - Non-negotiable governance
- `context-engineering/memory-bank/` - Persistent memory system
- `context-engineering/knowledge-base/` - Accumulated wisdom
- `.archive/` - Archived legacy content

**Validation Commands:**
```bash
# Validate frontmatter
./scripts/validate-frontmatter.sh

# Build graph
./scripts/build-doc-graph.sh

# Check compliance
find cursor-workspace -name "*.md" | wc -l  # Total
grep -r "json frontmatter" cursor-workspace --include="*.md" | wc -l  # Compliant
```

---

Let's complete the workspace vision you always wanted! 🚀
