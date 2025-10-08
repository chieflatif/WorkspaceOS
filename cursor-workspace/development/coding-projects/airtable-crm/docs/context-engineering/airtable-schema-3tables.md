```json frontmatter
{
  "schema": "cursor-workspace/context-engineering/critical-always/document-frontmatter.schema.json",
  "title": "Airtable CRM Schema - 3 Tables Design",
  "type": "doc",
  "project": "airtable-crm",
  "owner": "Latif Horst",
  "created": "2025-01-12",
  "updated": "2025-01-12",
  "status": "approved",
  "tags": ["airtable", "crm", "schema", "database"],
  "related": ["cursor-workspace/development/coding-projects/airtable-crm/README.md"],
  "externalLinks": [],
  "summary": "Complete schema definition for the 3-table Airtable CRM design including Contacts, Deals, and Payments with field types and relationships.",
  "canonical": true
}
```

# Airtable CRM Schema (3 Tables)

## Table 1: CONTACTS
Single table for all leads (B2B and B2C combined).

```json
{
  "Email": "Email (Primary Key)",
  "First Name": "Single line text",
  "Last Name": "Single line text",
  "Phone": "Phone number",
  "Type": "Single select: [B2B, B2C]",
  "Source": "Single select: [Website, LinkedIn, Referral, Import]",
  "Lead Magnet": "Single line text",
  "Status": "Single select: [New, Qualified, Engaged, Client, Dead]",
  "Company": "Single line text",
  "Job Title": "Single line text",
  "LinkedIn": "URL",
  "Company Size": "Single line text",
  "Industry": "Single line text",
  "ICP Score": "Number (0-100)",
  "Enriched": "Checkbox",
  "Lead Quality": "Single select: [Hot, Warm, Cold]",
  "Next Follow Up": "Date",
  "Last Contact": "Date",
  "Owner": "Single select: [Latif]",
  "Instantly Campaign": "Single line text",
  "Heyreach Campaign": "Single line text",
  "LinkedIn Connected": "Checkbox",
  "Notes": "Long text",
  "Pain Points": "Long text"
}
```

Key Views:
- New Leads, ICP Qualified, Hot Prospects, Follow Up Today, B2B Pipeline, B2C Pipeline

## Table 2: DEALS
Simple opportunity tracking with contact link.

```json
{
  "Deal Name": "Single line text",
  "Contact": "Link to Contacts (single)",
  "Type": "Single select: [Pipeline Rebel, Rebel HQ, Custom]",
  "Stage": "Single select: [Qualified, Meeting, Proposal, Negotiation, Won, Lost]",
  "Value": "Currency",
  "Expected Close": "Date",
  "Actual Close": "Date",
  "Service": "Single select: [B2B Consulting, Monthly Coaching, Skool Community, Custom Project]",
  "Monthly Amount": "Currency",
  "One-time Amount": "Currency",
  "Probability": "Percent",
  "Next Step": "Single line text",
  "Deal Notes": "Long text",
  "Lost Reason": "Single select: [Price, Timeline, Competition, No Decision]"
}
```

Auto-Probability:
```text
SWITCH({Stage},
  "Qualified", 25,
  "Meeting", 50,
  "Proposal", 75,
  "Negotiation", 90,
  "Won", 100,
  "Lost", 0
)
```

Key Views:
- Active Pipeline, Closing Soon, Won Deals, Lost Analysis

## Table 3: PAYMENTS
Simple revenue tracking with links to contact and deal.

```json
{
  "Contact": "Link to Contacts (single)",
  "Deal": "Link to Deals (single)",
  "Payment Type": "Single select: [Monthly, One-time, Setup Fee]",
  "Amount": "Currency",
  "Due Date": "Date",
  "Paid Date": "Date",
  "Status": "Single select: [Pending, Paid, Overdue, Cancelled]",
  "Payment Method": "Single select: [Stripe, ACH, Check, Wire]",
  "Invoice Number": "Single line text",
  "Notes": "Long text"
}
```

Key Views:
- Due Now, Overdue, Monthly Revenue, This Month
