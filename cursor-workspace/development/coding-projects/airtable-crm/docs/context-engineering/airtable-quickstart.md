```json frontmatter
{
  "schema": "cursor-workspace/context-engineering/critical-always/document-frontmatter.schema.json",
  "title": "Airtable CRM Quick Start Guide",
  "type": "doc",
  "project": "airtable-crm",
  "owner": "Latif Horst",
  "created": "2025-01-12",
  "updated": "2025-01-12",
  "status": "approved",
  "tags": ["airtable", "crm", "quickstart", "tutorial"],
  "related": ["cursor-workspace/development/coding-projects/airtable-crm/README.md"],
  "externalLinks": [],
  "summary": "Step-by-step quick start guide for using the Airtable CRM including adding contacts, creating deals, tracking payments, and using views.",
  "canonical": true
}
```

# Airtable CRM Quick Start

## 1) Open the Base
- Base: `Rebel CRM`
- Tables: `Contacts`, `Deals`, `Payments`

## 2) Add a Contact
- Go to `Contacts` → Add Email, First/Last Name, Type (B2B/B2C), Source.
- Optional: Company, Job Title, LinkedIn, Lead Quality, Next Follow Up.

## 3) Create a Deal
- Go to `Deals` → Add `Deal Name`, `Type`, select `Stage`.
- Link the `Contact` using the contact’s record.
- Add `Value`, `Expected Close`, and `Next Step`.

## 4) Track a Payment
- Go to `Payments` → Add `Invoice Number`, `Amount`, `Due Date`, `Status`.
- Link `Contact` and optionally `Deal`.

## 5) Use Views
- Configure views per `airtable-default-views.md` for quick filtering (New Leads, Active Pipeline, Due Now, etc.).

## 6) Optional Integrations
- Website form → Contacts (via webhook)
- Clay enrichment → update ICP Score and Enriched
- Instantly/Heyreach → campaigns from qualified contacts

## 7) Next Steps
- See `airtable-improvements-backlog.md` for prioritized enhancements.



