# MCP Server Integration Guide

## Overview

This guide covers how to integrate MCP (Model Context Protocol) servers into the workspace's context engineering system, including simple tools (email, calendar, CRM) and complex orchestration (Jarvis for Slack, notifications, personal assistant functions).

## MCP Server Hierarchy

### Tier 1: Direct IDE Tools (Simple)
**Available in Cursor/Kiro directly:**
- Gmail (email send/read)
- Google Calendar (event create/read)
- Apollo (contact enrichment)
- Personality Analyzer (communication tailoring)
- Meeting Recorder (transcript handling)

**Integration Pattern:**
- Called directly by AI agent
- Evidence-first protocol applies
- Results logged in workspace

### Tier 2: External Orchestration (Complex)
**Requires Jarvis (external personal assistant):**
- Slack notifications
- Real-time alerts
- Cross-system workflows
- Background monitoring
- Proactive notifications

**Why Jarvis:**
- Cursor/Kiro can't send proactive notifications
- Can't monitor external systems in background
- Can't trigger actions based on external events
- Jarvis fills this architectural gap

## MCP Tool Documentation Requirements

### For Each MCP Tool, Document:

**Location:** `cursor-workspace/development/integrations/mcp-tools/[tool-name].md`

**Template:**
```markdown
```json frontmatter
{
  "schema": "cursor-workspace/context-engineering/critical-always/document-frontmatter.schema.json",
  "title": "[Tool Name] MCP Integration",
  "type": "doc",
  "project": "cursor-workspace",
  "owner": "Latif Horst",
  "created": "YYYY-MM-DD",
  "updated": "YYYY-MM-DD",
  "status": "approved",
  "tags": ["mcp", "integration", "tool-name"],
  "related": ["cursor-workspace/development/integrations/README.md"],
  "externalLinks": ["https://tool-docs-url"],
  "summary": "MCP integration guide for [Tool Name] including capabilities, usage patterns, and evidence protocols",
  "canonical": true
}
```

# [Tool Name] MCP Integration

## Capabilities

**What this tool can do:**
- [List specific capabilities]
- [Include limitations]

**What this tool CANNOT do:**
- [List architectural limitations]
- [Note when Jarvis is needed instead]

## Usage Patterns

### Pattern 1: [Common Use Case]

**When to use:**
- [Trigger conditions]

**How to use:**
```
Tool: [tool_name]
Arguments: {
  [arg1]: "value",
  [arg2]: "value"
}
```

**Evidence block:**
```markdown
**Evidence Block:**
- Tool: [tool_name]
- Arguments: {[args]}
- Result: [specific IDs/links returned]
- Validation: [what was checked]
- Confidence: [High/Medium/Low]
```

### Pattern 2: [Another Use Case]
[Repeat structure]

## Integration with Workspace

**High-Relevance Topics:**
- [When to use this tool vs workspace search]

**Context Loading:**
- [Which workspace contexts to load before using tool]

**Evidence Requirements:**
- [What evidence must be captured]
- [Where to log results]

## Jarvis Handoff Pattern

**When to delegate to Jarvis:**
- [Conditions requiring external orchestration]

**Handoff format:**
```markdown
**Jarvis Task:**
- Action: [what Jarvis should do]
- Trigger: [when/how to trigger]
- Notification: [how to notify Latif]
- Evidence: [what to log back to workspace]
```

## Examples

[Real examples of tool usage with evidence blocks]

## Troubleshooting

[Common issues and solutions]
```

## MCP Tool Catalog

### Gmail Integration

**Capabilities:**
- Send emails (with dry-run)
- Read emails
- Search inbox
- Get thread context

**Limitations:**
- Cannot monitor inbox continuously
- Cannot send proactive alerts
- Cannot trigger on incoming emails

**Jarvis Handoff:**
- "Alert me when [client] replies" → Jarvis monitors, notifies Slack
- "Remind me to follow up if no response in 3 days" → Jarvis schedules check

**Evidence Protocol:**
```markdown
**Evidence Block:**
- Tool: gmail_send (dryRun: true)
- Arguments: {to: "client@example.com", subject: "Follow-up", body: "..."}
- Result: messageId: "abc123", dryRun payload validated
- Validation: ✅ Tone checked against brand-voice.md, ✅ Structure follows email-excellence.md
- Confidence: High
```

