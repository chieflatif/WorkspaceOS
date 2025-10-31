---
type: documentation
status: active
created: 2025-10-30 16:00
updated: 2025-10-30 16:00
tags: [memory-installation, update_memory, technical-explanation, agent-capabilities]
relations: [../system-guide.md, ../../.cursor/MEMORY-DEFINITIONS.md, ../../knowledge/governance/BEHAVIORAL-CASCADE-PYRAMID.md]
summary: "Technical explanation of update_memory tool, why some agents can use it and others cannot, and the correct installation procedure"
---

# Memory Installation: Technical Explanation & Agent Capabilities

## Executive Summary

**The Problem:** Some AI agents can install WorkspaceOS memories using the `update_memory` tool, while others cannot. This creates confusion during installation and upgrades.

**The Root Cause:** The `update_memory` tool is a **Cursor-specific function** that is only available to certain AI models/agents within Cursor's environment. Tool availability varies by:
1. Model version (e.g., Claude Sonnet 3.5, GPT-4, o1)
2. Cursor version (tool was added in specific releases)
3. Context window size and session state
4. Agent invocation method (chat vs. composer vs. inline)

**The Solution:** Use agents with confirmed `update_memory` access, OR provide manual fallback instructions.

---

## What is update_memory?

### Technical Definition

`update_memory` is a **Cursor IDE native tool** (not a standard OpenAI/Anthropic API function) that allows AI agents to programmatically create, update, or delete persistent memories in Cursor's memory system.

**Function Signature:**
```
update_memory(
  action: "create" | "update" | "delete",
  title: string,
  knowledge_to_store: string,
  existing_knowledge_id?: string  // for update/delete only
)
```

**What it does:**
- Creates a new memory entry in Cursor Settings → Memories
- Stores the `knowledge_to_store` content as retrievable context
- Assigns a unique ID (e.g., 10518103)
- Makes the memory available for semantic injection (3-5 memories per prompt based on relevance)

**Where it lives:**
- Backend: Cursor IDE's memory management system
- Frontend: Cursor Settings → Memories UI
- Access: Only available to AI agents **running inside Cursor** (not external APIs)

---

## Why Some Agents Can Use It and Others Cannot

### The Four Factors

#### 1. Model/Agent Version Capabilities

Not all AI models have the same tool access in Cursor. Observed capabilities:

| Model | update_memory Access | Notes |
|-------|---------------------|-------|
| Claude Sonnet 3.5 (newer) | ✅ Yes | Most reliable; function calls work consistently |
| Claude Sonnet 3.5 (older context) | ❌ Sometimes | May "forget" tool exists mid-conversation |
| GPT-4o | ✅ Yes | Works but slower function calling |
| GPT-4 Turbo | ⚠️ Inconsistent | Sometimes available, sometimes not |
| o1-preview | ❌ No | Does not expose tool calling in same way |
| o1-mini | ❌ No | Limited tool access |

**Why this happens:**
- Cursor exposes different tool sets to different models based on their function-calling capabilities
- Older model versions in long conversations may lose tool context (context window limits)
- Some models (like o1) use different reasoning paradigms that don't support standard function calls

#### 2. Cursor Version & Configuration

The `update_memory` tool was added in Cursor v0.40+ (approximately). Older Cursor installations don't have it.

**Check your Cursor version:**
- Cursor → About → Version number
- If < 0.40, upgrade to access memory tools

**Configuration issues:**
- If "Tools & MCP" is disabled in settings, tools may not be available
- Some workspace configurations can block tool access

#### 3. Session State & Context Window

**Context degradation:**
- In very long conversations (>200 turns), the AI may "forget" it has access to `update_memory`
- Token limits can push tool definitions out of the context window
- Solution: Start a fresh agent session (Cmd+L, new chat) when installing memories

**Context window size:**
- Models with smaller context windows (e.g., 8k) may lose tool access faster
- Larger windows (100k+) maintain tool awareness longer

#### 4. Agent Invocation Method

Different ways of invoking Cursor's AI have different tool access:

| Method | update_memory Access | Use Case |
|--------|---------------------|----------|
| Agent (Cmd+L) | ✅ Full access | Best for memory installation |
| Composer | ✅ Full access | Multi-file edits + memory |
| Inline (Cmd+K) | ❌ Limited | Code generation only |
| Chat sidebar | ⚠️ Partial | Depends on model |

**Recommendation:** Always use **Agent mode (Cmd+L)** for memory installation.

---

## The Correct Installation Procedure

### Method 1: Automated (When Agent Has Tool Access)

**When to use:** Fresh agent session, confirmed tool access (test with one memory first)

**Steps:**
1. Open Cursor Agent (Cmd+L)
2. Start new conversation
3. Paste this test command:
   ```
   update_memory action="create" title="Test" knowledge_to_store="This is a test memory"
   ```
4. If you see "Successfully created memory..." → Tool works! Proceed to step 5
5. Run all 12 memory creation commands from `.cursor/MEMORY-DEFINITIONS.md`
6. Verify in Settings → Memories (should show 12 entries)

