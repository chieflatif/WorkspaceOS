```json frontmatter
{
  "schema": "cursor-workspace/context-engineering/critical-always/document-frontmatter.schema.json",
  "title": "Airtable CRM Implementation Summary",
  "type": "doc",
  "project": "airtable-crm",
  "owner": "Latif Horst",
  "created": "2025-01-12",
  "updated": "2025-01-12",
  "status": "approved",
  "tags": ["airtable", "crm", "implementation", "summary"],
  "related": ["cursor-workspace/development/coding-projects/airtable-crm/README.md"],
  "externalLinks": [],
  "summary": "Implementation summary for Airtable CRM including base details, table IDs, link fields, and test record information.",
  "canonical": true
}
```

# Airtable CRM Implementation Summary

## Target Base
- Name: Rebel CRM
- Base ID: `appLQ9oeCLC3Haizt`

## Tables and IDs
- Contacts: `tblhWpEGIlUB4kvIO`
- Deals: `tblU11AqwlBbvDg6l`
- Payments: `tblkhjDEkOWCSGQ36`

## Key Link Fields
- Deals.Contact → Contacts (`fldyh5Q4rCyErepnp`)
- Deals.Payments → Payments (`fldSasLLf0UDv21Cy`)
- Payments.Contact → Contacts (`fldn6CCLhNQAmBJPj`)
- Payments.Deal → Deals (`fldOxEmYDFrcZ1fXL`)
- Contacts.Deals (inverse)
- Contacts.Payments (inverse)

## Test Records
- Contact: `recw33jatOfzaejqS`
- Deal (linked to Contact): `recc14DMOJxRZCbz7`
- Payment (linked to Contact & Deal): `recGAtdhsozHNjsE6`

## Next Steps
- Configure default Views per `airtable-default-views.md`
- Begin imports using CSV templates in `docs/assets/`



