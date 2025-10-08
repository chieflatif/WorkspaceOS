# Hierarchy of Needs - Decision Tree for Refactor Agent

## Critical Understanding

**The implementing agent MUST understand:**

This refactor is about **completing the vision** and **removing cruft**, not preserving everything that exists. When conflicts arise, there is a clear hierarchy of what takes precedence.

## The Hierarchy (Highest to Lowest Priority)

### 1. NEW IMPLEMENTATION PACKAGE (Highest Authority)
**Location:** `.kiro/specs/context-engineering-os/artifacts/`

**What:** The complete implementation package you're receiving

**Authority:** ABSOLUTE - This is the new standard

**Includes:**
- `.cursorrules-enhanced`
- `context-hierarchy.md`
- `topic-classification.md`
- `prompt-engineering-system.md`
- `refactor-execution-plan.md`
- All guides and scripts

**When conflicts arise:** NEW PACKAGE WINS

**Example:**
- Existing `.cursorrules` says "UYSP Context Check Protocol mandatory"
- New `.cursorrules-enhanced` removes it
- **Decision:** Remove it (new package wins)

---

### 2. UNIVERSAL PATTERNS (Extract & Preserve)
**What:** Patterns that apply to ALL projects, not just UYSP

**Authority:** HIGH - These are valuable and should be preserved

**Includes:**
- JSON frontmatter governance
- Evidence-first working style
- Memory bank structure
- Validation scripts
- Cross-referencing system
- Template system

**When conflicts arise:** Extract universal pattern, remove project-specific wrapper

**Example:**
- UYSP Context Check Protocol (project-specific wrapper)
- Contains: Check active_context.md before responding (universal pattern)
- **Decision:** Extract universal pattern (memory bank system), remove UYSP-specific format

---

### 3. PERSONAL CONTEXT (Latif-Specific, Preserve)
**What:** Latif's preferences, style, and business context

**Authority:** HIGH - This is about Latif, not projects

**Includes:**
- `context/about-latif.md`
- `context/brand-voice.md`
- `context/communication-style.md`
- `context/mcp-server-guide.md`
- Personal preferences
- Business context (Pipeline Rebel, Rebel HQ, Rebel Alliance)

**When conflicts arise:** Personal context wins over project-specific

**Example:**
- UYSP docs say "use formal tone"
- Latif's brand-voice.md says "direct and casual"
- **Decision:** Latif's preference wins (personal context)

---

### 4. HIGH-QUALITY CONTENT (Preserve)
**What:** Well-documented, valuable content regardless of source

**Authority:** MEDIUM-HIGH - Preserve value

**Includes:**
- Best practices documents
- Research notes
- Proven patterns
- Successful examples
- Client learnings (if generalizable)

**When conflicts arise:** Preserve content, update governance

**Example:**
- Email sequence analysis (high quality)
- Lacks frontmatter (governance issue)
- **Decision:** Add frontmatter, preserve content

---

### 5. EXISTING GOVERNANCE (Adopt Good Parts)
**What:** Current governance that doesn't conflict with new package

**Authority:** MEDIUM - Adopt if compatible

**Includes:**
- Frontmatter schema (already good)
- Validation scripts (already good)
- Graph building (already good)
- Documentation governance (mostly good)

**When conflicts arise:** New package wins, but adopt compatible parts

**Example:**
- Existing frontmatter schema is solid
- New package doesn't change it
- **Decision:** Keep existing schema (compatible)

---

### 6. PROJECT-SPECIFIC CONTENT (Move or Archive)
**What:** UYSP-specific, Airtable-specific, client-specific content

**Authority:** LOW - Move to appropriate location or archive

**Includes:**
- UYSP Context Check Protocol
- Airtable CRM filing rules (in critical-always)
- UYSP-specific memory bank entries
- Client-specific patterns (not generalized)

**When conflicts arise:** Move to project-specific location or archive

**Example:**
- Airtable CRM filing rules in critical-always/
- Project-specific, not workspace-level
- **Decision:** Move to development/coding-projects/airtable-crm/docs/

---

### 7. LEGACY CONTENT (Process or Archive)
**What:** Old, unstructured, or outdated content

**Authority:** LOWEST - Extract value, then archive

**Includes:**
- 72+ .txt files in CHATBOT/
- OLD UYSP documentation
- Unprocessed conversation logs
- Outdated documentation

**When conflicts arise:** Extract valuable insights, archive originals

**Example:**
- CHATBOT .txt files contain some learnings
- Mostly raw logs
- **Decision:** Extract learnings to summary doc, archive .txt files

---

## Decision Tree

```
Conflict detected between [A] and [B]

Step 1: Identify hierarchy level of each
  [A] is at level: ___
  [B] is at level: ___

Step 2: Higher level wins
  IF [A] level < [B] level (lower number = higher priority)
    THEN [A] wins
  ELSE [B] wins

Step 3: Apply winning decision
  IF winner is NEW PACKAGE
    → Implement new standard, remove old
  
  IF winner is UNIVERSAL PATTERN
    → Extract pattern, remove project-specific wrapper
  
  IF winner is PERSONAL CONTEXT
    → Preserve Latif's preference, override project-specific
  
  IF winner is HIGH-QUALITY CONTENT
    → Preserve content, update governance
  
  IF winner is EXISTING GOVERNANCE
    → Keep if compatible, otherwise defer to NEW PACKAGE
  
  IF winner is PROJECT-SPECIFIC
    → Move to appropriate project location
  
  IF winner is LEGACY CONTENT
    → Extract value, archive original

Step 4: Document decision
  Log to cursor-workspace/context-engineering/memory-bank/decisions/
  Include: what conflicted, which won, why, what was done
```

