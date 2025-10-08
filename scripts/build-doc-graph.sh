#!/bin/zsh
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
OUTPUT_JSON="$ROOT_DIR/graph-docs.json"

command -v jq >/dev/null 2>&1 || { echo "jq required" >&2; exit 2; }

nodes_json='[]'
edges_json='[]'

# Map of file -> 1 to check seen
all_files=()

while IFS= read -r -d '' file; do
  all_files+=("$file")
  fm=$(awk '/^```json frontmatter/{flag=1;next}/^```/{if(flag){flag=0;print "__END__"}}flag' "$file") || true
  if [ -z "$fm" ]; then
    continue
  fi
  json=$(echo "$fm" | sed '/^__END__$/d')
  if ! echo "$json" | jq empty >/dev/null 2>&1; then
    continue
  fi
  rel_path=$(python3 - "$file" "$ROOT_DIR" <<'PY'
import os, sys
print(os.path.relpath(sys.argv[1], sys.argv[2]))
PY
)
  title=$(echo "$json" | jq -r .title)
  nodes_json=$(echo "$nodes_json" | jq --arg id "$rel_path" --arg title "$title" '. + [{id:$id,title:$title}]')

  # Process related links (existing functionality)
  for r in $(echo "$json" | jq -r '.related[]? // empty'); do
    edges_json=$(echo "$edges_json" | jq --arg s "$rel_path" --arg t "$r" '. + [{source:$s,target:$t,type:"related"}]')
  done

  # Process relationship types (new functionality)
  for rel_type in prerequisite complements supersedes; do
    for r in $(echo "$json" | jq -r ".relationships.${rel_type}[]? // empty"); do
      edges_json=$(echo "$edges_json" | jq --arg s "$rel_path" --arg t "$r" --arg rt "$rel_type" '. + [{source:$s,target:$t,type:$rt}]')
    done
  done

  # Process applies-to relationships
  for r in $(echo "$json" | jq -r '.["applies-to"][]? // empty'); do
    edges_json=$(echo "$edges_json" | jq --arg s "$rel_path" --arg t "$r" '. + [{source:$s,target:$t,type:"applies-to"}]')
  done

  # Process requires relationships
  for r in $(echo "$json" | jq -r '.requires[]? // empty'); do
    edges_json=$(echo "$edges_json" | jq --arg s "$rel_path" --arg t "$r" '. + [{source:$s,target:$t,type:"requires"}]')
  done
done < <(find "$ROOT_DIR" -type f -name "*.md" -print0)

jq -n --argjson nodes "$nodes_json" --argjson edges "$edges_json" '{nodes:$nodes,edges:$edges}' > "$OUTPUT_JSON"

echo "Graph written to $OUTPUT_JSON"

# Report orphans (nodes with zero degree)
orphan_count=0
while read -r id; do
  deg=$(jq --arg id "$id" '[.edges[] | select(.source==$id or .target==$id)] | length' "$OUTPUT_JSON")
  if [ "$deg" -eq 0 ]; then
    echo "[ORPHAN] $id" >&2
    orphan_count=$((orphan_count+1))
  fi
done < <(jq -r '.nodes[].id' "$OUTPUT_JSON")

if [ "$orphan_count" -gt 0 ]; then
  echo "$orphan_count orphan(s) detected." >&2
  exit 4
fi

echo "No orphans detected."