### Google Calendar Integration

**Capabilities:**
- Create events
- Read calendar
- Check availability
- Update events

**Limitations:**
- Cannot send meeting reminders
- Cannot monitor for conflicts
- Cannot proactively suggest times

**Jarvis Handoff:**
- "Remind me 1 hour before client calls" → Jarvis monitors calendar, sends Slack notification
- "Alert me if double-booked" → Jarvis checks conflicts, notifies immediately

**Evidence Protocol:**
```markdown
**Evidence Block:**
- Tool: calendar_create_event
- Arguments: {title: "Client Call", start: "2025-01-15T10:00:00", duration: 60}
- Result: eventId: "xyz789", htmlLink: "https://calendar.google.com/..."
- Validation: ✅ No conflicts detected, ✅ Prep time blocked
- Confidence: High
```

### Apollo Enrichment

**Capabilities:**
- Enrich contact data
- Company information
- Social profiles
- Contact details

**Limitations:**
- Cannot monitor for updates
- Cannot trigger on new contacts
- Cannot send alerts

**Jarvis Handoff:**
- "Alert me when [company] has funding news" → Jarvis monitors Apollo + news, notifies
- "Track when contacts change jobs" → Jarvis monitors LinkedIn via Apollo, alerts

**Evidence Protocol:**
```markdown
**Evidence Block:**
- Tool: apollo_enrich
- Arguments: {email: "contact@company.com"}
- Result: {name: "John Doe", title: "VP Sales", company: "Acme Corp", ...}
- Validation: ✅ Data enriched, ✅ Stored in CRM
- Confidence: High - verified from multiple sources
```

### Jarvis (External Personal Assistant)

**Capabilities:**
- Slack notifications
- Real-time monitoring
- Background workflows
- Proactive alerts
- Cross-system orchestration

**Architecture:**
- Runs outside Cursor/Kiro
- Has access to all MCP tools
- Can monitor continuously
- Can send proactive notifications
- Bridges architectural gaps

**Usage Pattern:**
```markdown
**Jarvis Task Request:**

**Action:** Monitor inbox for reply from [client]
**Trigger:** When email received from [client@email.com]
**Notification:** Send Slack message to #alerts with email preview
**Follow-up:** If no reply in 3 days, remind Latif to follow up
**Evidence:** Log notification sent to cursor-workspace/logs/jarvis-actions.md
```

**Handoff Protocol:**
1. AI agent identifies task requiring proactive monitoring
2. Creates Jarvis task request in standardized format
3. Logs request to `cursor-workspace/logs/jarvis-tasks.md`
4. Jarvis picks up task, executes, logs results
5. Jarvis notifies Latif via Slack
6. Jarvis logs evidence back to workspace

## Integration with Context Engineering

### MCP Tool Context Loading

**Before using MCP tool:**
1. Load relevant workspace context
2. Check for tool-specific guidelines
3. Review past usage patterns
4. Verify evidence requirements

**Context hierarchy for MCP tools:**
```
1. Tool-specific integration guide (cursor-workspace/development/integrations/mcp-tools/[tool].md)
2. Personal context (communication-style.md, brand-voice.md)
3. Task-specific context (email-excellence.md for Gmail, etc.)
4. Evidence-first protocol (prompt-engineering-system.md)
```

### Evidence-First Protocol for MCP Tools

**Mandatory for ALL MCP tool usage:**

```markdown
**Before Tool Call:**
- State what you're going to do
- Identify which tool and why
- Load relevant workspace context
- Set expectations

**Tool Call:**
- Execute with proper arguments
- Capture all returned IDs/links
- Note any errors or warnings

**Evidence Block:**
- Tool: [exact tool name]
- Arguments: {[all arguments used]}
- Result: [specific IDs, links, data returned]
- Validation: [what was checked against workspace context]
- Confidence: [High/Medium/Low with reasoning]

**Next Action:**
- What happens next
- Any follow-up needed
- Jarvis handoff if applicable
```

### Logging MCP Actions

**Location:** `cursor-workspace/logs/mcp-actions.md`

