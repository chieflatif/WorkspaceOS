```json frontmatter
{
  "schema": "cursor-workspace/context-engineering/critical-always/document-frontmatter.schema.json",
  "title": "Airtable CRM Operational Checklists",
  "type": "doc",
  "project": "airtable-crm",
  "owner": "Latif Horst",
  "created": "2025-01-12",
  "updated": "2025-01-12",
  "status": "approved",
  "tags": ["airtable", "crm", "operations", "checklists"],
  "related": ["cursor-workspace/development/coding-projects/airtable-crm/README.md"],
  "externalLinks": [],
  "summary": "Operational checklists for Airtable CRM including integration readiness, validation/testing, and success metrics for implementation phases.",
  "canonical": true
}
```

# Airtable CRM Operational Checklists

## Integration Readiness
- Instantly: emails formatted, sequence fields configured, activity tracking fields ready.
- Heyreach: LinkedIn URLs populated, campaign fields configured, ICP scoring fields in place.
- Clay: contact and company fields ready, ICP scoring mechanism present.

## Validation and Testing
- No orphaned records; business type classification present on all contacts.
- B2B contacts linked to companies; formulas calculate correctly; views filter correctly.
- Duplicate detection: no duplicate contacts or companies.
- Functional tests: create contacts (B2B/B2C), company with multiple contacts, deals through stages, revenue on Won, log activities.
- Performance: fast views (<3s), formulas error-free, relationships populate lookups/rollups, smooth record creation.

## Success Metrics
- Week 1: website leads into CONTACTS; Clay enrichment working; ICP qualification happening.
- Month 1: qualified leads → DEALS; Won deals → PAYMENTS; clean data for Kajabi.
- Month 3: export to Kajabi complete; no data loss; temporary system served purpose.
