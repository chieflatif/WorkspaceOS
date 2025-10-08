```json frontmatter
{
  "schema": "cursor-workspace/context-engineering/critical-always/document-frontmatter.schema.json",
  "title": "Tool Connections and Integrations",
  "type": "doc",
  "project": "cursor-workspace",
  "owner": "Latif Horst",
  "created": "2025-01-12",
  "updated": "2025-01-12",
  "status": "approved",
  "tags": ["integrations", "tools", "connections"],
  "related": ["cursor-workspace/development/integrations/README.md"],
  "externalLinks": [],
  "summary": "Guidelines for connecting MCP servers and external tools with proper credential management and evidence protocols.",
  "canonical": true
}
```

# Tool Connections

Use predefined credentials in automation platforms; never hardcode secrets in docs.

## MCP Servers
- Gmail/Calendar: device OAuth
- Apollo: API key in credentials store
- Personality analyzer: API key
- Meeting recorder: local file processing

## Evidence Protocol
Record IDs/links for each action.
