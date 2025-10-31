#!/bin/bash

# Archive Processed Transcript Script
# Purpose: Move analyzed transcript from intake folder to processed archive
# Usage: ./archive-processed-transcript.sh <filename-in-intake>
# After this runs, the intake folder stays clean and ready for new drops

set -e

WORKSPACE_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
INTAKE_DIR="$WORKSPACE_ROOT/assets/transcripts/manual-intake"
PROCESSED_DIR="$WORKSPACE_ROOT/assets/transcripts/processed"
TIMESTAMP=$(date +"%Y-%m-%d")

# Help text
show_help() {
    echo "📦 Archive Processed Transcript"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo ""
    echo "Usage: ./archive-processed-transcript.sh <filename>"
    echo ""
    echo "Example: ./archive-processed-transcript.sh 'Ben Fallon and LATIF HORST_otter_ai.txt'"
    echo ""
    echo "Available files in manual-intake:"
    ls -1 "$INTAKE_DIR"/*.txt 2>/dev/null | xargs -n 1 basename || echo "  (none)"
    echo ""
}

# Check if filename provided
if [ -z "$1" ]; then
    echo "❌ Error: No filename provided"
    echo ""
    show_help
    exit 1
fi

FILENAME="$1"
SOURCE_FILE="$INTAKE_DIR/$FILENAME"

# Check if file exists
if [ ! -f "$SOURCE_FILE" ]; then
    echo "❌ Error: File not found in manual-intake: $FILENAME"
    echo ""
    show_help
    exit 1
fi

# Ensure processed directory exists
mkdir -p "$PROCESSED_DIR"

# Create archive filename with timestamp
ARCHIVE_FILENAME="${TIMESTAMP}-${FILENAME}"
ARCHIVE_FILE="$PROCESSED_DIR/$ARCHIVE_FILENAME"

echo "📦 Archiving Processed Transcript"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "📄 Filename: $FILENAME"
echo "📁 From: assets/transcripts/manual-intake/"
echo "📁 To: assets/transcripts/processed/"
echo "🏷️  Archive name: $ARCHIVE_FILENAME"
echo ""

# Move file to archive
mv "$SOURCE_FILE" "$ARCHIVE_FILE"

echo "✅ Transcript archived successfully!"
echo ""
echo "📊 Archive Summary:"
echo "   Source: $FILENAME"
echo "   Archived: $ARCHIVE_FILENAME"
echo ""

# Show current intake status
REMAINING=$(find "$INTAKE_DIR" -name "*.txt" 2>/dev/null | wc -l)
echo "🗂️  Intake Folder Status:"
echo "   Remaining files: $REMAINING"

if [ "$REMAINING" -eq 0 ]; then
    echo "   ✅ Intake folder is clean!"
else
    echo "   ⚠️  Still processing: $REMAINING files"
fi

echo ""
echo "📝 Processed Archive Now Contains:"
ARCHIVE_COUNT=$(find "$PROCESSED_DIR" -name "*.txt" 2>/dev/null | wc -l)
echo "   $ARCHIVE_COUNT archived transcripts"
echo ""


