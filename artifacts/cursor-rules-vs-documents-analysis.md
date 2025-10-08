# Cursor Rules vs Document-Based Context Engineering

## The Question

Should we use:
1. **Cursor's built-in rules system** (Settings → Cursor Rules, Project Rules)
2. **Document-based context engineering** (folders + markdown files)
3. **Both** (hybrid approach)

## Current Cursor Workspace Approach

**What you're doing now:**
- Document-based context engineering (folders + markdown)
- Root `.cursorrules` file (but not using Settings → Cursor Rules)
- Intentionally chose documents over built-in rules

**Why you chose this:**
- More flexible and portable
- Version controlled with git
- Can be complex and hierarchical
- Searchable and cross-referenced
- Not locked into Cursor's system

## Cursor's Built-In Rules System (2025 Update)

### Global Rules (Settings → Cursor Rules)
**Location:** `~/.cursor/rules` (global across all projects)

**Capabilities:**
- Applied to ALL projects
- Simple text format
- Limited to ~2000 characters typically
- No frontmatter or structure
- Not version controlled by default

**Use cases:**
- Personal preferences (communication style)
- Universal behaviors (always ask before deleting)
- Cross-project standards

### Project Rules (Project Settings → Rules)
**Location:** `.cursor/rules` in project root

**Capabilities:**
- Applied to THIS project only
- Simple text format
- Limited length
- Can override global rules
- Version controlled with project

**Use cases:**
- Project-specific conventions
- Tech stack preferences
- Team standards

### .cursorrules File (Root)
**Location:** `.cursorrules` in project root

**Capabilities:**
- Applied to THIS project
- No length limit
- Full markdown support
- Version controlled
- Can be complex and structured

**Use cases:**
- Comprehensive project governance
- Complex workflows
- Detailed protocols

## Comparison Matrix

| Feature | Global Rules | Project Rules | .cursorrules | Document-Based |
|---------|-------------|---------------|--------------|----------------|
| **Scope** | All projects | One project | One project | One project |
| **Length** | ~2000 chars | ~2000 chars | Unlimited | Unlimited |
| **Format** | Plain text | Plain text | Markdown | Markdown + frontmatter |
| **Structure** | Flat | Flat | Flat | Hierarchical |
| **Version Control** | Manual | Yes | Yes | Yes |
| **Searchable** | No | No | Limited | Yes (full-text) |
| **Cross-Referenced** | No | No | No | Yes (frontmatter links) |
| **Portable** | No | Yes | Yes | Yes |
| **Validated** | No | No | No | Yes (scripts) |
| **Graph-Based** | No | No | No | Yes (doc graph) |
| **Context Loading** | Always | Always | Always | Selective |
| **Memory Bank** | No | No | No | Yes |
| **Evolution Tracking** | No | No | No | Yes |

## Pros & Cons

### Global Rules (Settings → Cursor Rules)

**Pros:**
- ✅ Applied across all projects automatically
- ✅ Good for personal preferences
- ✅ Simple to set up
- ✅ Always active

**Cons:**
- ❌ Limited length (~2000 chars)
- ❌ Not version controlled by default
- ❌ Can't be complex or hierarchical
- ❌ No cross-referencing
- ❌ Not searchable
- ❌ Can't be validated
- ❌ Flat structure only

**Best For:**
- Personal communication style
- Universal preferences
- Simple cross-project standards

### Project Rules (.cursor/rules)

**Pros:**
- ✅ Project-specific
- ✅ Version controlled
- ✅ Can override global rules
- ✅ Simple to set up

**Cons:**
- ❌ Limited length (~2000 chars)
- ❌ Flat structure only
- ❌ No cross-referencing
- ❌ Not searchable
- ❌ Can't be validated
- ❌ No hierarchy

**Best For:**
- Project-specific conventions
- Tech stack preferences
- Simple team standards

### .cursorrules File

**Pros:**
- ✅ Unlimited length
- ✅ Full markdown support
- ✅ Version controlled
- ✅ Can be complex
- ✅ Project-specific

