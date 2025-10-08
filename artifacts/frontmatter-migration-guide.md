# Frontmatter Migration Guide

## Overview

This guide covers how to add proper JSON frontmatter to the 106 documents currently lacking it, achieving 100% compliance across the workspace.

## Current State

- **Total markdown files:** 132
- **With frontmatter:** 26 (20%)
- **Missing frontmatter:** 106 (80%)
- **Target:** 100% compliance

## Frontmatter Template

```json frontmatter
{
  "schema": "cursor-workspace/context-engineering/critical-always/document-frontmatter.schema.json",
  "title": "Human-readable title",
  "type": "doc|decision|status|readme|log|template",
  "project": "top-level project folder",
  "owner": "Latif Horst",
  "created": "YYYY-MM-DD",
  "updated": "YYYY-MM-DD",
  "status": "draft|in_progress|approved|deprecated|archived",
  "tags": ["kebab-case", "topics"],
  "related": ["relative/path/to/other.md"],
  "externalLinks": [],
  "summary": "1-3 sentences describing the document",
  "canonical": true
}
```

## Automated Approach (Recommended)

Use the batch script for bulk processing:

```bash
# Process entire directory
./artifacts/scripts/add-frontmatter-batch.sh cursor-workspace/context/

# Process from file list
find cursor-workspace -name "*.md" -type f | \
  while read file; do
    if ! head -n 1 "$file" | grep -q "json frontmatter"; then
      echo "$file"
    fi
  done > missing-frontmatter.txt

./artifacts/scripts/add-frontmatter-batch.sh --file-list missing-frontmatter.txt
```

**What the script does:**
- Detects files without frontmatter
- Guesses title from filename
- Guesses project from path
- Extracts first paragraph as summary
- Creates proper frontmatter block
- Creates .backup files for safety

**After running:**
1. Review generated frontmatter for accuracy
2. Update summaries (script uses first paragraph or placeholder)
3. Verify tags are appropriate
4. Ensure related links are meaningful
5. Run validation

## Manual Approach (For Special Cases)

### Step 1: Identify Files Without Frontmatter

```bash
find cursor-workspace -name "*.md" -type f | while read file; do
  if ! head -n 1 "$file" | grep -q "json frontmatter"; then
    echo "$file"
  fi
done
```

### Step 2: Add Frontmatter Block

Open each file and add the JSON frontmatter block at **line 1** (before any content).

### Step 3: Fill in Fields

**title:**
- Human-readable title
- Capitalize properly
- Example: "Email Excellence Best Practices"

**type:**
- `doc` - General documentation
- `decision` - Decision record (ADR)
- `status` - Status update
- `readme` - Project overview
- `log` - Activity log
- `template` - Reusable template

**project:**
- Top-level project folder name
- Examples: `pipeline-rebel`, `rebel-hq`, `cursor-workspace`
- Use `cursor-workspace` for governance/context-engineering docs

**created/updated:**
- Use file creation date if available
- Format: `YYYY-MM-DD`
- Update `updated` on every edit

**status:**
- `draft` - Work in progress, not ready
- `in_progress` - Active development
- `approved` - Finalized and approved
- `deprecated` - Superseded by newer version
- `archived` - Historical reference only

**tags:**
- Lowercase kebab-case
- 2-5 relevant topics
- Examples: `["email", "best-practices"]`, `["gtm", "sales", "methodology"]`

**related:**
- At least one related document (no orphans!)
- Use relative paths from workspace root
- Examples: `["cursor-workspace/context/brand-voice.md"]`
- Link to parent README if exists, otherwise to master-context.md

**summary:**
- 1-3 sentences
- Describe what the document contains
- Be specific and actionable
- Example: "Guidelines for writing effective emails that focus on the recipient, avoid corporate speak, and drive clear next steps."

**canonical:**
- `true` for primary/authoritative documents
- `false` for duplicates or references

### Step 4: Validate

```bash
./scripts/validate-frontmatter.sh
```

Fix any errors before proceeding.

## Priority Order

Process documents in this order for maximum impact:

### 1. Governance Documents (Critical)
- `context-engineering/critical-always/*.md`
- Must be compliant first
- Sets the standard for everything else