**Format:**
```markdown
## [Date] - [Tool Name] - [Action]

**Context:** [Why this action was taken]
**Tool:** [tool_name]
**Arguments:** {[args]}
**Result:** [IDs/links/data]
**Evidence:** [validation performed]
**Outcome:** [success/failure/partial]
**Follow-up:** [any next steps]

---
```

## Jarvis Integration Architecture

### When to Use Jarvis vs Direct MCP

**Use Direct MCP (in Cursor/Kiro):**
- Immediate actions (send email now)
- Synchronous operations (create calendar event)
- User-initiated tasks (enrich this contact)
- One-time operations

**Use Jarvis:**
- Proactive monitoring (watch for email reply)
- Background workflows (check daily for updates)
- Real-time notifications (alert me when X happens)
- Cross-system orchestration (if email received, then create task, then notify Slack)
- Scheduled reminders (follow up in 3 days if no response)

### Jarvis Task Queue

**Location:** `cursor-workspace/logs/jarvis-tasks.md`

**Format:**
```markdown
## Active Tasks

### Task: [Task Name]
**Created:** [Date]
**Status:** Active | Completed | Cancelled
**Action:** [What Jarvis should do]
**Trigger:** [When/how to trigger]
**Notification:** [How to notify Latif]
**Evidence:** [Where to log results]
**Last Check:** [Timestamp]

---

## Completed Tasks

[Archive of completed tasks]
```

### Jarvis Evidence Logging

**Location:** `cursor-workspace/logs/jarvis-actions.md`

**Format:**
```markdown
## [Date] - [Task Name] - [Action Taken]

**Task:** [Reference to task in jarvis-tasks.md]
**Trigger:** [What triggered this action]
**Action:** [What Jarvis did]
**Tools Used:** [MCP tools called]
**Result:** [Outcome]
**Notification:** [How Latif was notified]
**Evidence:** [IDs/links/data]

---
```

## MCP Tool Usage Patterns

### Pattern 1: Email Workflow

**Scenario:** Draft and send client email

**Workflow:**
1. **Load context:**
   - `context/communication-style.md`
   - `best-practices/email-excellence.md`
   - `context/brand-voice.md`
   - Client-specific context if exists

2. **Draft email:**
   - Apply communication guidelines
   - Use person-centric approach
   - Include specific examples

3. **Dry-run validation:**
   ```
   Tool: gmail_send (dryRun: true)
   Arguments: {to: "...", subject: "...", body: "..."}
   Result: Dry-run payload validated
   ```

4. **Review and send:**
   - User reviews dry-run output
   - Confirms send
   - Actual send with evidence block

5. **Jarvis handoff (if needed):**
   ```
   Jarvis Task: Monitor for reply from [client]
   Trigger: Email received from [client@email.com]
   Notification: Slack #alerts with preview
   Follow-up: If no reply in 3 days, remind to follow up
   ```

### Pattern 2: Meeting Preparation

**Scenario:** Prepare for client meeting

**Workflow:**
1. **Load context:**
   - `best-practices/meeting-preparation.md`
   - `context/mcp-server-guide.md`
   - Client folder if exists

2. **Enrich contact:**
   ```
   Tool: apollo_enrich
   Arguments: {email: "client@company.com"}
   Result: {enriched data}
   ```

3. **Create calendar event:**
   ```
   Tool: calendar_create_event
   Arguments: {title: "...", start: "...", duration: 60}
   Result: eventId, htmlLink
   ```

4. **Jarvis handoff:**
   ```
   Jarvis Task: Remind 1 hour before meeting
   Trigger: 1 hour before event start
   Notification: Slack with meeting prep checklist
   ```

### Pattern 3: Content Creation with Research

**Scenario:** Write LinkedIn post about GTM engineering

**Workflow:**
1. **Load context:**
   - `context/brand-voice.md`
   - `best-practices/linkedin-strategy.md`
   - `pipeline-rebel/gtm-frameworks/`

2. **Research (if needed):**
   - Search workspace for relevant insights
   - Check recent research notes

3. **Draft content:**
   - Apply brand voice
   - Use Latif's language patterns
   - Include specific examples

