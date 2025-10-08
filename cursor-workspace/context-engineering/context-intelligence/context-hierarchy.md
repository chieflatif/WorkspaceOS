```json frontmatter
{
  "schema": "cursor-workspace/context-engineering/critical-always/document-frontmatter.schema.json",
  "title": "Context Hierarchy - Task-Based Context Loading Logic",
  "type": "doc",
  "project": "cursor-workspace",
  "owner": "Latif Horst",
  "created": "2025-01-12",
  "updated": "2025-01-12",
  "status": "approved",
  "tags": ["context-engineering", "governance", "context-loading"],
  "related": ["cursor-workspace/context-engineering/master-context.md"],
  "externalLinks": [],
  "summary": "Defines the priority order and selection logic for loading context documents based on task type, ensuring optimal context loading for different types of work.",
  "canonical": true,
  "relationships": {
    "prerequisite": ["cursor-workspace/context-engineering/context-intelligence/topic-classification.md"],
    "complements": ["cursor-workspace/context-engineering/methodologies/prompt-engineering-system.md"]
  },
  "applies-to": ["workspace-operations", "ai-assistance", "context-loading"],
  "requires": ["document-structure-knowledge", "workspace-organization"]
}
```

# Context Hierarchy - Which Contexts for Which Tasks

This document defines the priority order and selection logic for loading context documents based on task type.

## Context Priority Order (Conflict Resolution)

When multiple contexts provide conflicting guidance, use this priority order:

1. **Safety & Governance** (`context-engineering/critical-always/`)
2. **Personal Preferences** (`context-engineering/preferences/`)
3. **Best Practices** (`best-practices/`)
4. **Brand Voice** (`context/brand-voice.md`)
5. **Project-Specific** (project README files)
6. **General Knowledge** (AI general knowledge)

## Task-Based Context Loading

### Email Writing
**Primary Contexts:**
- `context/communication-style.md` - Direct, person-centric approach
- `best-practices/email-excellence.md` - Email-specific guidelines
- `context/brand-voice.md` - Tone and language patterns
- `context-engineering/critical-always/communication-rules.md` - Never/always rules

**Secondary Contexts:**
- `context/about-latif.md` - Professional background for credibility
- Project-specific context if client email

**Skip:**
- Technical documentation
- Development patterns
- Research notes

### LinkedIn Content Creation
**Primary Contexts:**
- `context/brand-voice.md` - Communication DNA
- `context/communication-style.md` - Latif's voice
- `best-practices/` - Content frameworks
- Project context (Pipeline Rebel vs Rebel HQ vs Rebel Alliance)

**Secondary Contexts:**
- `research/` - Recent insights to reference
- `examples/` - Successful post patterns

**Skip:**
- Technical documentation
- Development patterns
- Meeting transcripts

### Client Proposal Writing
**Primary Contexts:**
- `context/brand-voice.md` - Tone and positioning
- `context/communication-style.md` - Direct, value-focused
- `pipeline-rebel/gtm-frameworks/` - Methodology and frameworks
- `best-practices/` - Proposal structure

**Secondary Contexts:**
- `context/about-latif.md` - Credibility and background
- `research/` - Relevant market insights
- Client-specific folder if exists

**Skip:**
- Development documentation
- Technical patterns
- Unrelated client work

### Meeting Preparation
**Primary Contexts:**
- `best-practices/meeting-preparation.md` - Prep protocols
- `context/mcp-server-guide.md` - Tool usage for research
- Client folder if exists
- `context/communication-style.md` - Interaction approach

**Secondary Contexts:**
- `research/` - Relevant industry insights
- `pipeline-rebel/` or `rebel-hq/` depending on meeting type

**Skip:**
- Technical documentation
- Unrelated client work
- Development patterns

### Code/Development Work
**Primary Contexts:**
- `development/` - Project-specific documentation
- `context-engineering/critical-always/` - Governance rules
- Project README files

**Secondary Contexts:**
- `context-engineering/knowledge-base/learned-patterns.md` - Proven approaches
- `development/integrations/` - Integration patterns

