# Airtable CRM Kajabi Migration Plan

## Export Strategy
- CONTACTS → Kajabi Contacts (direct mapping)
- DEALS → Kajabi Opportunities
- PAYMENTS → Kajabi Orders/Transactions

## Required Export Fields

Contacts Export Mapping:
```json
{
  "email": "Email",
  "first_name": "First Name",
  "last_name": "Last Name",
  "phone": "Phone",
  "company": "Company",
  "tags": "Type, Status, Lead Quality",
  "notes": "Notes + Pain Points combined"
}
```

Deals Export Mapping:
```json
{
  "contact_email": "Contact Email",
  "opportunity_name": "Deal Name",
  "stage": "Stage",
  "value": "Value",
  "close_date": "Actual Close",
  "notes": "Deal Notes"
}
```

## Process
1. Prepare clean exports from Airtable views filtered for in-scope records.
2. Validate data types and required fields; normalize emails and phone numbers.
3. Combine tags and notes fields per mapping; confirm total counts pre/post export.
