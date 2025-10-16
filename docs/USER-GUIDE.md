---
type: user-guide
category: governance
status: complete
created: 2025-01-09
updated: 2025-01-09
tags: [user-guide, documentation, help, getting-started, reference]
purpose: Comprehensive user guide for Context Engineering OS
audience: end-users
---

# Context Engineering OS - User Guide

**Version:** 2.1.0
**Last Updated:** 2025-10-15
**Purpose:** Complete guide to using the Context Engineering Operating System

---

## TABLE OF CONTENTS

1. [What Is This?](#what-is-this)
2. [Quick Start](#quick-start)
3. [Core Concepts](#core-concepts)
4. [How It Works](#how-it-works)
5. [Getting Started](#getting-started)
6. [Daily Usage](#daily-usage)
7. [Scripts Reference](#scripts-reference)
8. [Folder Structure](#folder-structure)
9. [Personalization](#personalization)
10. [Troubleshooting](#troubleshooting)
11. [FAQ](#faq)
12. [Advanced Features](#advanced-features)
    - [Context Loading Intelligence](#context-loading-intelligence)
    - [Document Graph](#document-graph)
    - [Validation System](#validation-system)
    - [Document Version Control](#document-version-control)
    - [Search with Relevance Ranking](#search-with-relevance-ranking)

---

## WHAT IS THIS?

### The Simple Answer

**Context Engineering OS is an intelligent document management system that makes AI understand YOU.**

Instead of explaining yourself every time, the AI automatically knows:
- Your communication style
- Your business methodology
- Your working preferences
- Your expertise and background

### The Technical Answer

It's a **prompt-engineered operating system** that:
- Treats documents like code (validation, testing, version control)
- Automatically loads relevant context based on your task
- Maintains a knowledge graph of your information
- Provides intelligent document routing and management

### What Makes It Different

**Traditional AI:**
```
You: "Write a LinkedIn post"
AI: "What topic? What tone? What style?"
```

**With Context Engineering OS:**
```
You: "Write a LinkedIn post about AI automation"
AI: "I'll create a LinkedIn post about AI automation.

Loading your contexts:
- brand-voice.md (your professional-conversational tone)
- linkedin-expert/ (your LinkedIn strategy)
- ai-technology/ (your AI expertise)

Creating post in your voice..."
```

**The AI already knows you.**

---

## QUICK START

### 5-Minute Setup

**1. Install the OS**
```bash
./scripts/create-folders.sh    # Creates folder structure
```

**2. Personalize**
```bash
./scripts/personalize-enhanced.sh    # Interactive wizard
```

**3. Start Using**
```
You: "Create a proposal for a new client"
AI: [Automatically loads your methodology, brand voice, and proposal templates]
```

**That's it. The OS is now working for you.**

---

## CORE CONCEPTS

### 1. Documents = Code

**Every document is treated like source code:**
- Validation before saving
- Version control (git)
- Testing for correctness
- Cross-references like function calls

**Why?** Because documents program the AI's behavior.

### 2. Context Loading

**The AI automatically loads relevant contexts based on your task:**

**Example:**
```
Task: "Write an email to a client"

AI loads:
- brand-voice.md (your communication style)
- email-expert/ (email best practices)
- client-folder/ (client-specific info)
```

**You don't have to ask. It just knows.**

### 3. The Three Pillars

**1. DOCUMENTS = CODE**
- Rigorous document management
- Validation and testing
- Version control

**2. PROACTIVE, NOT REACTIVE**
- AI asks questions when uncertain
- Suggests improvements
- Anticipates needs

**3. ARTIFACTS ALWAYS**
- Never presents content in chat
- Always creates document files
- Iterate on artifacts, not conversation

---

## HOW IT WORKS

### The Intelligence System

**1. You State a Task**
```
"Create a LinkedIn post about sales prospecting"
```

**2. AI Identifies Task Type**
- Content creation
- LinkedIn post
- Sales topic

**3. AI Suggests Contexts**
```
Required:
- brand-voice.md (your voice)
- linkedin-expert/ (LinkedIn strategy)
- prospecting/ (prospecting knowledge)

Optional:
- social-selling/ (social selling tactics)
```

**4. You Approve**
```
"Load all contexts"
```

**5. AI Creates with Full Context**
- Knows your voice
- Knows your strategy
- Knows your expertise
- Creates in YOUR style

### The Knowledge Graph

**Your information is organized in a graph:**

```
personal-context/
├── brand-voice.md ──┐
├── methodology.md ──┼──> AI understands YOU
└── working-style.md ┘

knowledge/
├── expert-systems/ ──┐
├── research/ ────────┼──> AI has your KNOWLEDGE
└── best-practices/ ──┘

projects/
└── active/ ──────────────> AI knows your WORK
```

**Everything is connected. The AI navigates it automatically.**

---

## GETTING STARTED

### Step 1: Installation

**Run the folder creation script:**
```bash
./scripts/create-folders.sh
```

**This creates 146+ folders organized by:**
- Personal context (your info)
- Knowledge (your expertise)
- Projects (your work)
- Templates (reusable structures)
- Assets (generated content)
- Logs (system tracking)

**Time:** 30 seconds

---

### Step 2: Personalization

**Run the personalization wizard:**
```bash
./scripts/personalize-enhanced.sh
```

**The wizard collects:**

**Section 1: Core Identity**
- Name, role, business
- Industry, expertise

**Section 2: Communication Style**
- Tone (professional, casual, bold)
- Style (concise, detailed, narrative)
- Humor level

**Section 3: Business Information**
- Methodology/framework
- Target audience
- Services/offerings

**Section 4: Working Preferences**
- Working style (deep focus, iterative)
- Decision style (data-driven, intuitive)

**Features:**
- Skip any question (come back later)
- Progress tracking (see completion %)
- Todo list generated (what's missing)
- Can re-run to update

**Time:** 15-30 minutes (or skip and complete later)

---

### Step 3: Populate Knowledge

**Start adding your expertise:**

**Option A: Let AI Help**
```
You: "Document my approach to sales prospecting"
AI: "I'll create a research document. Where should it go?
     - knowledge/research/content-matrix/verticals/01-prospecting/
     - knowledge/best-practices/prospecting-guide.md
     
     Recommendation: Verticals (builds your content matrix)"
```

**Option B: Use Templates**
```bash
./scripts/new-document.sh
# Choose template
# Answer questions
# Document created with proper structure
```

**Option C: Manual Creation**
- Create markdown files in appropriate folders
- Add frontmatter (type, status, tags)
- Cross-reference related documents

**Start small. Build over time.**

---

## DAILY USAGE

### Common Tasks

#### Create Content

**LinkedIn Post:**
```
You: "Create a LinkedIn post about AI automation myths"

AI: "Loading contexts:
     - brand-voice.md (your tone)
     - linkedin-expert/ (strategy)
     - ai-technology/ (expertise)
     
     Creating post..."
```

**Email:**
```
You: "Draft an email to Client X about project status"

AI: "Loading contexts:
     - brand-voice.md (your voice)
     - projects/active/client-x/ (client info)
     - email-expert/ (email best practices)
     
     Drafting email..."
```

**Proposal:**
```
You: "Create a proposal for new client"

AI: "Loading contexts:
     - methodology.md (your approach)
     - proposal-template.md (structure)
     - brand-voice.md (tone)
     
     Creating proposal..."
```

---

#### Document Knowledge

**Research:**
```
You: "Document my research on LinkedIn algorithms"

AI: "I'll create a research document.
     Location: knowledge/research/content-matrix/horizontals/social-selling/
     
     Creating document with proper frontmatter..."
```

**Best Practice:**
```
You: "Document my email writing process"

AI: "I'll create a best practices guide.
     Location: knowledge/best-practices/email-writing.md
     
     Creating guide..."
```

---

#### Manage Projects

**New Project:**
```
You: "Start a new project for Acme Corp"

AI: "Creating project structure:
     projects/active/acme-corp/
     ├── README.md (overview)
     ├── requirements.md (what they need)
     └── notes/ (ongoing notes)
     
     Project created."
```

**Project Note:**
```
You: "Add meeting notes for Acme Corp"

AI: "Creating meeting notes:
     projects/active/acme-corp/notes/meeting-2025-01-09.md
     
     Using meeting-notes template..."
```

---

### The AI Knows When to Load Context

**You don't have to ask. It's automatic.**

**Examples:**

**"Write a blog post"**
→ Loads: brand-voice, blog-template, relevant expertise

**"Create a proposal"**
→ Loads: methodology, proposal-template, brand-voice

**"Draft an email"**
→ Loads: brand-voice, email-expert, client-info (if mentioned)

**"Document research"**
→ Loads: research-template, related expert-systems

**The AI is contextually aware.**

---

## SCRIPTS REFERENCE

### Essential Scripts

#### personalize-enhanced.sh
**Purpose:** Personalize the OS with your information

**Usage:**
```bash
./scripts/personalize-enhanced.sh
```

**Features:**
- Interactive wizard
- Skip any question/section
- Progress tracking
- Todo list generation
- Re-run to update

**When to use:** First time setup, or to update your info

---

#### new-document.sh
**Purpose:** Create new documents from templates

**Usage:**
```bash
./scripts/new-document.sh
```

**Features:**
- Choose from templates
- Guided creation
- Proper frontmatter
- Correct location

**When to use:** Creating structured documents

---

#### search-docs.sh
**Purpose:** Search all documents with relevance ranking

**Usage:**
```bash
./scripts/search-docs.sh "search term"
./scripts/search-docs.sh --tag linkedin "content strategy"
./scripts/search-docs.sh --status active "protocol"
```

**Features:**
- Relevance ranking (title > tag > summary > content)
- Filter by tag, status, type
- Context display
- Fast search

**When to use:** Finding documents, researching topics

---

#### validate-frontmatter.sh
**Purpose:** Validate document frontmatter

**Usage:**
```bash
./scripts/validate-frontmatter.sh personal-context/
./scripts/validate-frontmatter.sh knowledge/
```

**Features:**
- Checks required fields
- Validates date formats
- Checks status values
- Clear error messages

**When to use:** After creating/editing documents

---

#### auto-backup.sh
**Purpose:** Automatic git backup with health check

**Usage:**
```bash
./scripts/auto-backup.sh
```

**Features:**
- Runs health check first
- Stages all changes
- Generates commit message
- Pushes to remote (if configured)

**When to use:** End of work session, after major changes

---

#### archive-document-version.sh
**Purpose:** Archive documents before modification with automatic version control

**Voice Commands:**
- "Archive this document before I make changes"
- "What versions of this file exist?"
- "Revert to the previous version"
- "Show me all versions of [filename]"

**Usage:**
```bash
# Archive a document
./scripts/archive-document-version.sh archive <file-path>

# List all versions
./scripts/archive-document-version.sh list <file-path>

# Restore a version
./scripts/archive-document-version.sh restore <archive-path> <file-path>
```

**Features:**
- Automatic timestamped backups
- Organized by date (easy to find)
- Simple restore capability
- No file clutter (auto-purges old versions)
- Works with any document

**When to use:** Before AI edits any document, or when you want to save a snapshot

**Example:**
```
You: "I want to make changes to the proposal, but save the current version first"
AI: "Archiving current version... Done! Archived to .archive/document-versions/2025-10-15/"
```

---

#### safe-document-edit.sh
**Purpose:** Safely edit documents with automatic version control

**Voice Commands:**
- "Safely edit [filename]"
- "I want to change [filename] but keep the old version"
- "Edit this document with version control"

**Usage:**
```bash
./scripts/safe-document-edit.sh <file-path>
```

**What it does:**
1. Archives current version automatically
2. Shows file information
3. Confirms safety net is active
4. Lists recent versions for easy revert
5. Ready for AI to make changes

**Features:**
- One command for safe editing
- Automatic archiving
- Shows recent versions
- Provides revert instructions
- Works with AI workflow

**When to use:** Before any significant document changes

**Example:**
```
You: "I want to edit the proposal"
AI: "Running safe edit... Version archived. You can now make changes.
     If you need to revert, just say 'show me versions of proposal'"
```

---

#### purge-old-versions.sh
**Purpose:** Automatically clean up old document versions

**Voice Commands:**
- "Clean up old versions"
- "How much space are archived versions using?"
- "Purge versions older than 7 days"

**Usage:**
```bash
# Use default retention (7 days)
./scripts/purge-old-versions.sh

# Custom retention period
RETENTION_DAYS=14 ./scripts/purge-old-versions.sh
```

**Features:**
- Removes versions older than retention period
- Default: 7 days (configurable)
- Logs all purge operations
- Shows summary of what was removed
- Prevents archive bloat

**When to use:** Runs automatically, or manually when archive grows large

**Example:**
```
You: "Clean up old document versions"
AI: "Purging versions older than 7 days... Removed 3 date folders, freed 25MB"
```

---

#### automated-maintenance.sh
**Purpose:** Comprehensive system health check

**Usage:**
```bash
./scripts/automated-maintenance.sh
```

**Features:**
- 10 health checks
- Generates markdown report
- Identifies issues
- Provides recommendations

**Checks:**
1. Orphan documents
2. Broken links
3. Frontmatter compliance
4. Stale documents
5. Naming conventions
6. Folder structure
7. README presence
8. Git status
9. Disk space
10. Script executability

**When to use:** Weekly, or when things feel off

---

### All Scripts

**Backup & Maintenance:**
- `auto-backup.sh` - Automatic git backup
- `automated-maintenance.sh` - System health check
- `backup-critical-docs.sh` - Backup critical documents

**Validation:**
- `validate-frontmatter.sh` - Validate frontmatter
- `validate-timestamps.sh` - Validate timestamps
- `check-broken-links.sh` - Find broken links
- `check-dependencies.sh` - Show dependencies
- `check-orphans.sh` - Find orphan documents
- `post-creation-validation.sh` - Validate after creation
- `post-modification-validation.sh` - Validate after modification

**Document Management:**
- `new-document.sh` - Create new document
- `generate-readme.sh` - Generate README
- `rebuild-document-graph.sh` - Rebuild document graph
- `search-docs.sh` - Search documents

**Infrastructure:**
- `create-folders.sh` - Create folder structure
- `deploy.sh` - Deploy OS
- `install-scripts.sh` - Install scripts
- `verify-installation.sh` - Verify installation

**Testing:**
- `run-tests.sh` - Run tests
- `run-integration-tests.sh` - Integration tests
- `test-all-scripts.sh` - Test all scripts

**Personalization:**
- `personalize-enhanced.sh` - Personalization wizard

---

## FOLDER STRUCTURE

### Overview

```
context-engineering-os/
├── personal-context/     # YOUR information
├── knowledge/            # YOUR expertise
├── projects/             # YOUR work
├── templates/            # Reusable structures
├── assets/               # Generated content
├── logs/                 # System tracking
├── scripts/              # Automation
└── .archive/             # Old content
```

---

### personal-context/

**Your personal information that makes AI understand YOU.**

```
personal-context/
├── core-identity/
│   └── professional-journey.md    # Your background
├── communication/
│   └── brand-voice.md             # Your voice
├── business/
│   └── methodology.md             # Your approach
└── preferences/
    └── working-style.md           # Your preferences
```

**When AI needs to know about YOU, it loads these.**

---

### knowledge/

**Your expertise and knowledge base.**

```
knowledge/
├── research/
│   └── content-matrix/
│       ├── verticals/      # Sales stages (13 stages)
│       └── horizontals/    # Cross-cutting topics (5 areas)
├── expert-systems/         # Deep expertise (5 experts)
├── best-practices/         # How-to guides
├── methodologies/          # Your frameworks
└── governance/             # System intelligence
```

**When AI needs your EXPERTISE, it loads these.**

---

### projects/

**Your active and archived work.**

```
projects/
├── active/
│   ├── client-a/
│   ├── client-b/
│   └── internal-project/
└── archive/
    └── completed-projects/
```

**When AI needs PROJECT context, it loads these.**

---

### templates/

**Reusable document structures.**

```
templates/
├── documents/
│   ├── document-template.md
│   ├── meeting-notes-template.md
│   ├── research-template.md
│   ├── status-template.md
│   └── decision-template.md
├── posts/
│   ├── linkedin-post-template.md
│   └── twitter-post-template.md
└── emails/
    └── email-template.md
```

**When creating documents, AI uses these.**

---

### assets/

**Generated content (emails, posts, proposals).**

```
assets/
├── emails/
├── linkedin-posts/
├── blog-posts/
├── proposals/
├── case-studies/
└── presentations/
```

**Where AI saves generated content.**

---

## PERSONALIZATION

### The Personalization Wizard

**Run:**
```bash
./scripts/personalize-enhanced.sh
```

### What It Does

**Collects 4 sections of information:**

1. **Core Identity**
   - Name, role, business
   - Industry, expertise

2. **Communication Style**
   - Tone, style, humor

3. **Business Information**
   - Methodology, target audience
   - Services/offerings

4. **Working Preferences**
   - Working style, decision style

**Generates 5 files:**
1. `professional-journey.md`
2. `brand-voice.md`
3. `methodology.md`
4. `working-style.md`
5. `PERSONALIZATION-PROGRESS.md` (progress report)

**Updates:**
- `.cursorrules` (with your info)

---

### Skip and Come Back

**You can skip any question or section:**

```
What's your full name? (or 'skip' to skip): skip
⊘ Skipped
```

**Complete this section now? (y/n/skip) [y]: skip**
```
⊘ Section skipped - you can complete it later
```

**Run again to complete:**
```bash
./scripts/personalize-enhanced.sh
# Choose "Update existing"
# Complete skipped sections
```

---

### Progress Tracking

**See your completion status:**

```
Completion: 67% (8/12 fields)
Sections: 3/4 complete
```

**Progress report generated:**
- `PERSONALIZATION-PROGRESS.md`
- Shows what's complete
- Shows what's missing
- Prioritized todo list

---

### Todo List

**HIGH PRIORITY** (Required)
- Missing required fields
- Core personalization

**MEDIUM PRIORITY** (Enhances AI)
- Language patterns
- Writing examples
- Expanded details

**LOW PRIORITY** (Nice to have)
- Future vision
- Case studies
- Additional preferences

---

## TROUBLESHOOTING

### Common Issues

#### "AI doesn't know my voice"

**Solution:** Complete personalization
```bash
./scripts/personalize-enhanced.sh
```

Make sure to complete:
- Section 2: Communication Style
- Add examples to brand-voice.md

---

#### "AI suggests wrong contexts"

**Solution:** Check document organization

1. Verify documents are in correct folders
2. Check frontmatter is complete
3. Add cross-references between related documents
4. Run validation:
```bash
./scripts/validate-frontmatter.sh .
```

---

#### "Documents have errors"

**Solution:** Run validation
```bash
./scripts/validate-frontmatter.sh .
./scripts/check-broken-links.sh .
./scripts/check-orphans.sh .
```

Fix reported issues.

---

#### "System feels slow"

**Solution:** Run maintenance
```bash
./scripts/automated-maintenance.sh
```

Check the report for issues.

---

#### "Lost track of what's where"

**Solution:** Use search
```bash
./scripts/search-docs.sh "topic"
```

Or rebuild document graph:
```bash
./scripts/rebuild-document-graph.sh
```

---

### Getting Help

**Ask the AI:**
```
"How do I [task]?"
"What's the best way to [goal]?"
"Where should I put [content]?"
```

**The AI will reference this guide and help you.**

**Check logs:**
```
logs/maintenance-reports/
logs/errors/
```

**Run health check:**
```bash
./scripts/automated-maintenance.sh
```

---

## FAQ

### General Questions

**Q: What is Context Engineering OS?**
A: An intelligent document management system that makes AI understand you through automatic context loading and prompt engineering.

**Q: How is this different from just using AI?**
A: The AI automatically knows your voice, expertise, and preferences. You don't have to explain yourself every time.

**Q: Do I need to be technical?**
A: No. The personalization wizard is interactive and user-friendly. Scripts handle the technical parts.

**Q: How long does setup take?**
A: 15-30 minutes for personalization. You can skip sections and complete later.

**Q: Can I use this with any AI?**
A: It's designed for Cursor/Claude, but the concepts work with any AI that supports context loading.

---

### Usage Questions

**Q: How does the AI know which contexts to load?**
A: It identifies your task type and suggests relevant contexts based on folder structure and document relationships.

**Q: Can I skip personalization?**
A: Yes, but the AI won't know your voice or preferences. Personalization makes it much more effective.

**Q: What if I don't have information for a section?**
A: Skip it! You can complete it later. The wizard tracks progress and generates a todo list.

**Q: How do I update my personalization?**
A: Run `./scripts/personalize-enhanced.sh` again and choose "Update existing."

**Q: Where should I put my documents?**
A: Ask the AI! It will suggest the best location based on document type and purpose.

---

### Technical Questions

**Q: What's frontmatter?**
A: Metadata at the top of documents (type, status, tags, etc.). It helps the AI understand and organize documents.

**Q: Do I need to use git?**
A: Recommended but not required. Git provides version control and backup.

**Q: Can I customize the folder structure?**
A: Yes, but it's designed to work as-is. Customization may require updating scripts and .cursorrules.

**Q: What if a script fails?**
A: Check the error message. Most scripts have clear error handling. Run `./scripts/automated-maintenance.sh` to diagnose.

**Q: How do I backup my data?**
A: Run `./scripts/auto-backup.sh` regularly. It commits to git and pushes to remote (if configured).

---

## ADVANCED FEATURES

### Context Loading Intelligence

**The AI uses sophisticated context loading:**

**Required vs Optional:**
- Required: Essential for the task
- Optional: Enhances quality

**Trade-off Explanation:**
- Loading all = comprehensive but slower
- Loading required = faster but might miss nuances

**User Control:**
- AI suggests contexts
- You approve
- AI proceeds with full context

---

### Document Graph

**All documents are connected in a graph:**

**Cross-references:**
```yaml
related:
  - /path/to/related-doc.md
  - /path/to/another-doc.md
```

**The AI navigates this graph automatically.**

**Rebuild graph:**
```bash
./scripts/rebuild-document-graph.sh
```

---

### Validation System

**7 validation scripts ensure quality:**

1. Frontmatter validation
2. Timestamp validation
3. Broken link detection
4. Dependency checking
5. Orphan detection
6. Post-creation validation
7. Post-modification validation

**Plus automated maintenance with 10 health checks.**

---

### Document Version Control

**Every document edit can be versioned automatically:**

**The Problem Solved:**
- Unlike Claude artifacts (which maintain version history in chat)
- When AI edits files directly, versions can be lost
- Need easy revert without Git complexity
- Need automatic cleanup to prevent clutter

**How It Works:**

**1. Before Any Edit:**
```
You: "Edit the proposal document"
AI: "Archiving current version first...
     ✓ Archived to .archive/document-versions/2025-10-15/
     Now making your changes..."
```

**2. Version Storage:**
```
.archive/document-versions/
├── 2025-10-15/
│   ├── assets-proposal-143022.md  ← 2:30 PM version
│   └── assets-proposal-150334.md  ← 3:03 PM version
├── 2025-10-14/
│   └── assets-proposal-181205.md  ← Yesterday's version
```

**3. Easy Revert:**
```
You: "I don't like the changes, show me previous versions"
AI: "Here are the versions:
     - 2025-10-15 15:03:34 (45K) - Latest
     - 2025-10-15 14:30:22 (42K) - Before changes
     - 2025-10-14 18:12:05 (40K) - Yesterday
     
     Which would you like to restore?"

You: "The 2:30 PM one"
AI: "Restoring version from 14:30:22... Done!
     Your current version is now archived too (just in case)"
```

**4. Automatic Cleanup:**
```
You: "Are old versions taking up space?"
AI: "Checking... You have 15MB of archived versions.
     Versions older than 7 days are auto-purged.
     Most recent purge removed 3 folders (12 days old)."
```

**Voice Commands:**
- "Archive this document before editing"
- "What versions of [file] exist?"
- "Revert to the previous version"
- "Show me all versions from yesterday"
- "Clean up old versions"
- "How much space are archived versions using?"

**Key Features:**
- ✅ Automatic archiving before AI edits
- ✅ Organized by date (easy to find)
- ✅ Simple restore (one command)
- ✅ Auto-purge old versions (default 7 days)
- ✅ No Git overhead
- ✅ Works with any document
- ✅ AI-integrated workflow

**Scripts:**
- `archive-document-version.sh` - Archive, list, restore
- `safe-document-edit.sh` - Safe editing wrapper
- `purge-old-versions.sh` - Cleanup old versions

**Configuration:**
```bash
# Change retention period (default 7 days)
export RETENTION_DAYS=14  # Keep for 14 days
```

**Best Practice:**
The AI should automatically archive before any significant document change. You never need to think about it - just say "revert" if you don't like changes.

---

### Search with Relevance Ranking

**Search prioritizes:**
1. Title matches (highest)
2. Tag matches
3. Summary matches
4. Content matches (lowest)

**Filter by:**
- Tag
- Status
- Type

**Example:**
```bash
./scripts/search-docs.sh --tag linkedin "content strategy"
```

---

### Automated Maintenance

**10 comprehensive checks:**
1. Orphan documents
2. Broken links
3. Frontmatter compliance
4. Stale documents (90+ days)
5. Naming conventions
6. Folder structure
7. README presence
8. Git status
9. Disk space
10. Script executability

**Generates markdown report with:**
- Executive summary
- Detailed findings
- Action items
- Recommendations

---

## GETTING THE MOST OUT OF THE OS

### Best Practices

**1. Complete Personalization**
- The more the AI knows about you, the better it works
- Add examples to brand-voice.md
- Expand methodology.md with your approach

**2. Organize Consistently**
- Use the folder structure as designed
- Add proper frontmatter to all documents
- Cross-reference related documents

**3. Run Maintenance Regularly**
- Weekly: `./scripts/automated-maintenance.sh`
- After major changes: `./scripts/auto-backup.sh`
- When things feel off: Run validation scripts

**4. Build Knowledge Over Time**
- Start small
- Add expertise as you work
- Document your learnings
- Build expert systems gradually

**5. Trust the AI**
- It knows your voice
- It knows your expertise
- It suggests the right contexts
- Let it help you

---

### Power User Tips

**1. Use Search Extensively**
```bash
./scripts/search-docs.sh "topic"
```

**2. Create Templates for Common Tasks**
- Email templates
- Post templates
- Document templates

**3. Build Expert Systems**
- 25,000+ words per expert
- Comprehensive coverage
- Cross-referenced

**4. Leverage the Content Matrix**
- Verticals: Sales stages
- Horizontals: Cross-cutting topics
- Intersection: Specific expertise

**5. Automate with Scripts**
- Create custom scripts
- Integrate with workflows
- Use cron for scheduled tasks

---

## CONCLUSION

**Context Engineering OS makes AI understand YOU.**

**Key Benefits:**
- AI knows your voice automatically
- Loads relevant context based on task
- Treats documents like code (rigorous)
- Intelligent document management
- Comprehensive validation
- Automated maintenance

**Get Started:**
1. Run `./scripts/create-folders.sh`
2. Run `./scripts/personalize-enhanced.sh`
3. Start using: "Create a [content type]"

**The AI will handle the rest.**

---

## QUICK REFERENCE

### Essential Commands

```bash
# Setup
./scripts/create-folders.sh
./scripts/personalize-enhanced.sh

# Daily Use
./scripts/new-document.sh
./scripts/search-docs.sh "topic"
./scripts/auto-backup.sh

# Maintenance
./scripts/automated-maintenance.sh
./scripts/validate-frontmatter.sh .

# Help
# Just ask the AI: "How do I [task]?"
```

---

## SUPPORT

**Ask the AI:**
- "How do I [task]?"
- "Where should I put [content]?"
- "What's the best way to [goal]?"

**The AI references this guide automatically.**

**Check Documentation:**
- This guide (USER-GUIDE.md)
- Intelligence documents (knowledge/governance/)
- Script headers (scripts/*.sh)

**Run Diagnostics:**
```bash
./scripts/automated-maintenance.sh
```

---

**Welcome to Context Engineering OS. Let's build something exceptional.**
