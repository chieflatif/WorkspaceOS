#!/bin/zsh
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
SCHEMA_REL="cursor-workspace/context-engineering/critical-always/document-frontmatter.schema.json"
SCHEMA_PATH="$ROOT_DIR/$SCHEMA_REL"

if [ ! -f "$SCHEMA_PATH" ]; then
  echo "Schema not found: $SCHEMA_PATH" >&2
  exit 1
fi

# Requires jq installed
command -v jq >/dev/null 2>&1 || { echo "jq required" >&2; exit 2; }

errors=0

# Find markdown files
find "$ROOT_DIR" -type f -name "*.md" \( -not -path "*/assets/*" -a -not -path "*/node_modules/*" \) | while read -r file; do
  # Extract first fenced block labeled json frontmatter
  frontmatter=$(awk '/^```json frontmatter/{flag=1;next}/^```/{if(flag){flag=0;print "__END__"}}flag' "$file")
  if [ -z "$frontmatter" ]; then
    echo "[MISSING] $file has no json frontmatter block" >&2
    errors=$((errors+1))
    continue
  fi
  json=$(echo "$frontmatter" | sed '/^__END__$/d')
  # Validate minimally parseable
  if ! echo "$json" | jq empty >/dev/null 2>&1; then
    echo "[INVALID JSON] $file" >&2
    errors=$((errors+1))
    continue
  fi
  # Schema validation via ajv if available; otherwise check required keys
  if command -v ajv >/dev/null 2>&1; then
    if ! echo "$json" | ajv validate -s "$SCHEMA_PATH" -d - >/dev/null 2>&1; then
      echo "[SCHEMA FAIL] $file" >&2
      errors=$((errors+1))
    fi
  else
    for key in schema title type project owner created updated status tags related summary canonical; do
      if ! echo "$json" | jq -e ". | has(\"$key\")" >/dev/null; then
        echo "[MISSING KEY:$key] $file" >&2
        errors=$((errors+1))
      fi
    done
  fi
done

if [ "$errors" -gt 0 ]; then
  echo "Validation failed with $errors issue(s)." >&2
  exit 3
fi

echo "Frontmatter validation passed."

