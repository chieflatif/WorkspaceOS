```json frontmatter
{
  "schema": "cursor-workspace/context-engineering/critical-always/document-frontmatter.schema.json",
  "title": "MCP Server Integration Guide",
  "type": "doc",
  "project": "cursor-workspace",
  "owner": "Latif Horst",
  "created": "2025-01-12",
  "updated": "2025-01-12",
  "status": "approved",
  "tags": ["mcp", "integration", "servers"],
  "related": ["cursor-workspace/context-engineering/master-context.md"],
  "externalLinks": [],
  "summary": "Comprehensive guide to available MCP servers including Gmail/Calendar, Apollo, and Personality Analyzer integrations with usage patterns and evidence protocols.",
  "canonical": true
}
```

# MCP Server Integration Guide

## Available Servers

### Gmail/Calendar Integration
- Use for: Scheduling, email drafts, calendar management
- Commands: Check availability, draft responses, schedule meetings
- Context: Always check calendar before suggesting times
- **Authentication**: Uses device OAuth; tokens stored locally and refreshed automatically (~55 min)
- **Safety**: For sends, keep dryRun=true unless explicitly requested; include payload echo
- **Evidence**: Always capture messageId for sent emails, event.id and htmlLink for calendar

### Apollo Enrichment Tools
- Use for: Contact research, company insights, LinkedIn data
- Commands: Enrich contact, get company info, find decision makers
- Context: Always research before meetings or outreach
- **Evidence**: Capture enrichment IDs and timestamps

### Personality Analyzer
- Use for: Tailoring communication style
- Commands: Analyze personality, adjust messaging
- Context: Use insights to personalize approach
- **Evidence**: Log analysis results with confidence scores

### Meeting Recording Integration
- Use for: Transcript storage, insight extraction
- Commands: Store transcript, analyze meeting, extract action items
- Context: Auto-file in appropriate client folder
- **Evidence**: Store file path and SHA-256 hash for integrity

## Workflow Integration
1. Before any meeting: Apollo enrichment on all attendees
2. Before any email: Check previous communication history
3. When scheduling: Always check calendar availability
4. For follow-ups: Reference personality insights
5. After meetings: Store and analyze recordings
6. **Evidence-first checks**: Before/after each action, capture IDs/links and store in relevant logs

## Evidence Protocol Example
```
**Action**: Sending follow-up email
**Tool**: gmail_send
**Arguments**: {to: "john@company.com", subject: "GTM Orchestration Next Steps", dryRun: true}
**Result**: Dry-run successful, payload validated
**Evidence**: Will capture messageId on actual send
**Confidence**: High - all parameters verified
```
