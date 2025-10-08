```json frontmatter
{
  "schema": "cursor-workspace/context-engineering/critical-always/document-frontmatter.schema.json",
  "title": "Airtable CRM Improvements Backlog",
  "type": "doc",
  "project": "airtable-crm",
  "owner": "Latif Horst",
  "created": "2025-01-12",
  "updated": "2025-01-12",
  "status": "approved",
  "tags": ["airtable", "crm", "improvements", "backlog"],
  "related": ["cursor-workspace/development/coding-projects/airtable-crm/README.md"],
  "externalLinks": [],
  "summary": "Prioritized backlog of improvements for Airtable CRM including views, automations, integrations, and future enhancements.",
  "canonical": true
}
```

# Airtable CRM Improvements Backlog

## Priority 1
- Add default views per spec in all 3 tables
- Add formula: Deals → Probability via Stage (or manual for now)
- Add validation: Contacts.Email unique, lowercase normalization (manual rule)

## Priority 2
- Add automations: follow-up date nudges based on Stage changes
- Add rollups/lookups as needed (e.g., total payments per deal)
- Add B2B Companies table (future) and link for B2B contacts

## Priority 3
- Website form webhook: auto-create Contacts with Status=New
- Enrichment integration (Clay) → updates to ICP Score, Enriched
- Campaign triggers: Instantly/Heyreach based on ICP + LinkedIn

## Notes
- Keep system simple and migration-ready.
- Evaluate performance after a few hundred records and adjust views/formulas.