## Common Conflict Scenarios

### Scenario 1: UYSP Protocol vs New Package

**Conflict:**
- Existing `.cursorrules`: "UYSP Context Check Protocol (MANDATORY)"
- New `.cursorrules-enhanced`: No UYSP protocol

**Hierarchy:**
- Existing: Level 6 (Project-Specific)
- New: Level 1 (New Package)

**Decision:** NEW PACKAGE WINS
- Remove UYSP Context Check Protocol
- Extract universal pattern (memory bank system)
- Archive UYSP-specific format

---

### Scenario 2: Airtable Rules in Critical-Always

**Conflict:**
- Existing: Airtable CRM filing rules in `critical-always/`
- New package: Critical-always should be universal only

**Hierarchy:**
- Existing: Level 6 (Project-Specific)
- New: Level 1 (New Package)

**Decision:** NEW PACKAGE WINS
- Move Airtable rules to `development/coding-projects/airtable-crm/docs/`
- Update frontmatter (project: "airtable-crm")
- Remove from critical-always/

---

### Scenario 3: Email Tone Guidance

**Conflict:**
- UYSP docs: "Use formal, professional tone"
- Latif's brand-voice.md: "Direct and casual, no fluff"

**Hierarchy:**
- UYSP: Level 6 (Project-Specific)
- Brand voice: Level 3 (Personal Context)

**Decision:** PERSONAL CONTEXT WINS
- Use Latif's brand voice
- Archive UYSP-specific tone guidance
- Extract any universal email patterns

---

### Scenario 4: Frontmatter Schema

**Conflict:**
- Existing: Solid JSON frontmatter schema
- New package: Doesn't specify different schema

**Hierarchy:**
- Existing: Level 5 (Existing Governance)
- New: Level 1 (New Package) - but compatible

**Decision:** KEEP EXISTING (Compatible)
- Existing schema is good
- New package doesn't conflict
- No changes needed

---

### Scenario 5: Legacy .txt Files with Valuable Content

**Conflict:**
- Legacy: 72+ .txt files (unstructured)
- New package: 100% frontmatter compliance required

**Hierarchy:**
- Legacy: Level 7 (Legacy Content)
- New: Level 1 (New Package)

**Decision:** NEW PACKAGE WINS, but preserve value
- Extract valuable insights from .txt files
- Create summary docs with frontmatter
- Archive original .txt files
- Don't just delete - extract value first

---

### Scenario 6: Evidence-First Protocol

**Conflict:**
- Existing: Evidence-first working style (from UYSP)
- New package: Evidence-first in prompt-engineering-system.md

**Hierarchy:**
- Existing: Level 2 (Universal Pattern)
- New: Level 1 (New Package) - but compatible

**Decision:** KEEP BOTH (Compatible)
- Universal pattern extracted from UYSP
- New package formalizes it
- Merge and enhance

---

## Implementation Guidelines

### When Implementing, Always:

1. **Identify hierarchy level** of existing content
2. **Compare to new package** hierarchy level
3. **Apply decision tree** to resolve conflict
4. **Document decision** in memory-bank/decisions/
5. **Preserve value** even when removing structure

### Never:

- ❌ Delete without extracting value
- ❌ Preserve project-specific in universal governance
- ❌ Override personal context with project-specific
- ❌ Ignore new package in favor of existing
- ❌ Make decisions without consulting hierarchy

### Always:

- ✅ New package takes precedence
- ✅ Extract universal patterns from project-specific
- ✅ Preserve Latif's personal context
- ✅ Archive, don't delete
- ✅ Document major decisions

## Validation Checklist

After each decision:

- [ ] Hierarchy level identified correctly
- [ ] Decision tree applied
- [ ] Higher priority won
- [ ] Value preserved (if any)
- [ ] Decision documented
- [ ] No conflicts remain
- [ ] Validation scripts pass

## Success Criteria

**Clean Governance:**
- ✅ No project-specific content in universal governance
- ✅ No UYSP references in critical-always/
- ✅ Personal context preserved
- ✅ Universal patterns extracted

**Preserved Value:**
- ✅ High-quality content kept
- ✅ Valuable insights extracted from legacy
- ✅ Proven patterns documented
- ✅ Nothing valuable lost

**New Package Implemented:**
- ✅ .cursorrules-enhanced deployed
- ✅ Context intelligence documents created
- ✅ Voice dictation working
- ✅ Effort assessment functioning
- ✅ Knowledge base intelligence active

## Quick Reference Card

```
HIERARCHY (Highest to Lowest):
1. NEW PACKAGE → Implement
2. UNIVERSAL PATTERNS → Extract & preserve
3. PERSONAL CONTEXT → Preserve
4. HIGH-QUALITY CONTENT → Preserve & update governance
5. EXISTING GOVERNANCE → Adopt if compatible
6. PROJECT-SPECIFIC → Move or archive
7. LEGACY CONTENT → Extract value, archive

WHEN IN DOUBT:
- New package wins
- Extract universal patterns
- Preserve Latif's preferences
- Archive, don't delete
- Document decisions
```

## For the Implementing Agent

**Your mandate:**
- Complete the vision (new package)
- Extract universal patterns (from UYSP)
- Preserve personal context (Latif-specific)
- Remove project-specific cruft (UYSP in governance)
- Process legacy content (extract value)

**Your authority:**
- New package is absolute
- Hierarchy resolves all conflicts
- Document major decisions
- Validate frequently

**Your goal:**
- Clean, universal, voice-enabled workspace
- No UYSP cruft in governance
- All valuable content preserved
- 100% frontmatter compliance
- Fully operational system

**Remember:**
This is about **completing the vision**, not preserving everything. When in doubt, consult the hierarchy. New package wins.