### 2. Personal Context (High Priority)
- `context/*.md` (4 files)
- About Latif, brand voice, communication style
- Frequently referenced

### 3. Best Practices (High Priority)
- `best-practices/*.md` (4 files)
- Domain expertise
- Frequently used for content creation

### 4. Active Projects (High Priority)
- Project README files
- Active development documentation
- Currently in use

### 5. Research (Medium Priority)
- `research/*.md` (15 files)
- Knowledge gathering
- Referenced for insights

### 6. Prompts (Medium Priority)
- `prompts/*.md` (4 files)
- AI prompt templates
- Occasionally used

### 7. Examples (Medium Priority)
- Email sequences, content frameworks
- Reference material
- Used for inspiration

### 8. Transcripts (Low Priority)
- Meeting recordings
- Historical reference
- Rarely accessed

### 9. Archive Candidates (Lowest Priority)
- Old documentation
- Superseded content
- Consider archiving instead of adding frontmatter

## Common Patterns

### Context Documents
```json
{
  "type": "doc",
  "project": "cursor-workspace",
  "tags": ["context", "personal"],
  "related": ["cursor-workspace/context-engineering/master-context.md"]
}
```

### Best Practices
```json
{
  "type": "doc",
  "project": "cursor-workspace",
  "tags": ["best-practices", "methodology"],
  "related": ["cursor-workspace/best-practices/README.md"]
}
```

### Project Documentation
```json
{
  "type": "doc",
  "project": "pipeline-rebel",
  "tags": ["gtm", "client-work"],
  "related": ["cursor-workspace/pipeline-rebel/README.md"]
}
```

### Research Notes
```json
{
  "type": "doc",
  "project": "cursor-workspace",
  "tags": ["research", "analysis"],
  "related": ["cursor-workspace/research/README.md"]
}
```

## Validation Checklist

After adding frontmatter to each document:

- [ ] Frontmatter block starts at line 1
- [ ] Valid JSON syntax (no trailing commas, proper quotes)
- [ ] All required fields present
- [ ] Title is human-readable
- [ ] Type is appropriate
- [ ] Project matches directory structure
- [ ] Created/updated dates are valid (YYYY-MM-DD)
- [ ] Status is appropriate
- [ ] Tags are lowercase kebab-case
- [ ] At least one related link exists
- [ ] Summary is descriptive (not placeholder)
- [ ] Canonical is set correctly

## Troubleshooting

### Validation Fails: "Missing frontmatter"
- Ensure frontmatter block starts at line 1
- Check for proper code fence: ` ```json frontmatter `

### Validation Fails: "Invalid JSON"
- Check for trailing commas
- Ensure all strings use double quotes
- Validate JSON syntax with `jq`

### Validation Fails: "Missing key"
- All required fields must be present
- Check spelling of field names

### Orphan Documents Detected
- Add at least one `related` link
- Link to parent README or master-context.md
- Ensure bidirectional links where appropriate

## Batch Processing Strategy

### Week 1: High Priority (30 documents)
- Governance (8 files)
- Context (4 files)
- Best practices (4 files)
- Prompts (4 files)
- Active project READMEs (10 files)

### Week 2: Medium Priority (50 documents)
- Research (15 files)
- Examples (15 files)
- Project documentation (20 files)

### Week 3: Low Priority (26 documents)
- Transcripts (8 files)
- Legacy documentation (18 files)

## Success Metrics

Track progress daily:

```bash
# Check compliance rate
total=$(find cursor-workspace -name "*.md" -type f | wc -l)
compliant=$(grep -r "json frontmatter" cursor-workspace --include="*.md" | wc -l)
compliance=$((compliant * 100 / total))
echo "Compliance: $compliance% ($compliant / $total)"
```

**Target:** 100% compliance by end of Phase 2

## Tips

1. **Use the script** - Automated approach is faster and more consistent
2. **Review summaries** - Script-generated summaries need human review
3. **Validate frequently** - Catch errors early
4. **Commit often** - Git is your safety net
5. **Fix orphans immediately** - Don't let them accumulate
6. **Update related links** - Make them bidirectional when possible
7. **Be consistent** - Use same patterns for similar documents
