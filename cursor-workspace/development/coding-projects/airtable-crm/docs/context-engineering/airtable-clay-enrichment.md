```json frontmatter
{
  "schema": "cursor-workspace/context-engineering/critical-always/document-frontmatter.schema.json",
  "title": "Clay Enrichment Workflow for Airtable CRM",
  "type": "doc",
  "project": "airtable-crm",
  "owner": "Latif Horst",
  "created": "2025-01-12",
  "updated": "2025-01-12",
  "status": "approved",
  "tags": ["airtable", "crm", "enrichment", "clay"],
  "related": ["cursor-workspace/development/coding-projects/airtable-crm/README.md"],
  "externalLinks": [],
  "summary": "Workflow specification for automatic Clay enrichment of Airtable CRM contacts with field mappings and sync view configuration.",
  "canonical": true
}
```

# Clay Enrichment Workflow

## Objective
Automatically enrich new Contacts with Clay, then write status/results back to Airtable.

## Airtable: Contacts Fields (key)
- Enrichment Status (Pending | Success | Failure)
- Enrichment Attempted (date)
- Enrichment Completed (date)
- Enrichment Source (Clay)
- Email Validation Status (Verified | Invalid | Unknown)
- Phone Validated (checkbox)
- Phone Country Code (text)
- Phone E164 (text)
- Location (Personal) (text)
- Company Description (long text)

## Sync View
Create view `To Enrich` on `Contacts`:
- Filter: `Enrichment Status` is empty OR `Enrichment Status = Pending`
- Optional: `Email` is not empty

## Clay Pull
- Source: Airtable `To Enrich` view
- Fields sent: Email, First Name, Last Name, Company, Phone (if present)

## Enrichment Steps (Clay)
- Company: name, website, description, size, industry
- Person: title, job history (if available), location (personal), LinkedIn URL
- Validation: email verification, phone validation/format → E.164 and country code

## Writeback Mapping
- On Success:
  - `Enrichment Status` → Success
  - `Enrichment Source` → Clay
  - `Enrichment Attempted` → today
  - `Enrichment Completed` → today
  - `Email Validation Status` → Verified/Invalid/Unknown
  - `Phone Validated` → true/false
  - `Phone Country Code`/`Phone E164`
  - `Company Description`
  - Update `Title` (Job Title), `Location (Personal)`, `Industry`, `Company Size`
- On Failure:
  - `Enrichment Status` → Failure
  - `Enrichment Attempted` → today

## n8n Workflow
- Trigger: hourly cron
- Steps:
  1) Query Airtable view `To Enrich`
  2) For each record, call Clay API
  3) Writeback to Airtable per mapping
  4) Log to `Activities` with `Activity Type = Transcript` if a transcript email is detected later

## Acceptance Tests
- Given a new Contact with email, after the run, status becomes Success/Failure
- Verified fields populated as expected; failures logged, no duplicates created



