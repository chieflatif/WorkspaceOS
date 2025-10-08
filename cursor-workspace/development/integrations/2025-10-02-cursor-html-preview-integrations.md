```json frontmatter
{
  "schema": "cursor-workspace/context-engineering/critical-always/document-frontmatter.schema.json",
  "title": "Cursor HTML Preview: One-Click Live Server Setup",
  "type": "doc",
  "project": "cursor-workspace",
  "owner": "Latif Horst",
  "created": "2025-10-02",
  "updated": "2025-10-02",
  "status": "in_progress",
  "tags": ["integrations", "cursor", "html-preview"],
  "related": [
    "cursor-workspace/development/integrations/tool-connections.md",
    "cursor-workspace/context-engineering/memory-bank/progress.md"
  ],
  "externalLinks": [
    "https://marketplace.visualstudio.com/items?itemName=ritwickdey.LiveServer"
  ],
  "summary": "Recommend a single, fast integration to visualize HTML from Cursor using Live Server with live reload.",
  "canonical": true
}
```

## Recommended integration

Use Live Server (by Ritwick Dey). It spins up a local dev server with live reload so your HTML renders instantly after each save.

## Why this choice

- Minimal setup (under 60 seconds)
- Works reliably across typical front-end stacks
- Zero configuration for vanilla HTML/CSS/JS

## 60‑second setup

1. Open the Extensions view in Cursor and search for “Live Server” (author: Ritwick Dey). Install it.
2. Open any `.html` file.
3. Click “Go Live” in the status bar (bottom right) or right‑click the file → “Open with Live Server”.
4. Your default browser opens the rendered page; save to auto‑reload.

## Optional: keep the preview inside the editor

If your Cursor build supports an in‑editor browser tab, open the Command Palette and run “Simple Browser: Show”, then paste the Live Server URL (for example `http://127.0.0.1:5500/your-file.html`). This keeps preview and code side‑by‑side in Cursor.

## Troubleshooting

- Port busy: set a different port via settings → `liveServer.settings.port` (e.g., 5501).
- Not reloading: ensure you Save on Change, and that the HTML is served from the workspace (not outside the project root).
- Firewall prompts: allow local network access for Cursor/Node when prompted.

## Cross‑references

See `cursor-workspace/development/integrations/tool-connections.md` for general integration and credential guidance.