**Skip:**
- Email/content best practices
- Brand voice guidelines
- Client proposals

### Research & Analysis
**Primary Contexts:**
- `research/` - Existing research to build on
- `context-engineering/knowledge-base/` - Learned patterns
- `context/about-latif.md` - Areas of expertise

**Secondary Contexts:**
- Project-specific context if research is targeted
- `best-practices/` - Analysis frameworks

**Skip:**
- Email templates
- Meeting transcripts
- Development code

### Documentation Creation
**Primary Contexts:**
- `context-engineering/critical-always/documentation-governance.md` - Frontmatter rules
- `context-engineering/critical-always/templates/` - Document templates
- `context-engineering/knowledge-base/learned-patterns.md` - Documentation patterns

**Secondary Contexts:**
- Related project documentation
- `context/communication-style.md` - Writing style

**Skip:**
- Email best practices
- Client proposals
- Meeting prep guides

### Quick Questions/Lookups
**Primary Contexts:**
- `memory-bank/active_context.md` - Current state
- `context-engineering/knowledge-base/` - Quick reference

**Secondary Contexts:**
- Project-specific if question is targeted
- General AI knowledge

**Skip:**
- Detailed best practices
- Full governance documents
- Unrelated project documentation

## Context Loading Strategy

### Minimal Context (Quick Tasks)
Load only the most relevant 1-2 documents:
- Editing existing document → That document + governance rules
- Quick question → Memory bank + relevant knowledge base entry
- Simple lookup → General knowledge (no workspace context needed)

### Standard Context (Most Tasks)
Load 3-5 relevant documents:
- Primary contexts for task type
- Related project documentation
- Governance rules

### Full Context (Complex Tasks)
Load 6-10+ documents:
- All primary contexts
- All secondary contexts
- Related project documentation
- Historical examples
- Governance and templates

## Dynamic Context Adjustment

### Add Context When:
- User mentions specific project → Load project folder
- User references past work → Load examples/history
- Task requires specific expertise → Load research/knowledge base
- Multiple projects involved → Load all relevant project contexts

### Remove Context When:
- Context not relevant to current task
- User explicitly says "ignore X"
- Context creates confusion or conflicts
- Performance/token limits reached

## Context Freshness

### Always Fresh (Check Every Time)
- `memory-bank/active_context.md`
- `memory-bank/progress.md`
- `context-engineering/critical-always/` (governance)

### Cached (Load Once Per Session)
- `context/about-latif.md`
- `context/brand-voice.md`
- `context/communication-style.md`
- `best-practices/` documents

### On-Demand (Load When Needed)
- Project-specific documentation
- Research notes
- Examples and templates
- Historical transcripts

## Special Cases

### New Project Creation
**Load:**
- `context-engineering/critical-always/templates/project-readme-template.md`
- `context-engineering/critical-always/documentation-governance.md`
- `context/about-latif.md` (for project owner)
- Related project examples

### Client Onboarding
**Load:**
- `pipeline-rebel/` or `rebel-hq/` depending on service
- `best-practices/meeting-preparation.md`
- `context/communication-style.md`
- `context/mcp-server-guide.md` (for research tools)

### System Refactoring
**Load:**
- `context-engineering/` entire directory
- `memory-bank/` for historical context
- All governance documents
- Validation scripts

## Context Conflict Resolution Examples

**Scenario:** Email template says "use formal tone" but brand-voice.md says "direct and casual"
**Resolution:** Brand voice wins (higher priority)

**Scenario:** Project README says "use Python" but general best practices say "use TypeScript"
**Resolution:** Project-specific wins for that project

**Scenario:** User preference says "ask questions" but task is quick edit
**Resolution:** Effort assessment protocol wins (governance level)

## Implementation Notes

- Context hierarchy is enforced in `.cursorrules-enhanced`
- AI should explicitly state which contexts were loaded for transparency
- User can override context selection with explicit instructions
- Log context loading decisions in `memory-bank/progress.md` for learning
