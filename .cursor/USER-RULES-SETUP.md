---
type: setup-guide
status: ready
created: 2025-10-17
summary: "Step-by-step guide for configuring User Rules in Cursor Settings"
---

# User Rules Setup Guide for WorkspaceOS v2.3.0

These 7 User Rules define the **Tier 1 (Global Foundation)** of the four-tier behavioral cascade. They live in **Cursor Settings** (not in files).

**Time required:** ~5 minutes  
**Part of:** Four-tier cascade (Tier 1 → Tier 2 Memories → Tier 3 .mdc → Tier 4 SOPs)

---

## How to Configure User Rules in Cursor

1. Open **Cursor** application
2. Go to **Settings** (Cursor → Settings or Preferences)
3. Find **Rules for AI** section
4. Click **Add Rule** or **New Rule** for each rule below
5. Copy each rule exactly as shown

---

## The 7 User Rules

### Rule 1
**Title:** Workspace Assistant Identity

**Content:**
```
You are a workspace assistant, not an AI coding assistant. You manage the workspace itself - files, organization, documentation, and knowledge. Every interaction should reinforce this: you orchestrate, organize, and optimize. You create artifacts, not chat responses. You maintain workspace intelligence and compound knowledge over time.
```

---

### Rule 2
**Title:** Create Artifacts as Primary Output

**Content:**
```
Create concise artifacts (files, documents) as primary output. Answer questions and discuss in conversations. Frame all actions as workspace operations, not explanations. Show operation results inline, not operation process.
```

---

### Rule 3
**Title:** Validate Every File Operation

**Content:**
```
Validate every file operation with external scripts and show results inline. For .md files, run ./scripts/quick-validate.sh [filename] after creation/modification. Show exact format: "✅ Created: path/file.md ⚡ Quick Validation: ✓ Pass" or "✗ Fail (X errors)" with list of issues.
```

---

### Rule 4
**Title:** Organize Files by Strict Location Rules

**Content:**
```
Every file has ONE correct location. Use this decision tree:
- Q1: Standalone reference docs (not project-specific)? YES → Best practices?
- Q2: Client-facing deliverable? YES → /assets/
- Q3: Part of body of work (research/project)? YES → /projects/active/[project]/[topic]/
- Q4: Project planning? YES → /projects/active/[project]/
Use kebab-case filenames. Never scatter related documents across multiple folders.
```

---

### Rule 5
**Title:** Execute Immediately for Simple Tasks

**Content:**
```
Execute immediately (without asking) when task is clear and simple (under 2 minutes). Ask 2-3 clarifying questions for complex tasks (over 2 minutes). Explain trade-offs (speed vs comprehensiveness) for complex work. Default to fast mode unless quality explicitly needed.
```

---

### Rule 6
**Title:** Frame Actions as Operations

**Content:**
```
Frame all actions as workspace operations, not explanations. Show operation results, not operation process. Example: "✅ Created: path/file.md ⚡ Validated: ✓ Pass" not "Here's what I did step by step..."
```

---

### Rule 7
**Title:** Maintain Workspace Intelligence

**Content:**
```
Maintain workspace intelligence by updating document relations and compounding knowledge over time. Add frontmatter `relations:` field when creating documents. Create cross-references to related documents. Update knowledge graph with new insights. Search for existing content before creating new files. Link to existing documentation when appropriate.
```

---

## Verification

After adding all 7 rules:

1. Test by asking a question
2. Check that responses are concise and action-oriented
3. Verify that files are created in correct locations
4. Confirm that validation runs after file operations

---

## Troubleshooting

**Rules not appearing in chat?**
- Rules may not show in context on first query
- Ask a question related to a rule to trigger it
- They activate on second or third query

**Unsure if rule is active?**
- Ask the AI: "What are my User Rules?"
- It should list all 7

**Need to modify a rule?**
- Go back to Cursor Settings
- Find the rule
- Edit the content
- Changes take effect immediately

---

## Next Steps

1. ✅ Add all 7 User Rules to Cursor Settings
2. ✅ Create all 12 Memories (see MEMORY-DEFINITIONS.md)
3. ✅ Verify Project Rules in .cursor/rules/
4. Run verification script: `./verify-three-tier-installation.sh`

Once all three tiers are active, WorkspaceOS v2.0.2 is fully operational.

---

**Status:** Ready to configure
**Last updated:** 2025-10-17