4. **No MCP tools needed** (content creation is workspace-only)

5. **Jarvis handoff (optional):**
   ```
   Jarvis Task: Schedule LinkedIn post
   Trigger: Tomorrow at 9am
   Notification: Slack with post preview for approval
   ```

## Configuration in .cursorrules-enhanced

The `.cursorrules-enhanced` file already includes MCP integration section:

```markdown
## 🔧 MCP SERVER INTEGRATION

### Available Tools
- Gmail/Calendar integration for scheduling and communication
- Apollo enrichment for contact research and insights
- Personality analyzer for tailored communication
- Meeting recorder integration for automatic transcript handling

### Evidence-First Protocol
When using MCP tools:
1. State the action being taken
2. Show the exact tool call with arguments
3. Capture and display returned IDs/links
4. Store evidence in appropriate logs
5. Include confidence assessment

### Defaults
- Email send actions default to dry-run
- Always use these tools when preparing for client interactions
- Scripts operate independently; MCP tools executed by AI agent
```

**Enhancement needed:** Add Jarvis handoff protocol

## Recommended Additions to Package

### 1. Create MCP Tool Documentation

For each tool, create:
- `cursor-workspace/development/integrations/mcp-tools/gmail.md`
- `cursor-workspace/development/integrations/mcp-tools/calendar.md`
- `cursor-workspace/development/integrations/mcp-tools/apollo.md`
- `cursor-workspace/development/integrations/mcp-tools/jarvis.md`

### 2. Create Jarvis Integration Files

- `cursor-workspace/logs/jarvis-tasks.md` (active task queue)
- `cursor-workspace/logs/jarvis-actions.md` (evidence log)
- `cursor-workspace/development/integrations/jarvis-handoff-protocol.md` (detailed protocol)

### 3. Update .cursorrules-enhanced

Add Jarvis handoff section:

```markdown
## 🤖 JARVIS INTEGRATION (External Personal Assistant)

### When to Use Jarvis
- Proactive monitoring (watch for email replies, calendar conflicts)
- Background workflows (daily checks, scheduled reminders)
- Real-time notifications (Slack alerts for important events)
- Cross-system orchestration (complex multi-tool workflows)

### Jarvis Handoff Protocol
When task requires proactive monitoring or real-time notifications:

1. **Identify limitation:** "Cursor/Kiro cannot monitor continuously"
2. **Create Jarvis task:**
   ```markdown
   **Jarvis Task:**
   - Action: [what Jarvis should do]
   - Trigger: [when/how to trigger]
   - Notification: [how to notify Latif via Slack]
   - Evidence: [where to log results]
   ```
3. **Log to jarvis-tasks.md**
4. **Inform user:** "I've created a Jarvis task to handle this"

### Jarvis Evidence Logging
- Jarvis logs all actions to `cursor-workspace/logs/jarvis-actions.md`
- Include tool calls, results, notifications sent
- Reference original task from jarvis-tasks.md
```

### 4. Create MCP Usage Examples

Add to `cursor-workspace/context-engineering/knowledge-base/mcp-usage-patterns.md`:
- Real examples of each tool
- Evidence blocks
- Jarvis handoffs
- Common workflows

## Success Criteria

- [ ] All MCP tools documented with capabilities and limitations
- [ ] Jarvis handoff protocol clearly defined
- [ ] Evidence-first protocol applies to all MCP usage
- [ ] Logging structure in place (mcp-actions.md, jarvis-tasks.md)
- [ ] Clear decision tree: when to use direct MCP vs Jarvis
- [ ] Integration with workspace context engineering
- [ ] Examples and patterns documented

## Implementation Priority

**Phase 0 (Immediate):**
- Update `.cursorrules-enhanced` with Jarvis handoff protocol
- Create `jarvis-tasks.md` and `jarvis-actions.md` log files

**Phase 1 (Days 3-5):**
- Document each MCP tool (gmail, calendar, apollo, jarvis)
- Create MCP usage patterns document

**Phase 2 (Days 6-8):**
- Test MCP workflows with evidence logging
- Refine Jarvis handoff protocol based on usage

**Phase 3 (Days 9-12):**
- Optimize MCP + Jarvis integration
- Document learned patterns
