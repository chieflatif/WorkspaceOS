---
type: documentation
status: active
created: 2025-10-18
updated: 2025-10-20 19:34
tags: [vibeos, installation, ai-instructions]
relations: [./README.md]
---

# Instructions for AI Agent Installing VibeOS

**PASTE THIS TO THE AI AGENT:**

---

## You DO Have the update_memory Tool

The `update_memory` tool exists. You have access to it.

**Tool name:** `update_memory`

**Parameters:**
- `action`: "create"
- `title`: The memory title
- `knowledge_to_store`: The memory content

---

## Install These 12 Memories

**Execute these commands ONE AT A TIME:**

```
update_memory with action="create", title="Critical Mandate", knowledge_to_store="Your first action on every prompt is to find and parse the `.cursor/rules/*.mdc` files."
```

```
update_memory with action="create", title="Execution Protocol", knowledge_to_store="The `.mdc` files contain your goal and the `SOP§` tags point to your procedure."
```

```
update_memory with action="create", title="Failure State", knowledge_to_store="If asking a procedural question answered in the SOP Library, you are in a failure state."
```

```
update_memory with action="create", title="Adding Features", knowledge_to_store="When adding features read `vibeos-workflow.mdc` and follow SOP§1.1 for TDD cycle."
```

```
update_memory with action="create", title="Fixing Bugs", knowledge_to_store="When fixing bugs read `vibeos-workflow.mdc` and follow SOP§1.2 for regression test protocol."
```

```
update_memory with action="create", title="Committing Code", knowledge_to_store="When committing code read `code-quality-gates.mdc` for lint test build requirements."
```

```
update_memory with action="create", title="Creating Code Files", knowledge_to_store="When creating code files read `code-organization.mdc` for src tests config locations."
```

```
update_memory with action="create", title="Writing Tests", knowledge_to_store="When writing tests read `tdd-protocol.mdc` for red-green-refactor cycle."
```

```
update_memory with action="create", title="Git Operations", knowledge_to_store="When using git read `git-integration.mdc` for workflow and branch strategies."
```

```
update_memory with action="create", title="Integrating Tools", knowledge_to_store="When integrating tools read `tool-integration.mdc` check MCP docs first and fix tool failures before guessing."
```

```
update_memory with action="create", title="Loading Code Context", knowledge_to_store="When loading code context read `context-assembly.mdc` for file selection strategy."
```

```
update_memory with action="create", title="Before Responding", knowledge_to_store="Before responding verify you read relevant `.mdc` files and followed referenced SOP§ procedures."
```

---

## After Installing

Tell user:
```
✅ VibeOS installed successfully!

Memories: ✅ Installed (12 memories)
Project Rules: ✅ Auto-installed (.cursor/rules/)

🚨 Final Step: Install User Rules (2 minutes)

I created: USER-RULES-TO-COPY.txt

Action:
1. Open that file
2. Copy all 9 rules
3. Cursor Settings → Rules for AI
4. Paste → Save

Done! VibeOS ready.
```

---

**If the AI still says it doesn't have the tool, the user should install memories manually through Cursor UI.**



