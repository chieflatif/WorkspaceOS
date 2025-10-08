#!/bin/zsh
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
INBOX="$ROOT_DIR/cursor-workspace/transcripts/inbox"
PROCESSED="$ROOT_DIR/cursor-workspace/transcripts/processed"
TEMPLATE="$ROOT_DIR/cursor-workspace/transcripts/templates/transcript-summary-template.md"
DATE=$(date +%F)

mkdir -p "$INBOX" "$PROCESSED"

if [ "$#" -lt 1 ]; then
  echo "Usage: $0 /absolute/path/to/transcript.txt [project-path-related]" >&2
  exit 1
fi

SRC="$1"
REL=${2:-"cursor-workspace/context-engineering/memory-bank/progress.md"}

if [ ! -f "$SRC" ]; then
  echo "File not found: $SRC" >&2
  exit 2
fi

base=$(basename "$SRC")
dst="$INBOX/${DATE}-$base"
cp "$SRC" "$dst"

echo "Copied to inbox: $dst"

summary="$PROCESSED/${DATE}-transcript-summary-${base%.*}.md"
if [ -f "$TEMPLATE" ]; then
  cat "$TEMPLATE" > "$summary"
  # replace placeholders
  tmp=$(mktemp)
  sed "s/\\"created\\": \\\"YYYY-MM-DD\\\"/\\"created\\": \\\"$DATE\\\"/; s/\\"updated\\": \\\"YYYY-MM-DD\\\"/\\"updated\\": \\\"$DATE\\\"/" "$summary" > "$tmp" && mv "$tmp" "$summary"
  echo "\n### Source\n- Origin: Cursor export\n- File: \`$dst\`\n" >> "$summary"
  echo "\n### Related Docs\n- \`$REL\`" >> "$summary"
else
  echo "Template not found: $TEMPLATE" >&2
fi

echo "Summary scaffolded: $summary"

echo "Run: scripts/validate-frontmatter.sh && scripts/build-doc-graph.sh"

