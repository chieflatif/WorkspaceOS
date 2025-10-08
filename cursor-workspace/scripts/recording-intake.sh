#!/bin/zsh
# Usage: recording-intake.sh "/absolute/path/to/recording.mp4" "/Users/.../client-folder/call-recordings"
set -euo pipefail

if [ "$#" -lt 2 ]; then
  echo "Usage: $0 <recording_file> <destination_call_recordings_dir>" >&2
  exit 1
fi

SRC="$1"
DEST_DIR="$2"
BASENAME=$(basename "$SRC")
mkdir -p "$DEST_DIR"
DEST_PATH="$DEST_DIR/$BASENAME"
cp -n "$SRC" "$DEST_PATH"

HASH=$(shasum -a 256 "$DEST_PATH" | awk '{print $1}')
DATE=$(date +%Y-%m-%d)
ANALYSIS_MD="$DEST_DIR/../recording-analysis-$DATE.md"

cat >> "$ANALYSIS_MD" <<MD
# Recording Intake - $DATE

- File path: $DEST_PATH
- SHA-256 hash: $HASH
- Transcript location: (add when ready)
- Processing date: $(date +"%Y-%m-%d %H:%M:%S")

**Evidence Block**
> Tool: recording-intake.sh
> File: $BASENAME
> Hash: $HASH
> Confidence: High - file copied and hashed

MD

echo "Intake complete: $DEST_PATH"
