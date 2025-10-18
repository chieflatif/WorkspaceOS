# WorkspaceOS v2.1.1

**The First Operating System for AI Workspaces**

---

## What is WorkspaceOS?

WorkspaceOS is an operating system layer that sits between you and AI, orchestrating your knowledge, documents, and workflows. It's not a tool—it's a complete OS for managing AI-powered work.

### Key Features

✅ **Workflow Orchestration** - Create "custom GPTs on the fly" using workflow blueprints  
✅ **Document-Centric** - Everything is documented, searchable, and compounds over time  
✅ **Voice-First** - Natural language interaction with silent optimization  
✅ **Evidence-Based** - Every claim backed by evidence, no guessing  
✅ **35+ Automation Scripts** - Comprehensive script library for all operations  
✅ **Personalization** - System adapts to your style, voice, and methodology  
✅ **Dual-System Support** - Works seamlessly with VibeOS in same Cursor instance  

---

## Quick Install

```bash
# Extract the package
tar -xzf WorkspaceOS-v2.1.1.tar.gz
cd workspaceos-v2.1.1

# Run installer
./install.sh

# Follow the shared User Rules setup
# (2 minutes - installer will guide you)

# (Optional) Personalize the system
./scripts/personalize-enhanced.sh
```

**Installation time:** ~3 minutes (includes User Rules setup)  
**Personalization time:** 15-30 minutes (optional, can skip questions)

---

## What's New in v2.1.1

### 🎉 Shared User Rules for Dual-System Support

**Major Enhancement:** WorkspaceOS now uses shared User Rules that are compatible with VibeOS!

**What this means:**
- ✅ Run both WorkspaceOS and VibeOS in the same Cursor instance
- ✅ Automatic context switching based on project type
- ✅ No manual rule changes needed between systems
- ✅ Maintains 85-90% compliance (acceptable trade-off)

**Technical Details:**
- User Rules updated from 7 system-specific to 8 shared rules
- Rules are domain-neutral but behavior-specific
- CASCADE architecture interprets rules based on context
- In WorkspaceOS: Document validation, knowledge graphs (no TDD)
- In VibeOS: Test-driven development, quality gates

**Compatibility:**
- Works with VibeOS v1.0.2+
- Full backward compatibility with existing WorkspaceOS projects
- All core features remain intact

**Trade-off:**
- Slightly lower compliance (85-90% vs 90-95% previously)
- In exchange: Seamless dual-system usage without VM or IDE switching

---

## What's New in v2.0.2

### Context Orchestration Engine
- Dynamic workflow system
- Workflow blueprints combine context, prompts, and (future) tools
- "Custom GPTs on the fly" - create powerful automations without coding
- Complete 850-line specification with algorithms

### Comprehensive Documentation
- **SYSTEM-GUIDE.md:** 2,417 lines complete reference
- **START-HERE.md:** Quick start guide for new users
- All features documented with examples
- Troubleshooting guide included

### Production-Ready Script Library
- 35+ automation scripts
- Fully audited (35/35 passed)
- Zero critical issues found
- All scripts tested and validated

### Enhanced Quality Assurance
- Three-tier validation system
- Automatic frontmatter validation
- Health monitoring and maintenance
- Independent forensic review: APPROVED

---

## Architecture

### Tier 1: Global OS Foundation (Locked)
- 5 core principles (Evidence-First, Tool-First, Simplicity-First, Voice-First, Document-Centric)
- 7-stage processing pipeline
- AI behavior governance
- Voice-first interaction protocol
- Validation framework

### Tier 2: WorkspaceOS Application Layer
- Document-centric rules
- Workflow orchestration
- Automatic validation
- Knowledge graph management
- Artifact routing

---

## Requirements

**Minimum:**
- macOS, Linux, or Windows with WSL
- bash 3.2+
- Cursor IDE (for .cursorrules integration)
- ~50MB disk space

**Optional:**
- Git (for version control and backups)
- Node.js + npm (for GitHub MCP integration)

---

## Documentation

- **START-HERE.md** - Read this first (new user onboarding)
- **SYSTEM-GUIDE.md** - Complete reference (2,417 lines)
- **PACKAGE-MANIFEST.md** - What's included in this package
- **docs/QUICK-REFERENCE.md** - Command cheat sheet
- **docs/USER-GUIDE.md** - User-focused guide
- **knowledge/governance/ORCHESTRATION-ENGINE-SPECIFICATION.md** - Workflow system spec

---

## Quick Start

After installation:

```bash
# Show core principles
./scripts/show-core-principles.sh

# Create your first document
./scripts/new-document.sh

# Run health check
./scripts/automated-maintenance.sh

# Or just ask the AI naturally:
# "What can you help me with?"
# "Show me available workflows"
# "How do I create a workflow?"
```

---

## Philosophy

**WorkspaceOS is built on 5 core principles:**

1. **Evidence-First** - Every claim backed by evidence, no guessing
2. **Tool-First** - Always use tools before making assumptions
3. **Simplicity-First** - Optimal = Effective + Beautiful + Simple
4. **Voice-First** - Natural language is the primary interface
5. **Document-Centric** - Documents are the source of truth

---

## What Makes It Different

**Traditional AI:**
- Stateless (forgets between sessions)
- Generic responses
- No memory of your context

**WorkspaceOS:**
- Stateful (remembers in documents)
- Personalized (uses your voice and methodology)
- Deep context (expert systems, workflows)
- Compounds over time

---

## Package Contents

- **Core System:** .cursorrules (Tier 1 + Tier 2 rules)
- **Scripts:** 35+ automation scripts (all tested)
- **Workflows:** Example workflows + orchestration engine
- **Templates:** Document, email, post templates
- **Documentation:** Complete system guide + architecture specs
- **Structure:** Empty directories ready for your data

**What's NOT included (you create these):**
- Personal context (via personalization)
- Projects (your work)
- Assets (your generated content)

---

## Support

**Ask the AI:**
- "How do I...?" (AI reads SYSTEM-GUIDE.md)
- "What workflows are available?"
- "Show me examples"

**Documentation:**
- Complete guide in SYSTEM-GUIDE.md
- Troubleshooting in section 10

---

## License

See LICENSE file for details.

---

## Version

**Version:** 2.0.2  
**Release Date:** 2025-10-16  
**Code Name:** "Orchestration"  
**Status:** Production-Ready ✅

---

**Welcome to WorkspaceOS - The First Operating System for AI Workspaces!**
