# Airtable CRM Default Views (Manual UI Setup)

The Airtable API does not support view creation reliably; configure these in the Airtable UI for the `Rebel CRM` base.

## Contacts
- New Leads: `Status = New`
- ICP Qualified: `ICP Score >= 70`
- Hot Prospects: `Lead Quality = Hot`
- Follow Up Today: `Next Follow Up = today`
- B2B Pipeline: `Type = B2B AND Status != Dead`
- B2C Pipeline: `Type = B2C AND Status != Dead`

## Deals
- Active Pipeline: `Stage in (Qualified, Meeting, Proposal, Negotiation)`
- Closing Soon: `Expected Close within next 30 days`
- Won Deals: `Stage = Won`
- Lost Analysis: `Stage = Lost`

## Payments
- Due Now: `Status = Pending AND Due Date <= today`
- Overdue: `Status = Overdue`
- Monthly Revenue: `Payment Type = Monthly AND Status = Paid`
- This Month: `Paid Date within current month`



