# n8n Credentials Guide (Airtable CRM)

## Principles
- Use n8n predefined credential types; let n8n manage headers and auth.
- Store secrets in n8n credentials, not hardcoded in nodes.
- Scope credentials to project workspace `H4VRaaZhd8VKQANf`.

## Credentials Matrix
- Airtable API Token
  - Type: Airtable API
  - Fields: Personal Access Token
  - Usage: All Airtable nodes (Contacts, Deals, Payments)

- Google Gmail (Primary)
  - Type: Google (Gmail)
  - Auth: OAuth2 (one-time consent)
  - Usage: Gmail search, send, tracking

- Google Calendar (Primary)
  - Type: Google (Calendar)
  - Auth: OAuth2 (one-time consent)
  - Usage: List events, read details

- Instantly
  - Type: HTTP Header Auth (nodeCredentialType: httpHeaderAuth)
  - Header: `Authorization: Bearer <INSTANTLY_API_KEY>` (set via credential)
  - Usage: HTTP Request nodes for campaign enrollment and webhooks verification

- Heyreach
  - Type: HTTP Header Auth (nodeCredentialType: httpHeaderAuth)
  - Header: `Authorization: Bearer <HEYREACH_API_KEY>` (set via credential)
  - Usage: HTTP Request nodes for campaign enrollment and webhooks verification

- OpenAI (optional for transcripts)
  - Type: OpenAI API
  - Field: API Key
  - Usage: LLM summarization node

## Configuration Notes
- Do not set `sendHeaders: true` manually; rely on credential binding.
- Verify each workflow references the correct credential by name.
- Webhook secrets: store as n8n environment variables or credentials; avoid plaintext in nodes.
- Rate limiting: enable retry/backoff on HTTP Request nodes.