**Cons:**
- ❌ Still flat structure (one file)
- ❌ No cross-referencing
- ❌ Limited searchability
- ❌ No validation
- ❌ No graph relationships
- ❌ Always loaded (can't be selective)

**Best For:**
- Comprehensive project governance
- Complex workflows
- Detailed protocols
- Single-file system prompt

### Document-Based Context Engineering

**Pros:**
- ✅ Unlimited complexity
- ✅ Hierarchical structure
- ✅ Cross-referenced (frontmatter)
- ✅ Fully searchable
- ✅ Validated (scripts)
- ✅ Graph-based relationships
- ✅ Selective context loading
- ✅ Memory bank system
- ✅ Evolution tracking
- ✅ Version controlled
- ✅ Portable

**Cons:**
- ❌ More complex to set up
- ❌ Requires discipline to maintain
- ❌ Needs validation scripts
- ❌ Not automatically loaded (must reference)
- ❌ Steeper learning curve

**Best For:**
- Sophisticated knowledge management
- Multi-project workspaces
- Evolving systems
- Complex governance
- Learning and adaptation

## Recommended Hybrid Approach

### Use Global Rules For:
**Personal preferences that apply everywhere:**
```
# Global Cursor Rules (~/.cursor/rules)

## Communication Style
- Direct and clear, no fluff
- Focus on possibilities, not problems
- Person-centric communication

## Universal Behaviors
- Always ask before deleting files
- Prefer evidence-first approach
- Include confidence assessments

## Voice Dictation
- Silently correct transcription errors
- Invisibly optimize prompts
- Never show corrections to user
```

**Length:** ~500 characters
**Purpose:** Universal personal preferences

### Use .cursorrules For:
**Project-level system prompt:**
```markdown
# Cursor Workspace - Universal Knowledge Management System

[Full .cursorrules-enhanced content]

## Integration with Document-Based Context
- This file provides the SYSTEM PROMPT
- Detailed context lives in cursor-workspace/context-engineering/
- Load specific contexts based on task type (see context-hierarchy.md)
- Validate against governance docs in critical-always/
```

**Length:** Unlimited (current: ~370 lines)
**Purpose:** Comprehensive project governance + integration with documents

### Use Document-Based For:
**Everything else:**
- Detailed governance (critical-always/)
- Personal context (context/)
- Best practices (best-practices/)
- Memory bank (memory-bank/)
- Knowledge base (knowledge-base/)
- Project documentation
- Research and insights
- Templates and patterns

**Purpose:** Sophisticated, evolving knowledge management

## Decision Tree

```
Is it a personal preference that applies to ALL projects?
  YES → Global Rules
  NO → Continue

Is it a simple project-level rule (<2000 chars)?
  YES → Could use Project Rules, but .cursorrules is better
  NO → Continue

Is it the main system prompt for the project?
  YES → .cursorrules
  NO → Continue

Is it detailed, hierarchical, or needs cross-referencing?
  YES → Document-Based
  NO → .cursorrules

Does it need to evolve and be validated?
  YES → Document-Based
  NO → .cursorrules
```

## Recommended Architecture for Cursor Workspace

### Layer 1: Global Rules (Personal Preferences)
**File:** `~/.cursor/rules`
**Content:** ~500 chars of universal personal preferences
**Purpose:** Apply Latif's style across ALL projects

### Layer 2: Project System Prompt (.cursorrules)
**File:** `.cursorrules`
**Content:** Full `.cursorrules-enhanced` (~370 lines)
**Purpose:** 
- Voice dictation protocol
- Effort assessment
- Knowledge base intelligence
- Integration with document-based system
- MCP tool protocols
- Jarvis handoff

### Layer 3: Document-Based Context Engineering
**Location:** `cursor-workspace/context-engineering/`
**Content:** Hierarchical, cross-referenced, validated documents
**Purpose:**
- Detailed governance
- Personal context
- Best practices
- Memory bank
- Knowledge base
- Evolution tracking

### Integration Flow

```
User asks question
  ↓
Global Rules applied (personal style)
  ↓
.cursorrules applied (system prompt)
  ↓
.cursorrules determines which documents to load
  ↓
Document-based context loaded selectively
  ↓
AI responds with integrated context
```

## Implementation for Cursor Workspace Refactor

### Step 1: Create Global Rules (Optional)
```bash
# Create global rules file
mkdir -p ~/.cursor
cat > ~/.cursor/rules << 'EOF'
# Latif's Universal Preferences

## Communication
- Direct and clear, no fluff
- Focus on possibilities, not problems
- Person-centric (avoid "I" statements in client emails)

## Voice Dictation
- Silently correct transcription errors
- Invisibly optimize prompts
- Never show corrections

## Evidence-First
- Always cite sources
- Include confidence scores
- Validate before claiming success
EOF
```

### Step 2: Deploy .cursorrules-enhanced
```bash
# Already in package
cp artifacts/.cursorrules-enhanced .cursorrules
```

### Step 3: Keep Document-Based System
```bash
# Already exists
cursor-workspace/context-engineering/
```

### Step 4: Update .cursorrules to Reference Documents
Add to `.cursorrules-enhanced`:

```markdown
## 📚 DOCUMENT-BASED CONTEXT INTEGRATION

This .cursorrules file is the SYSTEM PROMPT. Detailed context lives in documents.

### Context Loading Strategy
- See `cursor-workspace/context-engineering/context-intelligence/context-hierarchy.md`
- Load contexts selectively based on task type
- Validate against `cursor-workspace/context-engineering/critical-always/`

### Memory Bank Integration
- Check `cursor-workspace/context-engineering/memory-bank/active_context.md` for current state
- Log progress to `cursor-workspace/context-engineering/memory-bank/progress.md`

### Knowledge Base Search
- See `cursor-workspace/context-engineering/context-intelligence/topic-classification.md`
- High-relevance topics → search workspace first
- Low-relevance topics → use general knowledge
```

## Why This Hybrid Approach Wins

### Global Rules: Personal Preferences
- ✅ Applied everywhere automatically
- ✅ Simple and portable
- ✅ Latif's style across all projects

### .cursorrules: System Prompt
- ✅ Comprehensive project governance
- ✅ Voice dictation + effort assessment
- ✅ Integration point for documents
- ✅ Always loaded, always active

### Documents: Sophisticated Knowledge Management
- ✅ Hierarchical and cross-referenced
- ✅ Validated and graph-based
- ✅ Selective loading (performance)
- ✅ Evolves and learns
- ✅ Memory bank system

## Comparison to Kiro

**Kiro's Approach:**
- Uses `.kiro/steering/*.md` for context
- Similar to document-based approach
- Frontmatter for conditional loading
- Manual inclusion via `#` context keys

**Cursor's Approach (Current):**
- Uses `.cursorrules` for system prompt
- Document-based for detailed context
- Selective loading via AI decision

**Similarities:**
- Both use markdown documents
- Both use frontmatter
- Both support hierarchical structure
- Both version controlled

**Differences:**
- Kiro: Steering files with conditional loading
- Cursor: .cursorrules + selective document loading
- Kiro: Manual context keys (`#`)
- Cursor: AI-driven context selection

**Recommendation:**
- Hybrid approach works in both Kiro and Cursor
- Portable between environments
- Adjust loading mechanism per IDE

## Final Recommendation

**For Cursor Workspace Refactor:**

1. **Create Global Rules** (optional, ~500 chars)
   - Personal preferences
   - Universal behaviors
   - Voice dictation basics

2. **Deploy .cursorrules-enhanced** (required, ~370 lines)
   - Full system prompt
   - Voice dictation protocol
   - Effort assessment
   - Knowledge base intelligence
   - MCP integration
   - Document integration points

3. **Keep Document-Based System** (required, existing)
   - Detailed governance
   - Personal context
   - Best practices
   - Memory bank
   - Knowledge base
   - Evolution tracking

4. **Update .cursorrules to reference documents**
   - Add integration section
   - Point to context-hierarchy.md
   - Point to topic-classification.md
   - Point to memory bank

**Result:**
- ✅ Best of all worlds
- ✅ Simple where possible (Global Rules)
- ✅ Comprehensive where needed (.cursorrules)
- ✅ Sophisticated where valuable (Documents)
- ✅ Portable and maintainable
- ✅ Evolves and learns

## Action Items for Package

1. **Add to refactor-execution-plan.md:**
   - Phase 0, Task 0.1: Create Global Rules (optional)
   - Phase 0, Task 0.1: Deploy .cursorrules-enhanced
   - Phase 0, Task 0.2: Update .cursorrules with document integration section

2. **Add to HANDOFF-BRIEF.md:**
   - Explain hybrid approach
   - Note Global Rules are optional
   - Emphasize .cursorrules as integration point

3. **Create example Global Rules file:**
   - Add to artifacts/
   - Show recommended content
   - Mark as optional
