```json frontmatter
{
  "schema": "cursor-workspace/context-engineering/critical-always/document-frontmatter.schema.json",
  "title": "Memory Bank System Overview",
  "type": "readme",
  "project": "cursor-workspace",
  "owner": "Latif Horst",
  "created": "2025-01-12",
  "updated": "2025-01-12",
  "status": "approved",
  "tags": ["memory-bank", "overview"],
  "related": ["cursor-workspace/context-engineering/README.md"],
  "externalLinks": [],
  "summary": "Comprehensive overview of the persistent memory bank system including structure, categories, usage patterns, and integration with context engineering.",
  "canonical": true
}
```

# Memory Bank System

A comprehensive, persistent memory system that goes beyond basic memory storage to create a structured, searchable knowledge repository.

## System Overview

The Memory Bank is designed to store, organize, and retrieve knowledge across multiple dimensions and time periods. Unlike basic memory systems, this creates permanent, searchable documentation that evolves with your understanding.

## Directory Structure

### Core Categories

- **`concepts/`** - Fundamental ideas, frameworks, and mental models
- **`decisions/`** - Important choices made, rationale, and outcomes
- **`learnings/`** - Lessons learned from experiences, failures, and successes
- **`patterns/`** - Recurring patterns, templates, and methodologies
- **`workflows/`** - Process documentation and operational procedures
- **`tools/`** - Tool configurations, scripts, and automation systems
- **`insights/`** - Strategic insights, market observations, and discoveries
- **`archive/`** - Historical memories that are no longer active but worth preserving

## Memory Document Format

Each memory document should follow this structure:

```markdown
# [Memory Title]

**Date Created:** YYYY-MM-DD  
**Last Updated:** YYYY-MM-DD  
**Category:** [Primary Category]  
**Tags:** #tag1 #tag2 #tag3  
**Status:** Active | Archived | Deprecated  

## Summary
Brief one-paragraph summary of the memory.

## Context
Background information and circumstances when this was created.

## Details
Full detailed information, insights, or documentation.

## Related Memories
- [Link to related memory 1](../category/memory-file.md)
- [Link to related memory 2](../category/memory-file.md)

## Evolution Log
- YYYY-MM-DD: Initial creation
- YYYY-MM-DD: Updated with new insights
```

## Usage Patterns

### Creating New Memories
1. Choose appropriate category directory
2. Use descriptive filename: `YYYY-MM-DD-descriptive-name.md`
3. Follow the standard memory document format
4. Add cross-references to related memories

### Retrieving Memories
- Browse by category for related topics
- Use file search for specific terms
- Follow cross-reference links for related concepts
- Check evolution logs for historical context

### Maintaining the System
- Regular review and updating of active memories
- Archive outdated information to `archive/` directory
- Create cross-references when adding new memories
- Update the master index periodically

## Integration with AI Assistants

This system is designed to work seamlessly with AI assistants:
- Memories can be quickly referenced by file path
- Standard format makes parsing and understanding easier
- Cross-references help build comprehensive context
- Evolution logs provide historical perspective

## Memory Types

### Tactical Memories
- Specific solutions to problems
- Configuration details
- Step-by-step procedures
- Tool usage patterns

### Strategic Memories
- High-level frameworks
- Decision rationale
- Market insights
- Business patterns

### Learning Memories
- Lessons from failures
- Successful approaches
- Pattern recognition
- Skill development

## Search and Discovery

The system supports multiple discovery methods:
- **Categorical browsing** through directory structure
- **Tag-based filtering** using markdown tags
- **Cross-reference following** for related concepts
- **Chronological review** using date-based filenames
- **Full-text search** across all memory documents

This creates a living knowledge base that grows more valuable over time.




