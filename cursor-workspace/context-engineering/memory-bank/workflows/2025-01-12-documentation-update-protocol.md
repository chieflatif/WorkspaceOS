```json frontmatter
{
  "schema": "cursor-workspace/context-engineering/critical-always/document-frontmatter.schema.json",
  "title": "Documentation Update Protocol - Memory Bank Integration",
  "type": "doc",
  "project": "cursor-workspace",
  "owner": "Latif Horst",
  "created": "2025-01-12",
  "updated": "2025-01-12",
  "status": "approved",
  "tags": ["memory-bank", "workflows", "documentation", "protocol"],
  "related": ["cursor-workspace/context-engineering/memory-bank/workflows/README.md"],
  "externalLinks": [],
  "summary": "Critical protocol ensuring documentation updates propagate through the entire knowledge ecosystem including memory bank, context engineering, and document management systems.",
  "canonical": true
}
```

# Documentation Update Protocol - Memory Bank Integration

**Date Created:** 2025-01-12  
**Last Updated:** 2025-01-12  
**Category:** workflows  
**Tags:** #documentation #memory-bank #protocol #knowledge-management #consistency  
**Status:** Active  

## Summary
Critical protocol ensuring that all documentation updates propagate through the entire knowledge ecosystem including memory bank, context engineering docs, and document management systems.

## Context
Established to prevent knowledge silos and ensure that valuable insights captured in documentation are preserved and discoverable across all knowledge systems. This creates a comprehensive, interconnected knowledge ecosystem.

## Details

### Mandatory Update Cascade
When updating ANY documentation, must also update:

1. **Memory Bank System** (`/cursor-workspace/context-engineering/memory-bank/`)
   - Create new memories for significant insights or decisions
   - Update existing related memories with new information
   - Update master-index.md with new entries
   - Add cross-references between related memories

2. **Context Engineering Documentation**
   - Update relevant files in `/cursor-workspace/context-engineering/`
   - Reflect changes in master-context.md if applicable
   - Update knowledge-base files with new patterns or learnings

3. **Document Management System**
   - Review and update filing structure if needed
   - Ensure proper categorization and organization
   - Update any README files that reference the changed content

4. **Existing Related Memories**
   - Search for memories that reference the updated content
   - Update evolution logs in related memories
   - Add new cross-references as appropriate

### Implementation Checklist

For every documentation update:
- [ ] Primary documentation updated
- [ ] Relevant memories created or updated in memory bank
- [ ] Context engineering docs updated
- [ ] Document management structure reviewed
- [ ] Cross-references added between related content
- [ ] Master index updated if applicable
- [ ] Evolution logs updated in affected memories

### Knowledge Ecosystem Principles

1. **No Knowledge Silos**: Every valuable insight should be accessible from multiple entry points
2. **Future Relevance**: If content could be useful in the future, it belongs in the memory bank
3. **Cross-Referencing**: Create connections between related concepts across all systems
4. **Evolution Tracking**: Document how understanding changes over time
5. **Discoverability**: Ensure content can be found through multiple pathways

### Tools and Scripts

- Use `/cursor-workspace/scripts/add-memory.sh` for quick memory creation
- Update master-index.md regularly to maintain overview
- Consider automated scripts for consistency checking

## Related Memories
- [Persistent Memory Bank System](../tools/2025-01-12-persistent-memory-bank-system.md)
- [Document Management System](../patterns/document-management-patterns.md)

## Evolution Log
- 2025-01-12: Initial creation of documentation update protocol








