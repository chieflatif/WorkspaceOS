```json frontmatter
{
  "schema": "cursor-workspace/context-engineering/critical-always/document-frontmatter.schema.json",
  "title": "Airtable CRM Filing Rules",
  "type": "doc",
  "project": "airtable-crm",
  "owner": "Latif Horst",
  "created": "2025-01-12",
  "updated": "2025-01-12",
  "status": "approved",
  "tags": ["airtable", "crm", "filing-rules", "project-governance"],
  "related": ["cursor-workspace/development/coding-projects/airtable-crm/README.md"],
  "externalLinks": [],
  "summary": "Project-specific filing rules for Airtable CRM artifacts, ensuring all related content is organized within the canonical project root.",
  "canonical": true
}
```

# Critical Always: Airtable CRM Filing Rules

## Canonical Project Root
`cursor-workspace/development/coding-projects/airtable-crm/`

## Rules
1. All Airtable CRM artifacts (docs, code, assets, notes) MUST be filed under the canonical root.
2. Cross-references elsewhere must point back to the canonical file using relative links.
3. Exceptions require explicit written instruction in the committing message or PR description.
4. Do not duplicate canonical sources outside the project root; link instead.
5. Context-engineering docs for this product must be named with the `airtable-` prefix and live in `development/coding-projects/airtable-crm/docs/context-engineering/`.

## Rationale
Avoids confusion with broader systems work by isolating scope and ensuring discoverability.

## Enforcement
- During edits, verify file paths resolve within the project root unless exception documented.
- Periodically audit for stray related files outside the root and relocate.