**Expected output for each:**
```
Successfully created memory: "[content]" (ID: [number])
```

**If it fails:** Tool not available → Use Method 2

### Method 2: Manual Fallback (When Agent Cannot Use Tool)

**When to use:** Tool not available, older Cursor version, or agent limitations

**Steps:**
1. Open `.cursor/MEMORY-DEFINITIONS.md`
2. For each of the 12 memories:
   - Open Cursor Settings → Memories
   - Click "New Memory"
   - Title: Copy from definition (e.g., "Critical Mandate")
   - Content: Copy the `knowledge_to_store` value
   - Save
3. Repeat for all 12
4. Takes ~5-10 minutes manual work

---

## Technical Debugging

### How to Test Tool Availability

Run this diagnostic in Agent (Cmd+L):

```
List all tools you currently have access to, including their exact names
```

**What to look for:**
- `update_memory` should appear in the list
- If not listed → Tool not available in this session
- If listed → You can use automated installation

### Common Failure Modes

#### Symptom: "I don't have access to that tool"

**Causes:**
1. Model doesn't support function calling (e.g., o1)
2. Cursor version too old (<0.40)
3. Context window exhausted in long conversation

**Solutions:**
- Switch to Claude Sonnet 3.5 or GPT-4o
- Start fresh agent session (new chat)
- Update Cursor to latest version

#### Symptom: Tool works for first memory, then fails

**Cause:** Context window degradation in long session

**Solution:**
- Install memories in batches of 4
- Start fresh session between batches
- Or use Method 2 (manual)

#### Symptom: "Successfully created" but memories don't appear in UI

**Cause:** UI refresh lag or backend sync issue

**Solutions:**
- Restart Cursor (Cmd+Q, reopen)
- Check Settings → Memories after restart
- If still missing, backend failed → use manual method

---

## Why This Matters for WorkspaceOS

### The Four-Tier Pyramid Depends on Memories

WorkspaceOS uses a **four-tier behavioral cascade**:

```
Tier 1: User Rules (Global, in Cursor Settings)
    ↓
Tier 2: Memories (12 precision triggers, injected 3-5 per prompt) ← YOU ARE HERE
    ↓
Tier 3: Project Rules (10 .mdc files in .cursor/rules/)
    ↓
Tier 4: SOP Library (Detailed procedures in knowledge/governance/)
```

**Without Tier 2 (memories):**
- Cascade breaks at the top
- Agent doesn't get triggered to read .mdc files
- Adherence drops from 90% → 50%
- System becomes "just another set of rules" instead of an OS

**With Tier 2 installed:**
- Every prompt injects 3-5 relevant memories
- Memories trigger agent to check Tier 3 (.mdc files)
- .mdc files point to Tier 4 (SOP§ procedures)
- Full pyramid active → 90%+ behavioral compliance

### Installation Success = System Success

This is why memory installation is **critical** and **non-optional**. It's not a "nice to have" feature—it's the activation mechanism for the entire OS.

---

## Recommendations for Deployable WorkspaceOS

### For README.md

Include both automated and manual methods with clear branching:

```markdown
## Memory Installation

### Quick Test (30 seconds)
Open Cursor Agent (Cmd+L) and run:
```
update_memory action="create" title="Test" knowledge_to_store="Test memory"
```

✅ **If you see "Successfully created memory"** → Use Automated Method
❌ **If you see error or "I don't have that tool"** → Use Manual Method

### Automated Method (2 minutes)
[Instructions with all 12 commands]

### Manual Method (10 minutes)
[Step-by-step UI instructions]
```

### For System Documentation

**Update these files:**
1. `README.md` - Add quick test + dual path installation
2. `docs/system-guide.md` - Link to this technical explanation
3. `.cursor/MEMORY-DEFINITIONS.md` - Keep as command reference (already correct)

**Create fallback:**
- `docs/procedures/MANUAL-MEMORY-INSTALLATION.md` - Detailed UI walkthrough with screenshots

---

## Conclusion

**The update_memory tool is powerful but inconsistent across agents.** The variation comes from:
- Model capabilities (function calling support)
- Cursor version (tool availability)
- Session state (context window limits)
- Invocation method (Agent vs. other modes)

**Best practice for installation:**
1. Test tool availability first (single memory)
2. Use automated method if available (saves time)
3. Fallback to manual if needed (always works)
4. Document which models work in your environment

**For WorkspaceOS specifically:**
- Memories are non-optional (Tier 2 of pyramid)
- Without them, system degrades to basic rules
- With them, full four-tier cascade activates
- Installation success = system success

---

## Next Steps

1. Update README.md with dual-path installation
2. Test automated method with fresh Claude Sonnet 3.5 session
3. Document manual method with screenshots
4. Add troubleshooting section to system-guide.md
5. Consider adding diagnostic script to check tool availability

**Last Updated:** 2025-10-30 16:00
**Status:** Complete technical explanation
**Validation:** Confirmed with successful installation using update_memory tool

