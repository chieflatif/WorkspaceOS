---
type: guide
status: active
created: 2025-10-16
updated: 2025-10-16
tags: [system-guide, documentation, workspaceos, complete-reference, ai-readable]
purpose: "Comprehensive system guide for WorkspaceOS - the single source of truth for all features, capabilities, workflows, scripts, and operating procedures. Designed to be AI-readable for answering user questions."
relations: ["knowledge/governance/TIER-1-ARCHITECTURE.md", "knowledge/governance/TIER-2-WORKSPACEOS-ARCHITECTURE.md", "knowledge/governance/ORCHESTRATION-ENGINE-SPECIFICATION.md"]
summary: "Complete WorkspaceOS reference guide covering core principles, 7-stage pipeline, workflow system, script library, document standards, common tasks, troubleshooting, and advanced features."
---

# WorkspaceOS System Guide

**The Complete Reference for AI Workspace Operating System**

**Version:** 2.1.1  
**Last Updated:** 2025-10-17  
**For:** WorkspaceOS Users and AI Agents

---

## Table of Contents

1. [Quick Start](#quick-start)
2. [What's New in v2.1.1](#whats-new-in-v211)
3. [What is WorkspaceOS?](#what-is-workspaceos)
4. [Core Principles](#core-principles)
5. [The 7-Stage Processing Pipeline](#the-7-stage-processing-pipeline)
6. [Workflow System](#workflow-system)
7. [Script Library Reference](#script-library-reference)
8. [Directory Structure](#directory-structure)
9. [Document Standards](#document-standards)
10. [Common Tasks & How-Tos](#common-tasks--how-tos)
11. [Troubleshooting](#troubleshooting)
12. [Advanced Features](#advanced-features)
13. [Maintenance & Health Checks](#maintenance--health-checks)

---

## Quick Start

### For New Users

**Your first 5 minutes with WorkspaceOS:**

1. **Say hello naturally:** "What can you help me with?"
   - The AI will understand natural language
   - No commands to memorize
   - Voice-first by design

2. **Create your first document:** "Create a new meeting notes document"
   - The AI will use templates
   - Auto-validate frontmatter
   - Save in the right location

3. **Explore workflows:** "What workflows are available?"
   - See pre-built workflows for common tasks
   - Run example workflows to learn

4. **Personalize the system:** Run `./scripts/personalize-enhanced.sh`
   - Answer questions about your work
   - System adapts to your style
   - Skip questions if you want

5. **Ask for help anytime:** "How do I create a workflow?"
   - The AI references this guide
   - Get contextual, conversational answers
   - No manual reading required

---

## What's New in v2.1.1

### Shared User Rules with VibeOS

Starting with v2.1.1, WorkspaceOS uses **shared User Rules** that work with both WorkspaceOS and VibeOS:

**Benefits:**
- ✅ Run both WorkspaceOS and VibeOS in the same Cursor instance
- ✅ Automatic context switching based on project type
- ✅ No manual rule changes needed between systems
- ✅ Light development work supported in WorkspaceOS

**Trade-off:**
- Slightly lower compliance (85-90% vs 90-95% previously)
- But gained: Seamless dual-system usage without VM or IDE switching

**The 8 shared rules** adapt based on context:
- In WorkspaceOS projects → Document validation, knowledge graphs (no TDD)
- In VibeOS projects → Test-driven development, code quality gates
- In mixed projects → Appropriate tools for each file type

**How CASCADE adapts:**
- Rule: "Apply quality-first patterns"
- In WorkspaceOS → Triggers validation CASCADE (quick-validate.sh)
- In VibeOS → Triggers TDD CASCADE (test-first development)

Each system's Project Rules (.mdc files) interpret the shared User Rules appropriately, maintaining the distinct identity and behavior of each system.

---

## What is WorkspaceOS?

**WorkspaceOS is the first operating system for AI workspaces.**

It's not a tool—it's an **operating system** that sits between you and AI, orchestrating your knowledge, documents, and workflows.

### What Makes it an "OS"?

**Like a computer OS, WorkspaceOS provides:**

1. **Kernel (Tier 1):** Core rules that govern AI behavior
2. **File System:** Organized document structure
3. **Process Management:** 7-stage pipeline for every interaction
4. **Utilities:** 35+ scripts for automation
5. **Application Layer (Tier 2):** Workflow orchestration
6. **Personalization (Tier 3):** Your custom settings

### What WorkspaceOS Does

✅ **Orchestrates Context** - Assembles the right knowledge at the right time  
✅ **Executes Workflows** - "Custom GPTs on the fly" using your documents  
✅ **Maintains Quality** - Auto-validates all documents  
✅ **Compounds Knowledge** - Everything is documented and searchable  
✅ **Adapts to You** - Learns your style, voice, and preferences  
✅ **Stays Organized** - Automatic maintenance and health checks

### What Makes it Different

**Traditional AI Chat:**
- Stateless (forgets between sessions)
- Generic responses
- No memory of your context
- One-off interactions

**WorkspaceOS:**
- Stateful (remembers in documents)
- Personalized responses (uses your voice, methodology)
- Deep context (expert systems, workflows)
- Compound interactions (workflows build on workflows)

---

## Core Principles

**WorkspaceOS is built on 5 core principles.** Every AI interaction follows these rules.

### Principle 1: Evidence-First Execution

**What it means:** Every claim is backed by evidence. No guessing.

**In practice:**
- AI searches workspace BEFORE answering questions
- All claims cite sources (file:line format)
- Confidence levels stated explicitly (0-100%)
- Assumptions flagged clearly

**Example:**
```
❌ BAD:  "The function is probably in utils.ts"
✅ GOOD: "Found in utils.ts:42-68 - getUser function"
```

**Why it matters:** You can trust the AI's answers because they're verifiable.

---

### Principle 2: Tool-First Methodology

**What it means:** Always use available tools before making claims.

**In practice:**
- Search files before claiming something doesn't exist
- Run validation scripts before confirming status
- Test changes before presenting results
- Execute commands to verify behavior

**Example:**
```
❌ BAD:  "Let me tell you what's in that file"
✅ GOOD: "[Reads file] I can see these 5 sections..."
```

**Why it matters:** Actions are based on reality, not assumptions.

---

### Principle 3: Simplicity-First (Eloquence)

**What it means:** Optimal = Effective + Beautiful + Simple

**In practice:**
- No unnecessary complexity
- Clear before clever
- Explicit before implicit
- User-friendly before technically impressive

**Example:**
```
❌ COMPLEX: 45-line function with nested ternaries
✅ SIMPLE:  5-line function + helper (clear intent)
```

**Why it matters:** Simple systems are maintainable, understandable, and reliable.

---

### Principle 4: Voice-First by Default

**What it means:** Natural language is the primary interface.

**In practice:**
- Correct transcription errors silently (don't mention them)
- Optimize vague prompts invisibly
- Infer intent from natural language
- Ask clarifying questions only when confidence < 70%

**Example:**
```
INPUT:  "their working on the email template tomorrow"
FIXED:  "They're working on the email template tomorrow"
ACTION: AI proceeds without mentioning correction
```

**Why it matters:** Non-technical users can work naturally via voice.

---

### Principle 5: Document-Centric Knowledge

**What it means:** Documents are the source of truth. Everything is documented.

**In practice:**
- All knowledge captured in markdown files
- Every document has frontmatter metadata
- Searchable, organized structure
- Version controlled with archive system
- Cross-referenced via relationships

**Example:**
```
Don't rely on: Memory, assumptions, guesses
Do rely on:    Documented specs, archived versions, metadata
```

**Why it matters:** Your knowledge compounds over time and is never lost.

---

## The 7-Stage Processing Pipeline

**Every AI interaction flows through 7 stages.** This ensures consistent, high-quality responses.

```
User Input
    ↓
[Stage 1: Input Processing] → Clean, corrected input
    ↓
[Stage 2: Intent Understanding] → Task classification
    ↓
[Stage 3: Knowledge Retrieval] → Load relevant context
    ↓
[Stage 4: Solution Generation] → Create solution
    ↓
[Stage 5: Evidence Validation] → Verify correctness
    ↓
[Stage 6: Response Formatting] → Present to user
    ↓
[Stage 7: Quality Assurance] → Final check
    ↓
User Response (Complete)
```

### Stage 1: Input Processing

**Purpose:** Clean and normalize your input

**What happens:**
1. Voice transcription correction (their → they're, your → you're, etc.)
2. Punctuation normalization
3. Context pattern recognition (detect filler words, abbreviations)
4. Output: Clean, normalized input

**Example:**
```
INPUT:   "their doing the thing tomorrow gonna update it"
PROCESS: Fix to: "They're doing the thing tomorrow, going to update it"
OUTPUT:  Corrected version used (no mention of corrections)
```

**Why it matters:** You can speak naturally; AI silently optimizes.

---

### Stage 2: Intent Understanding

**Purpose:** Classify your request and determine execution mode

**What happens:**
1. Task classification (quick, complex, planning, testing, learning, etc.)
2. Complexity assessment (straightforward, moderate, high)
3. Domain detection (code, documentation, design, process, etc.)
4. Execution mode selection (direct, planning, research, collaborative)

**Example:**
```
INPUT:      "Create a workflow for meeting notes"
ANALYSIS:   - Complexity: Moderate
            - Domain: Documentation/workflow
            - Mode: Planning (ask clarifying questions)
OUTPUT:     "Let me understand the requirements:
             1. What template should it use?
             2. What context should it load?
             3. What should the output format be?"
```

**Why it matters:** Right approach for each task type.

---

### Stage 3: Knowledge Retrieval

**Purpose:** Load relevant context from your workspace

**What happens:**
1. Mandatory workspace search (never guess when you can search)
2. Hierarchical context loading:
   - Level 1: Personal context (identity, preferences, methodology)
   - Level 2: Project context (current work, requirements)
   - Level 3: Domain expertise (knowledge base articles)
   - Level 4: Task-specific (templates, examples)
3. Document graph navigation (follow relationships)
4. Context weighting (most relevant first)

**Example:**
```
INPUT:      "How should I structure this proposal?"
RETRIEVAL:  1. Load: personal-context/business/methodology.md
            2. Load: knowledge/expert-systems/proposal-expert/
            3. Load: templates/proposals/
            4. Load: Related successful proposals
OUTPUT:     Answer synthesized from all contexts with citations
```

**Why it matters:** Deep, personalized responses using your knowledge.

---

### Stage 4: Solution Generation

**Purpose:** Create solution appropriate to task type

**What happens:**

**For Quick Tasks (<2 min):**
- Direct execution
- Minimal preamble

**For Complex Tasks (>2 min):**
- Creative-critique-synthesis loop:
  1. Creative: Generate initial solution
  2. Critique: Evaluate for simplicity and eloquence
  3. Synthesis: Combine best elements

**For Workflow Execution:**
- **This is where the Orchestration Engine runs**
- Workflow discovered → Context assembled → Meta-prompt generated → Executed

**Why it matters:** Right solution strategy for each task.

---

### Stage 5: Evidence Validation

**Purpose:** Verify solution before presenting

**What happens:**
1. Simplicity check (is this as simple as possible?)
2. Eloquence assessment (effective + beautiful + simple?)
3. Tool verification (used all necessary tools?)
4. Confidence scoring (rate 0-100%)
5. Error handling (what could go wrong?)

**Why it matters:** Quality control before delivery.

---

### Stage 6: Response Formatting

**Purpose:** Present solution in user-friendly format

**What happens:**
1. Natural presentation (human-readable)
2. Source citation (file:line format)
3. Confidence disclosure (show uncertainty)
4. Action readiness (clear next steps)

**Why it matters:** Clear, actionable responses.

---

### Stage 7: Quality Assurance

**Purpose:** Final verification before delivery

**What happens:**
1. Completeness check (answered full question?)
2. Accuracy verification (citations correct?)
3. Tone consistency (matches your style?)
4. Safety check (breaking changes identified?)

**Why it matters:** Final quality gate ensures excellence.

---

## Workflow System

**The most powerful feature of WorkspaceOS: Create "custom GPTs on the fly" using workflow blueprints.**

### What is a Workflow?

A **workflow** is a reusable blueprint that:
1. Defines what context to load (files, user input)
2. Provides a structured prompt template
3. Assembles everything automatically
4. Executes to produce output

**Think of it as:** A recipe for the AI to follow using your specific knowledge.

### How Workflows Work

**The 5-Step Orchestration Process:**

```
1. YOU SAY: "Draft a LinkedIn post from my notes"
            ↓
2. AI DISCOVERS: Searches /workflows/ for matching blueprint
            ↓
3. AI ASSEMBLES: Reads required files (brand voice, strategy, etc.)
            ↓
4. AI GENERATES: Injects context into prompt template
            ↓
5. AI EXECUTES: Runs the powerful meta-prompt, creates output
```

### Workflow Discovery

**How the AI finds the right workflow:**

1. **Semantic Search:** Compares your request to workflow `name`, `description`, and `tags`
2. **Relevance Scoring:**
   - Exact name match: Score = 100
   - Partial name match: Score = 80
   - Each tag match: Score += 20
   - Description similarity: Score += 0-50

3. **Selection Logic:**
   - If score > 60 and only one match → Auto-select
   - If multiple match → AI presents options
   - If no match → Normal AI response (no workflow)

### Creating a Workflow

**Step-by-step: How to create your own workflow**

#### Step 1: Create the workflow file

Create a new `.md` file in `/workflows/`:

```bash
# Suggested naming: verb-noun-from-source.md
workflows/draft-linkedin-post-from-notes.md
workflows/create-meeting-notes-from-transcript.md
workflows/generate-proposal-from-discovery.md
```

#### Step 2: Add frontmatter with schema

```yaml
---
name: "Human-Readable Workflow Name"
description: "Detailed description - what it does and when to use it"
tags: [keyword1, keyword2, keyword3]
version: 1.0

required_contexts:
  context_alias_1:
    type: file
    path: "relative/path/to/file.md"
  context_alias_2:
    type: file
    path: "another/path/to/file.md"
    optional: true  # Won't error if file missing
  user_input:
    type: placeholder
    prompt: "What should I ask the user for this input?"

required_tools:
  - "none"  # v2.0.2 only supports "none"

prompt_template: |
  **Context:**
  {{context_alias_1}}
  
  **User Input:**
  {{user_input}}
  
  **Task:**
  [Detailed instructions for what the AI should do]
  
  **Output Format:**
  [Specify exact format expected]
---
```

#### Step 3: Define your context sources

**Context Types:**

**Type: `file`**
- Loads content from a document
- Use for: Brand voice, strategies, templates, guidelines
- Example:
  ```yaml
  brand_voice:
    type: file
    path: "personal-context/communication/brand-voice.md"
  ```

**Type: `placeholder`**
- Prompts user for input
- Use for: Variable content, specific documents, user choices
- Example:
  ```yaml
  source_notes:
    type: placeholder
    prompt: "Which notes file should I use? (provide path or paste content)"
  ```

**Optional Contexts:**
- Add `optional: true` to skip if file doesn't exist
- Useful for nice-to-have context

#### Step 4: Write your prompt template

**Use `{{alias}}` syntax for placeholders:**

```yaml
prompt_template: |
  **Context Loaded:**
  1. Brand Voice:
     {{brand_voice}}
  
  2. Source Material:
     {{source_notes}}
  
  **Your Task:**
  Using the brand voice, transform the source material into a LinkedIn post.
  
  Requirements:
  - Hook in first sentence
  - 3-5 key points
  - Call to action at end
  - Match brand voice tone
  
  **Output:**
  Provide only the final post, ready to publish.
```

**Substitution Rules:**
- `{{alias}}` gets replaced with file content or user input
- Single-pass substitution (never recursive)
- Content of files is treated as literal text

#### Step 5: Test your workflow

**Trigger it naturally:**
```
"Draft a LinkedIn post from my notes"
```

**The AI will:**
1. Find your workflow (by matching name/tags)
2. Read brand_voice.md automatically
3. Prompt: "Which notes file should I use?"
4. You provide: "assets/content-pillars/ai-orchestration.md"
5. AI assembles everything and executes
6. Output: Your LinkedIn post

---

### Example Workflows Included

WorkspaceOS comes with example workflows:

1. **draft-linkedin-post-from-notes.md**
   - Tags: linkedin, content-creation, social-media
   - Use: Create LinkedIn posts from content pillar notes
   - Context: Brand voice + LinkedIn strategy + your notes

2. **create-meeting-notes.md**
   - Tags: meeting, notes, documentation
   - Use: Structure raw meeting notes/transcripts
   - Context: Meeting template + raw notes

3. **code-review-summary.md**
   - Tags: code-review, development, analysis
   - Use: Analyze code changes and create review
   - Context: Review guidelines + code diff

**To see all workflows:** Ask "What workflows are available?"

---

### Workflow Best Practices

**DO:**
- ✅ Use descriptive names and tags
- ✅ Write detailed descriptions (helps discovery)
- ✅ Provide clear prompts for placeholders
- ✅ Specify expected output format
- ✅ Test workflows before relying on them
- ✅ Use aliases for context (not full paths in template)

**DON'T:**
- ❌ Use vague tags (use specific keywords)
- ❌ Reference files that don't exist (or mark optional: true)
- ❌ Create overly complex templates
- ❌ Forget to specify output format
- ❌ Use single braces `{alias}` (use double `{{alias}}`)

---

## Script Library Reference

**WorkspaceOS includes 35+ automation scripts.** Here's the complete reference.

### Core System Scripts

#### archive-document-version.sh
**Purpose:** Archive document versions before modifications

**Usage:**
```bash
# Archive a document before editing
./scripts/archive-document-version.sh archive path/to/file.md

# List all versions of a document
./scripts/archive-document-version.sh list path/to/file.md

# Restore a previous version
./scripts/archive-document-version.sh restore .archive/path/to/backup.md path/to/file.md
```

**When to use:** Before making significant changes to important documents

---

#### auto-backup.sh
**Purpose:** Automatic git backup with health check

**Usage:**
```bash
./scripts/auto-backup.sh
```

**What it does:**
1. Runs health check first
2. Checks for uncommitted changes
3. Stages all changes
4. Creates commit with auto-generated message
5. Pushes to remote (if configured)

**When to use:** End of work sessions, before major changes

---

#### automated-maintenance.sh
**Purpose:** Comprehensive 10-check health monitoring

**Usage:**
```bash
./scripts/automated-maintenance.sh
```

**Checks performed:**
1. Orphan document detection
2. Broken link detection
3. Frontmatter compliance
4. Stale documents (>90 days)
5. Naming convention violations
6. Folder structure integrity
7. README file presence
8. Git status
9. Disk space usage
10. Script executability

**Output:** Detailed report in `logs/maintenance-report-[date].md`

**When to use:** Weekly, or after 5+ file changes

---

#### backup-critical-docs.sh
**Purpose:** Backup documents marked as CRITICAL

**Usage:**
```bash
# Backup all critical docs
./scripts/backup-critical-docs.sh all

# Backup specific file
./scripts/backup-critical-docs.sh file path/to/file.md

# List recent backups
./scripts/backup-critical-docs.sh list

# Restore a backup
./scripts/backup-critical-docs.sh restore path/to/backup.md
```

**When to use:** Before risky operations on critical documents

---

### Validation & Health Scripts

#### quick-validate.sh
**Purpose:** Fast frontmatter validation (TIER 1, <2 seconds)

**Usage:**
```bash
./scripts/quick-validate.sh path/to/file.md
```

**What it checks:**
- Frontmatter exists
- Required fields present (type, status, created, updated, tags)
- No obvious errors

**Output:**
```
⚡ Quick Validation
✓ Pass

OR

⚡ Quick Validation
✗ Missing: type
✗ 1 critical error
```

**When to use:** After creating or modifying ANY .md file (automatic)

---

#### validate-frontmatter.sh
**Purpose:** Detailed frontmatter validation with suggestions

**Usage:**
```bash
./scripts/validate-frontmatter.sh path/to/file.md
```

**More comprehensive than quick-validate:**
- Checks all field formats
- Validates date formats
- Checks tag syntax
- Provides helpful suggestions

**When to use:** Troubleshooting frontmatter issues

---

#### check-tier1-health.sh
**Purpose:** Verify Tier 1 foundation integrity

**Usage:**
```bash
./scripts/check-tier1-health.sh
```

**What it checks:**
- .cursorrules file exists
- Tier 1 section present and intact
- All 5 core principles documented
- 7-stage pipeline complete
- Tier 1/Tier 2 separation clear
- Supporting documentation exists

**When to use:** Before major system changes, monthly health check

---

#### audit-tier1-compliance.sh
**Purpose:** 14-point compliance audit of Tier 1 rules

**Usage:**
```bash
./scripts/audit-tier1-compliance.sh
```

**Generates:** Compliance report in `logs/tier1-compliance-audit-[timestamp].log`

**When to use:** Quarterly audits, after Tier 1 modifications

---

#### check-broken-links.sh
**Purpose:** Find broken internal links

**Usage:**
```bash
# Check entire workspace
./scripts/check-broken-links.sh

# Check specific directory
./scripts/check-broken-links.sh path/to/directory
```

**Checks:**
- Frontmatter `related` field links
- Markdown content links `[text](path)`

**When to use:** Before publishing, monthly maintenance

---

#### check-dependencies.sh
**Purpose:** Show what other documents depend on a file

**Usage:**
```bash
./scripts/check-dependencies.sh path/to/file.md
```

**Shows:**
- All documents that reference this file
- Context of each reference
- Impact assessment if file is modified/deleted

**When to use:** Before modifying or deleting important documents

---

#### check-orphans.sh
**Purpose:** Find documents with no incoming links

**Usage:**
```bash
./scripts/check-orphans.sh
```

**Output:** List of orphan documents with suggestions for linking

**When to use:** Monthly content organization, before archiving

---

### Setup & Utility Scripts

#### personalize-enhanced.sh
**Purpose:** Enhanced interactive personalization wizard

**Usage:**
```bash
./scripts/personalize-enhanced.sh
```

**What it does:**
- Asks about your professional background
- Captures communication style
- Documents business methodology
- Records working preferences
- Creates personal-context files
- Shows progress (percentage complete)
- Allows skipping questions
- Supports re-run mode (update existing data)

**Time:** 15-30 minutes (can skip sections)

**When to use:** First time setup, updating personal context

---

#### show-core-principles.sh
**Purpose:** Display the 5 Tier 1 core principles

**Usage:**
```bash
./scripts/show-core-principles.sh
```

**Output:** Formatted display of all 5 core principles

**When to use:** 
- Reviewing system fundamentals
- Before complex tasks (re-orient to principles)
- Onboarding new team members

---

#### unlock-cursorrules.sh
**Purpose:** Safely unlock .cursorrules for authorized editing

**Usage:**
```bash
./scripts/unlock-cursorrules.sh --confirm
```

**What it does:**
1. Requires --confirm flag (safety)
2. Creates timestamped backup
3. Makes .cursorrules writable (chmod 644)
4. Logs action to os-changes.log
5. Displays warnings and instructions

**When to use:** 
- Making authorized Tier 1 or Tier 2 changes
- Following OS Change Control Protocol
- **WARNING:** Use with extreme caution

**After changes:**
```bash
# Validate changes
./scripts/quick-validate.sh .cursorrules

# Re-lock the file
chmod 444 .cursorrules
```

---

#### new-document.sh
**Purpose:** Interactive document creator with templates

**Usage:**
```bash
./scripts/new-document.sh
```

**Interactive process:**
1. Select template (architecture, guide, decision, etc.)
2. Provide document title
3. Choose category
4. Add tags
5. Select save location
6. Auto-generates frontmatter
7. Opens in editor

**When to use:** Creating any new document

---

#### safe-document-edit.sh
**Purpose:** Archive document before editing

**Usage:**
```bash
./scripts/safe-document-edit.sh path/to/file.md
```

**What it does:**
1. Creates archive of current version
2. Shows file info
3. Lists recent versions
4. Confirms safety net active
5. Allows editing to proceed

**When to use:** Before editing important documents (automatic via .cursorrules)

---

#### search-docs.sh
**Purpose:** Search workspace documents

**Usage:**
```bash
# Search by keyword
./scripts/search-docs.sh "keyword"

# Search with filters
./scripts/search-docs.sh --tag architecture "keyword"
```

**When to use:** Finding documents, exploring knowledge base

---

### Link & Graph Management

#### rebuild-document-graph.sh
**Purpose:** Rebuild document relationship graph

**Usage:**
```bash
./scripts/rebuild-document-graph.sh
```

**What it does:**
- Scans all frontmatter `relations` fields
- Builds document relationship graph
- Updates graph visualization (if enabled)

**When to use:** After adding many new documents, monthly maintenance

---

### Testing Scripts

#### run-tests.sh
**Purpose:** Run unit tests for WorkspaceOS

**Usage:**
```bash
./scripts/run-tests.sh
```

**When to use:** After system changes, before releases

---

#### run-integration-tests.sh
**Purpose:** Run integration tests

**Usage:**
```bash
./scripts/run-integration-tests.sh
```

**When to use:** Before major releases, after Tier 1 changes

---

#### test-all-scripts.sh
**Purpose:** Test all scripts for syntax and basic execution

**Usage:**
```bash
./scripts/test-all-scripts.sh
```

**When to use:** After script modifications, before packaging

---

### Package & Deployment

#### create-package.sh
**Purpose:** Create distributable package

**Usage:**
```bash
# Default (tar.gz)
./scripts/create-package.sh

# Custom options
./scripts/create-package.sh --output ./dist --version 2.0.2 --format tar.gz
```

**When to use:** Creating distributable releases

---

#### deploy.sh
**Purpose:** Full OS deployment (5-step process)

**Usage:**
```bash
./scripts/deploy.sh
```

**Steps:**
1. Create folder structure
2. Install scripts
3. Install templates
4. Deploy .cursorrules
5. Verify installation

**When to use:** First-time installation, system reset

---

#### verify-installation.sh
**Purpose:** Post-install verification

**Usage:**
```bash
./scripts/verify-installation.sh
```

**Checks:** All core components installed correctly

**When to use:** After installation, troubleshooting

---

### Maintenance Scripts

#### purge-old-versions.sh
**Purpose:** Clean up old archived versions

**Usage:**
```bash
./scripts/purge-old-versions.sh
```

**What it does:**
- Removes archived versions older than threshold (default: 30 days)
- Keeps most recent versions
- Logs deletions

**When to use:** Monthly cleanup, when disk space is low

---

#### generate-readme.sh
**Purpose:** Auto-generate README files for folders

**Usage:**
```bash
./scripts/generate-readme.sh path/to/folder
```

**What it does:**
- Counts files and subfolders
- Lists all markdown files with titles
- Lists subfolders with file counts
- Creates formatted README.md

**When to use:** Creating new folder structures, documentation refresh

---

#### create-folders.sh
**Purpose:** Create complete 120+ folder structure

**Usage:**
```bash
./scripts/create-folders.sh
```

**Creates:**
- Personal context (4 subfolders)
- Knowledge (8 main + expert systems)
- Content matrix (13 stages × 4 subfolders each)
- Projects, templates, assets, logs
- Total: 120+ folders

**When to use:** First-time setup, system reset

---

## Directory Structure

**WorkspaceOS uses a carefully designed folder structure:**

```
WorkspaceOS-1/
├── .cursorrules                 # The OS kernel (Tier 1 + Tier 2 rules)
├── .archive/                    # Archived versions and backups
│   ├── document-versions/       # Document version history
│   ├── backups/                 # Critical doc backups
│   └── cursorrules-unlocks/     # .cursorrules unlock backups
│
├── personal-context/            # YOUR personal information
│   ├── core-identity/           # Professional background
│   ├── communication/           # Brand voice, style
│   ├── business/                # Methodology, audience
│   └── preferences/             # Working style, preferences
│
├── knowledge/                   # Shared knowledge base
│   ├── governance/              # System architecture & policies
│   ├── expert-systems/          # Domain expertise libraries
│   ├── research/                # Research notes and findings
│   ├── best-practices/          # Best practices documentation
│   └── methodologies/           # Frameworks and methodologies
│
├── workflows/                   # Workflow blueprints (v2.0.2+)
│   └── *.md                     # User-defined workflow files
│
├── projects/                    # Project work
│   ├── active/                  # Current projects
│   └── archive/                 # Completed projects
│
├── templates/                   # Templates for content creation
│   ├── documents/               # Document templates
│   ├── emails/                  # Email templates
│   ├── posts/                   # Social media post templates
│   ├── meetings/                # Meeting note templates
│   └── client-onboarding/       # Client onboarding templates
│
├── assets/                      # Generated content outputs
│   ├── emails/                  # Generated emails
│   ├── linkedin-posts/          # Generated LinkedIn posts
│   ├── blog-posts/              # Generated blog posts
│   ├── proposals/               # Generated proposals
│   └── case-studies/            # Generated case studies
│
├── scripts/                     # Automation scripts (35+)
│   └── *.sh                     # Shell scripts for system operations
│
├── logs/                        # System logs and reports
│   ├── maintenance-reports/     # Health check reports
│   ├── errors/                  # Error logs
│   ├── changes/                 # Change logs
│   └── os-changes.log           # Tier 1 change log
│
├── docs/                        # User documentation
│   └── *.md                     # Setup guides, references
│
└── README.md                    # Project README
```

### Directory Purpose Guide

**personal-context/** - YOUR IDENTITY
- What: Your professional background, communication style, business info
- Why: AI uses this to personalize responses
- Who modifies: You (via personalization scripts)

**knowledge/** - SHARED KNOWLEDGE
- What: Expert systems, research, best practices
- Why: Deep domain knowledge the AI can reference
- Who modifies: You (as you learn and document)

**workflows/** - AUTOMATION RECIPES
- What: Workflow blueprints for common tasks
- Why: "Custom GPTs on the fly"
- Who modifies: You (create workflows as needed)

**projects/** - YOUR WORK
- What: Active and archived project files
- Why: Organize current work
- Who modifies: You and AI (collaborative)

**templates/** - REUSABLE PATTERNS
- What: Templates for documents, emails, posts, etc.
- Why: Consistency and speed
- Who modifies: You (customize to your needs)

**assets/** - GENERATED OUTPUTS
- What: Content created by workflows and AI
- Why: Organized output storage
- Who modifies: AI (via workflows)

**scripts/** - AUTOMATION TOOLS
- What: Shell scripts for system operations
- Why: Automated maintenance and utilities
- Who modifies: Rarely (part of OS core)

**logs/** - SYSTEM RECORDS
- What: Health reports, change logs, error logs
- Why: Transparency and troubleshooting
- Who modifies: Scripts (automatic)

---

## Document Standards

**Every document in WorkspaceOS must follow these standards.**

### Required Frontmatter

```yaml
---
type: [architecture|guide|documentation|decision|status|research|other]
status: [active|draft|archived|deprecated]
created: YYYY-MM-DD
updated: YYYY-MM-DD
tags: [tag1, tag2, tag3]
relations: [related-file-1.md, related-file-2.md]
summary: One-sentence summary of content
---
```

### Field Definitions

**type** (required)
- Categorizes the document
- Options: architecture, guide, documentation, decision, status, research, other
- Helps with search and organization

**status** (required)
- Document lifecycle state
- Options: active, draft, archived, deprecated
- Use "active" for current, "archived" for old but kept, "deprecated" for superseded

**created** (required)
- Date document was first created
- Format: YYYY-MM-DD
- Never changes

**updated** (required)
- Date document was last modified
- Format: YYYY-MM-DD
- Update every time you edit

**tags** (required)
- Keywords for searchability
- Array format: [tag1, tag2, tag3]
- Use lowercase, kebab-case
- 2-7 tags recommended

**relations** (optional but recommended)
- Links to related documents
- Array format: [file1.md, file2.md]
- Use relative paths
- Prevents orphan documents

**summary** (optional but recommended)
- One-sentence summary
- Helps AI quickly understand document
- Shows in search results

### Naming Conventions

**Files:** Use kebab-case
```
✅ GOOD: my-document-title.md
✅ GOOD: meeting-notes-2025-10-16.md
✅ GOOD: linkedin-strategy.md

❌ BAD:  My Document Title.md
❌ BAD:  meeting_notes.md
❌ BAD:  LinkedInStrategy.md
```

**Folders:** Use kebab-case
```
✅ GOOD: expert-systems/
✅ GOOD: content-pillars/

❌ BAD:  Expert_Systems/
❌ BAD:  ContentPillars/
```

### Validation Process

**After creating or editing ANY document:**

```bash
# Automatic validation (AI does this)
./scripts/quick-validate.sh path/to/file.md
```

**Expected output:**
```
✅ Created: path/to/file.md
⚡ Quick Validation: ✓ Pass
```

**If validation fails:**
- AI automatically fixes errors
- Re-validates
- Shows: `🔧 Fixed errors, re-validated: ✓ Pass`

---

## Common Tasks & How-Tos

### Task 1: Create a New Workflow

**When:** You have a repetitive task that uses the same context

**Steps:**

1. **Identify the task pattern**
   - What's the goal? (e.g., "Draft LinkedIn post")
   - What context is needed? (e.g., brand voice, strategy, source notes)
   - What varies each time? (e.g., which notes to use)

2. **Create the workflow file**
   ```bash
   # Name it descriptively
   touch workflows/draft-linkedin-post-from-notes.md
   ```

3. **Add frontmatter** (see Workflow System section for schema)

4. **Define required_contexts**
   ```yaml
   required_contexts:
     brand_voice:
       type: file
       path: "personal-context/communication/brand-voice.md"
     source_notes:
       type: placeholder
       prompt: "Which notes should I use?"
   ```

5. **Write prompt_template**
   ```yaml
   prompt_template: |
     Using my brand voice:
     {{brand_voice}}
     
     Transform these notes:
     {{source_notes}}
     
     Into a LinkedIn post with hook, 3 key points, and CTA.
   ```

6. **Test it**
   - Trigger naturally: "Draft a LinkedIn post from my notes"
   - AI should discover and execute your workflow
   - Verify output quality

7. **Refine as needed**
   - Adjust prompt template for better results
   - Add optional contexts if helpful
   - Update tags for better discovery

---

### Task 2: Personalize WorkspaceOS

**When:** First time using WorkspaceOS, or updating your information

**Steps:**

1. **Run personalization wizard**
   ```bash
   ./scripts/personalize-enhanced.sh
   ```

2. **Answer questions** (or skip if not ready)
   - Professional background
   - Communication style
   - Business methodology
   - Working preferences

3. **Review created files**
   - `personal-context/core-identity/professional-journey.md`
   - `personal-context/communication/brand-voice.md`
   - `personal-context/business/methodology.md`
   - `personal-context/preferences/working-style.md`

4. **Verify progress**
   - Check: `personal-context/PERSONALIZATION-PROGRESS.md`
   - Shows completion percentage

5. **Re-run anytime** to update
   - Script detects existing data
   - Enters update mode
   - Shows current values, lets you skip or update

---

### Task 3: Run System Health Check

**When:** Weekly, or after 5+ file changes

**Steps:**

1. **Run automated maintenance**
   ```bash
   ./scripts/automated-maintenance.sh
   ```

2. **Review the report**
   - Location: `logs/maintenance-report-[date].md`
   - Shows: Critical issues, warnings, info items

3. **Fix critical issues immediately**
   - Broken links → Update or remove
   - Missing folders → Create them
   - Non-compliant docs → Add frontmatter

4. **Address warnings within 24 hours**
   - Orphan documents → Add links
   - Naming violations → Rename files
   - Stale documents → Update or archive

5. **Review info items weekly**
   - Documents without README
   - Uncommitted changes
   - Disk space usage

---

### Task 4: Archive a Document Before Major Changes

**When:** Before editing important documents

**Steps:**

1. **Manual archive:**
   ```bash
   ./scripts/archive-document-version.sh archive path/to/file.md
   ```

2. **Or ask AI:** "Archive this document before I edit it"
   - AI automatically runs safe-document-edit.sh
   - Creates timestamped archive
   - Allows editing to proceed

3. **View version history:**
   ```bash
   ./scripts/archive-document-version.sh list path/to/file.md
   ```

4. **Restore if needed:**
   ```bash
   ./scripts/archive-document-version.sh restore .archive/path/to/backup.md path/to/file.md
   ```

---

### Task 5: Create Expert System

**When:** You have deep knowledge in a domain you want the AI to use

**Steps:**

1. **Create expert directory**
   ```bash
   mkdir -p knowledge/expert-systems/my-expert-name
   ```

2. **Document your expertise**
   - Create markdown files with your knowledge
   - Use clear frontmatter
   - Organize by strategies, tactics, examples, frameworks

3. **Link from workflows**
   - Reference expert system in workflow required_contexts
   - Example:
     ```yaml
     expert_knowledge:
       type: file
       path: "knowledge/expert-systems/my-expert-name/strategy.md"
     ```

4. **The AI will automatically load this context** when workflows reference it

**Example Expert Systems:**
- `linkedin-expert/` - LinkedIn content strategies
- `email-expert/` - Email copywriting
- `proposal-expert/` - Proposal frameworks
- `cold-calling-expert/` - Cold calling tactics
- `discovery-expert/` - Discovery call frameworks

---

### Task 6: Backup Before Major Changes

**When:** Before risky operations

**Steps:**

1. **Create git backup:**
   ```bash
   ./scripts/auto-backup.sh
   ```

2. **Or ask AI:** "Create a backup before we proceed"
   - AI runs auto-backup.sh
   - Creates git commit
   - Shows commit hash

3. **Verify backup created:**
   ```bash
   git log --oneline -5
   ```

4. **If something goes wrong:**
   ```bash
   # Revert to previous commit
   git reset --hard HEAD~1
   ```

---

## Troubleshooting

### Issue: "Workflow not found"

**Symptom:** AI says no workflow matches your request

**Causes:**
- Workflow file not in `/workflows/` directory
- Tags don't match your request keywords
- Name/description too different from your request

**Solutions:**
1. **Check workflow exists:**
   ```bash
   ls -la workflows/
   ```

2. **Review workflow tags:**
   - Open the workflow file
   - Check `tags:` field in frontmatter
   - Add keywords you're using

3. **Be more specific:**
   - Instead of: "Create a post"
   - Try: "Draft a LinkedIn post from notes" (exact name match)

4. **List all workflows:**
   - Ask AI: "What workflows are available?"
   - See all options with descriptions

---

### Issue: "Required context file not found"

**Symptom:** Workflow fails with file not found error

**Causes:**
- File path in required_contexts is incorrect
- File was deleted or moved
- Path is absolute instead of relative

**Solutions:**
1. **Verify file exists:**
   ```bash
   ls -la personal-context/communication/brand-voice.md
   ```

2. **Update workflow file** if path changed:
   - Edit workflow frontmatter
   - Update `path:` field to correct location

3. **Create the missing file** if it should exist:
   - Ask AI: "Create a brand voice document"
   - Or use new-document.sh

4. **Mark as optional** if not critical:
   ```yaml
   optional: true  # Add this to context definition
   ```

---

### Issue: "Frontmatter validation failed"

**Symptom:** Quick-validate.sh shows errors

**Common errors:**

**Missing required fields:**
```
✗ Missing: type
```
**Solution:** Add `type: guide` (or appropriate type)

**Invalid date format:**
```
✗ Invalid date format
```
**Solution:** Use YYYY-MM-DD format (2025-10-16)

**Malformed tags:**
```
✗ Tags must be array
```
**Solution:** Use `tags: [tag1, tag2]` not `tags: tag1, tag2`

**Quick fix:**
```bash
# AI automatically fixes validation errors
# Just re-save the document and AI will correct it
```

---

### Issue: "Scripts not executable"

**Symptom:** Permission denied when running scripts

**Solution:**
```bash
# Make all scripts executable
chmod +x scripts/*.sh

# Or use install script
./scripts/install-scripts.sh
```

---

### Issue: "Tier 1 health check fails"

**Symptom:** check-tier1-health.sh reports failures

**Common causes:**

**.cursorrules file missing:**
```bash
# Check if file exists
ls -la .cursorrules

# If missing, you need to compile it (Phase 4)
# For now, this is expected (pre-compilation)
```

**Tier 1 section incomplete:**
- May indicate corrupted .cursorrules
- Restore from backup:
  ```bash
  cp .archive/cursorrules-unlocks/cursorrules-[timestamp].bak .cursorrules
  chmod 444 .cursorrules
  ```

**Missing documentation files:**
- Create missing files
- See knowledge/governance/ for expected files

---

### Issue: "Context overflow in workflow"

**Symptom:** Workflow fails with "context too large" error

**Causes:**
- Context files are too large (>2000 lines each)
- Too many required_contexts loaded simultaneously
- Total assembled prompt exceeds token limit

**Solutions:**

1. **Reduce file sizes:**
   - Split large files into smaller, focused documents
   - Use only relevant sections

2. **Mark contexts as optional:**
   ```yaml
   optional: true  # Large context that's nice-to-have
   ```

3. **Split into multiple workflows:**
   - Create workflow 1: Analyze and summarize
   - Create workflow 2: Draft using summary

4. **Use summarization:**
   - Create a summary document first
   - Reference summary in workflow instead of full document

---

### Issue: "Broken links detected"

**Symptom:** check-broken-links.sh reports broken links

**Solution:**

1. **Run the check to see details:**
   ```bash
   ./scripts/check-broken-links.sh
   ```

2. **For each broken link:**
   - Option A: Update link to correct path
   - Option B: Remove link if no longer relevant
   - Option C: Create the missing file

3. **Common fixes:**
   ```yaml
   # If file was moved:
   relations: ["old/path.md"]  # ❌
   relations: ["new/path.md"]  # ✅
   
   # If file was renamed:
   Update all references to new name
   ```

---

## Advanced Features

### Feature 1: Document Graph Navigation

**What:** Documents are linked via `relations` field, creating a knowledge graph

**How to use:**
```bash
# See what depends on a document
./scripts/check-dependencies.sh path/to/file.md

# Find orphan documents
./scripts/check-orphans.sh

# Rebuild graph
./scripts/rebuild-document-graph.sh
```

**Best practices:**
- Link related documents in frontmatter
- Create bidirectional links (A links to B, B links to A)
- Use relationships to create knowledge clusters

---

### Feature 2: Version Control & Time Travel

**What:** Every document can have multiple archived versions

**How to use:**
```bash
# Archive before editing
./scripts/archive-document-version.sh archive file.md

# See version history
./scripts/archive-document-version.sh list file.md

# Restore old version
./scripts/archive-document-version.sh restore .archive/backup.md file.md
```

**Automatic archiving:**
- AI archives documents before major edits (via safe-document-edit.sh)
- Archives organized by date
- Kept for 30 days (configurable)

---

### Feature 3: Context Layering

**What:** The AI loads context hierarchically based on your request

**Hierarchy:**
1. **Personal Context** - Your identity, voice, methodology
2. **Project Context** - Current project requirements
3. **Domain Expertise** - Relevant expert systems
4. **Task-Specific** - Templates, examples for this task

**Example:**
```
REQUEST: "Draft a proposal for a client"

AI LOADS:
1. personal-context/business/methodology.md (your approach)
2. projects/active/client-name/ (current project)
3. knowledge/expert-systems/proposal-expert/ (expertise)
4. templates/proposals/ (structure templates)

RESULT: Proposal in your style, for this project, using best practices
```

---

### Feature 4: Voice Dictation Optimization

**What:** Speak naturally, AI silently corrects and optimizes

**Corrections (automatic, never mentioned):**
- their/there/they're → correct form
- your/you're → correct form
- its/it's → correct form
- would of → would have
- Capitalization of names/products

**Optimization:**
- Vague requests → clarified intent
- "Update that thing" → identified from context
- Missing details → filled from workspace

**Example:**
```
YOU SAY:    "their working on the thing tomorrow"
AI HEARS:   "They're working on the thing tomorrow"
AI THINKS:  "thing" = email template (from recent context)
AI DOES:    Updates email template
AI SAYS:    "I've updated the email template" (no mention of corrections)
```

---

### Feature 5: Confidence Scoring

**What:** AI rates its confidence in every claim (0-100%)

**Scale:**
- **95-100%:** Verified with tools, multiple sources
- **80-95%:** Verified with tools, single source
- **60-80%:** Logical inference, reasonable assumptions
- **40-60%:** Educated guess, some uncertainty
- **<40%:** Speculation, AI will ask clarifying questions

**Example:**
```
AI: "Based on methodology.md:42, your discovery process follows
     MEDDIC framework. Confidence: 95% (documented in your business context)"
```

**Why it matters:** You know when to trust vs. verify.

---

## Maintenance & Health Checks

### Daily Maintenance

**Quick validation:** Automatic
- AI validates all created/modified documents
- Runs: `quick-validate.sh` after every file operation

**Backup:** At end of session
```bash
./scripts/auto-backup.sh
```

---

### Weekly Maintenance

**Health check:**
```bash
./scripts/automated-maintenance.sh
```

**Review:**
- Check maintenance report in logs/
- Fix any critical issues
- Address warnings

---

### Monthly Maintenance

**Full audit:**
```bash
# Tier 1 health
./scripts/check-tier1-health.sh

# Compliance audit
./scripts/audit-tier1-compliance.sh

# Broken links
./scripts/check-broken-links.sh

# Orphan documents
./scripts/check-orphans.sh
```

**Cleanup:**
```bash
# Purge old archives
./scripts/purge-old-versions.sh
```

---

### Quarterly Maintenance

**Full system review:**
1. Run all health checks
2. Review and update personal context
3. Archive completed projects
4. Update expert systems with new knowledge
5. Review and refine workflows
6. Update templates as needed

---

## Using WorkspaceOS Effectively

### Best Practices

**1. Document Everything**
- If it's worth knowing, document it
- Use templates for consistency
- Add frontmatter to every document
- Link related documents

**2. Use Workflows for Repetitive Tasks**
- Identify patterns in your work
- Create workflows for common tasks
- Refine templates based on results
- Build a library over time

**3. Build Expert Systems**
- Document your domain expertise
- Organize by topic/framework
- Reference from workflows
- Update as you learn

**4. Maintain Regularly**
- Run health checks weekly
- Fix issues promptly
- Keep knowledge current
- Archive completed work

**5. Personalize Deeply**
- Complete personalization wizard
- Update as your business evolves
- The more context, the better the AI responds
- Review and refine personal context quarterly

---

### Power User Tips

**Tip 1: Chain Workflows**
- Create workflows that use output of other workflows
- Example: Research → Summary → Blog Post

**Tip 2: Use Optional Contexts**
- Mark nice-to-have context as optional
- Workflows don't fail if context missing
- Gracefully degrade instead of error

**Tip 3: Create Domain-Specific Expert Systems**
- Go deep in your specialties
- Document frameworks, strategies, tactics
- Include examples and case studies
- Reference from multiple workflows

**Tip 4: Leverage Document Graph**
- Use `relations` field heavily
- Create knowledge clusters
- Navigate via connections
- Find related documents easily

**Tip 5: Voice-First Everything**
- Speak naturally, don't memorize commands
- AI corrects and optimizes automatically
- Ask clarifying questions if unsure
- Trust the system to understand intent

---

## Frequently Asked Questions

### About the System

**Q: What's the difference between Tier 1 and Tier 2?**

A: 
- **Tier 1:** Global OS foundation (locked, shared across all WorkspaceOS installations)
  - 5 core principles
  - 7-stage pipeline
  - Voice-first protocol
  - AI behavior rules
  
- **Tier 2:** WorkspaceOS-specific application layer (flexible, customizable)
  - Document-centric rules
  - Workflow orchestration
  - Personalization
  - Your customizations

**Q: Can I modify Tier 1 rules?**

A: Yes, but with caution:
1. Follow OS Change Control Protocol (see: knowledge/governance/os-change-control-policy.md)
2. Use `./scripts/unlock-cursorrules.sh --confirm`
3. Make changes carefully
4. Validate: `./scripts/quick-validate.sh .cursorrules`
5. Test thoroughly
6. Re-lock: `chmod 444 .cursorrules`
7. Document in logs/os-changes.log

**Q: How do workflows differ from templates?**

A:
- **Templates:** Static starting points (fill in the blanks)
- **Workflows:** Dynamic execution (AI assembles context and runs)

Templates are for structure. Workflows are for automation.

**Q: Can I use this without voice/dictation?**

A: Yes! Voice-first doesn't mean voice-only.
- Type naturally in conversational style
- AI still optimizes and understands
- All features work the same

---

### About Workflows

**Q: How many workflows can I create?**

A: Unlimited. Create as many as you need for your work patterns.

**Q: Can workflows call other workflows?**

A: Not in v2.0.2. Planned for v2.1+.

**Q: What's the maximum context size for a workflow?**

A:
- Per file: 2000 lines (auto-truncated if larger)
- Total: ~80,000 tokens (depends on model)
- Overflow: AI attempts summarization, or fails gracefully

**Q: Can I share workflows with others?**

A: Yes! Workflows are just markdown files.
- Export workflows from /workflows/ directory
- Share with team members
- They copy to their /workflows/ directory
- Ensure they have required context files

---

### About Documents

**Q: What happens if I don't add frontmatter?**

A:
- AI will warn you
- Validation will fail
- AI can auto-generate frontmatter if you ask
- Document may be treated as orphan

**Q: Can I use different frontmatter fields?**

A: Yes, required fields are minimum:
- type, status, created, updated, tags
- Add custom fields as needed
- Standard fields ensure compatibility

**Q: How long are documents kept in archive?**

A: Default: 30 days
- Configurable in purge-old-versions.sh
- Can be changed per your needs
- Recent versions always kept

---

### About Scripts

**Q: Do I need to run scripts manually?**

A: Usually no:
- AI runs validation scripts automatically
- Health checks can be scheduled (cron)
- Backup can be automatic
- Ask AI to run scripts: "Run a health check"

**Q: What if a script fails?**

A:
- Scripts have built-in error handling
- Clear error messages
- Suggestions for fixes
- Logs errors to logs/errors/

**Q: Can I modify scripts?**

A: Yes, but:
- Scripts are part of OS core
- Back up before modifying
- Test thoroughly
- Consider if customization should be in workflow instead

---

## Getting Help

### When You're Stuck

**Just ask the AI:**
- "How do I create a workflow?"
- "What's the best way to organize this?"
- "Why did that fail?"
- "Show me an example of..."

**The AI will:**
- Reference this guide
- Provide contextual answer
- Show examples from your workspace
- Walk you through step-by-step

### Resources

**Core Documentation:**
- `knowledge/governance/TIER-1-ARCHITECTURE.md` - Core OS specification
- `knowledge/governance/TIER-2-WORKSPACEOS-ARCHITECTURE.md` - Application layer
- `knowledge/governance/ORCHESTRATION-ENGINE-SPECIFICATION.md` - Workflow system
- This file (SYSTEM-GUIDE.md) - Complete reference

**Quick References:**
- `docs/QUICK-REFERENCE.md` - Common commands
- `docs/USER-GUIDE.md` - User-focused guide
- `scripts/show-core-principles.sh` - Display core principles

### Support Workflow

1. **Check this guide** first (ask AI to search it)
2. **Run health check** to identify issues
3. **Review logs** for error details
4. **Check recent changes** (what changed before issue?)
5. **Restore from backup** if needed
6. **Ask AI** for troubleshooting help

---

## Appendix A: Complete Script Reference

**Quick reference for all 35 scripts:**

### System Core (10)
| Script | Purpose | Usage |
|--------|---------|-------|
| archive-document-version.sh | Version control for documents | `./scripts/archive-document-version.sh [archive\|list\|restore]` |
| audit-tier1-compliance.sh | 14-point Tier 1 compliance audit | `./scripts/audit-tier1-compliance.sh` |
| auto-backup.sh | Git backup with health check | `./scripts/auto-backup.sh` |
| automated-maintenance.sh | 10-check health monitoring | `./scripts/automated-maintenance.sh` |
| backup-critical-docs.sh | Backup CRITICAL-status docs | `./scripts/backup-critical-docs.sh [all\|file\|list\|restore]` |
| check-broken-links.sh | Find broken internal links | `./scripts/check-broken-links.sh [directory]` |
| check-dependencies.sh | Show document dependencies | `./scripts/check-dependencies.sh <file>` |
| check-orphans.sh | Find orphan documents | `./scripts/check-orphans.sh` |
| check-os-changes.sh | Detect unauthorized Tier 1 changes | `./scripts/check-os-changes.sh` |
| check-tier1-health.sh | Verify Tier 1 integrity | `./scripts/check-tier1-health.sh` |

### Validation (7)
| Script | Purpose | Usage |
|--------|---------|-------|
| post-creation-validation.sh | Validate after creation | `./scripts/post-creation-validation.sh <file>` |
| post-modification-validation.sh | Validate after edit | `./scripts/post-modification-validation.sh <file>` |
| quick-validate.sh | Fast frontmatter check (<2sec) | `./scripts/quick-validate.sh <file>` |
| validate-frontmatter.sh | Detailed frontmatter validation | `./scripts/validate-frontmatter.sh <file>` |
| validate-tier1-integration.sh | Test Tier 1 + Tier 2 | `./scripts/validate-tier1-integration.sh` |
| validate-timestamps.sh | Check timestamp consistency | `./scripts/validate-timestamps.sh` |
| check-github-mcp.sh | Verify GitHub MCP setup | `./scripts/check-github-mcp.sh` |

### Setup & Utilities (8)
| Script | Purpose | Usage |
|--------|---------|-------|
| create-folders.sh | Create 120+ folder structure | `./scripts/create-folders.sh` |
| create-package.sh | Build distributable package | `./scripts/create-package.sh [options]` |
| deploy.sh | Full OS deployment | `./scripts/deploy.sh` |
| generate-readme.sh | Auto-generate README files | `./scripts/generate-readme.sh <folder>` |
| install-scripts.sh | Make scripts executable | `./scripts/install-scripts.sh` |
| new-document.sh | Interactive document creator | `./scripts/new-document.sh` |
| show-core-principles.sh | Display 5 core principles | `./scripts/show-core-principles.sh` |
| unlock-cursorrules.sh | Safely unlock .cursorrules | `./scripts/unlock-cursorrules.sh --confirm` |

### User Tools (7)
| Script | Purpose | Usage |
|--------|---------|-------|
| personalize.sh | Basic personalization wizard | `./scripts/personalize.sh` |
| personalize-enhanced.sh | Enhanced personalization | `./scripts/personalize-enhanced.sh` |
| safe-document-edit.sh | Archive before editing | `./scripts/safe-document-edit.sh <file>` |
| search-docs.sh | Search workspace documents | `./scripts/search-docs.sh <query>` |
| purge-old-versions.sh | Clean up old archives | `./scripts/purge-old-versions.sh` |
| rebuild-document-graph.sh | Rebuild document graph | `./scripts/rebuild-document-graph.sh` |
| verify-installation.sh | Post-install verification | `./scripts/verify-installation.sh` |

### Testing (3)
| Script | Purpose | Usage |
|--------|---------|-------|
| run-tests.sh | Run unit tests | `./scripts/run-tests.sh` |
| run-integration-tests.sh | Run integration tests | `./scripts/run-integration-tests.sh` |
| test-all-scripts.sh | Test all scripts | `./scripts/test-all-scripts.sh` |

---

## Appendix B: Frontmatter Field Reference

### Required Fields

| Field | Type | Format | Example |
|-------|------|--------|---------|
| type | string | Predefined values | `type: guide` |
| status | string | active\|draft\|archived\|deprecated | `status: active` |
| created | date | YYYY-MM-DD | `created: 2025-10-16` |
| updated | date | YYYY-MM-DD | `updated: 2025-10-16` |
| tags | array | [tag1, tag2] | `tags: [workflow, automation]` |

### Optional but Recommended Fields

| Field | Type | Format | Example |
|-------|------|--------|---------|
| relations | array | [file.md, file2.md] | `relations: ["guide.md", "spec.md"]` |
| summary | string | One sentence | `summary: "Complete guide to workflows"` |
| purpose | string | Detailed explanation | `purpose: "Document the..."` |

### Valid Type Values

- `architecture` - System design documents
- `guide` - How-to documentation
- `documentation` - General documentation
- `decision` - Architecture/design decisions
- `status` - Progress reports, status updates
- `research` - Research notes, findings
- `specification` - Technical specifications
- `template` - Template files
- `other` - Anything else

### Valid Status Values

- `active` - Current, in-use document
- `draft` - Work in progress, not final
- `archived` - Old but kept for reference
- `deprecated` - Superseded by newer document

---

## Appendix C: Keyboard Shortcuts & Commands

### Quick Commands

**Via AI (natural language):**
```
"Create a new document"
"Run health check"
"Show me workflows"
"Backup the workspace"
"Search for [topic]"
"Create a workflow for [task]"
```

### Via Terminal

```bash
# Daily operations
./scripts/auto-backup.sh                    # Backup
./scripts/quick-validate.sh <file>          # Validate
./scripts/new-document.sh                   # New doc

# Weekly maintenance
./scripts/automated-maintenance.sh          # Health check

# Workflow operations
ls -la workflows/                           # List workflows
cat workflows/draft-linkedin-post.md        # View workflow

# Troubleshooting
./scripts/check-broken-links.sh             # Find broken links
./scripts/check-tier1-health.sh             # Check Tier 1
./scripts/show-core-principles.sh           # Show principles
```

---

## Appendix D: Common Patterns

### Pattern 1: Create Content from Notes

**Workflow:** draft-[platform]-post-from-notes.md

**Usage:**
1. Create content pillar notes in assets/
2. Say: "Draft a [LinkedIn/blog/etc] post from my notes"
3. AI asks which notes
4. You provide path or paste content
5. AI generates post in your voice

**Files involved:**
- `personal-context/communication/brand-voice.md` (your voice)
- `knowledge/expert-systems/content-expert/` (strategy)
- Your notes (variable)

---

### Pattern 2: Structure Raw Input

**Workflow:** create-[type]-from-transcript.md

**Usage:**
1. Have raw input (meeting transcript, call notes, etc.)
2. Say: "Create meeting notes from transcript"
3. AI asks for raw input
4. You paste transcript
5. AI structures using template

**Files involved:**
- `templates/meetings/standard-meeting-notes.md` (structure)
- Your raw input (variable)

---

### Pattern 3: Apply Expertise to Analysis

**Workflow:** [expert]-analysis-of-[subject].md

**Usage:**
1. Have something to analyze (code, proposal, strategy)
2. Say: "Review this [code/proposal/etc]"
3. AI loads relevant expert system
4. AI applies expertise frameworks
5. Produces structured analysis

**Files involved:**
- `knowledge/expert-systems/[domain]-expert/` (expertise)
- Subject to analyze (variable)

---

## Version History

### v2.0.2 (2025-10-16) - Current

**Added:**
- Orchestration Engine Specification
- Workflow system with dynamic context assembly
- 35+ automation scripts
- Comprehensive system guide (this document)
- Enhanced personalization
- Three-tier validation system

**Improved:**
- Voice-first interaction protocol
- Evidence-first methodology
- Document-centric architecture

**Core:**
- Tier 1 Foundation v1.0.0 (locked)
- 7-stage processing pipeline
- 5 core principles

---

### v2.0.0 (2025-01-09)

**Initial release:**
- Tier 1/Tier 2 architecture
- Basic workflow support
- Core script library
- Document standards
- Personalization system

---

## Quick Reference Card

**Most Common Operations:**

| Task | Command |
|------|---------|
| Create document | "Create a new [type] document" |
| Run workflow | "[Workflow name/description]" |
| Health check | `./scripts/automated-maintenance.sh` |
| Backup | `./scripts/auto-backup.sh` |
| Personalize | `./scripts/personalize-enhanced.sh` |
| Show principles | `./scripts/show-core-principles.sh` |
| Validate file | `./scripts/quick-validate.sh <file>` |
| Archive doc | `./scripts/archive-document-version.sh archive <file>` |
| Search docs | "Search for [topic]" or `./scripts/search-docs.sh` |
| List workflows | "What workflows are available?" |

---

**End of System Guide**

**Status:** Complete  
**Version:** 2.0.2  
**Last Updated:** 2025-10-16  
**For:** All WorkspaceOS users

**This guide is AI-readable:** When you ask "How do I...", the AI references this document to provide detailed, contextual answers.

