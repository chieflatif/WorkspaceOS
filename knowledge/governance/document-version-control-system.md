---
type: guide
status: active
created: 2025-10-15
updated: 2025-10-15
tags: [version-control, document-management, automation, ai-behavior, safety]
purpose: Document the automatic version control system for workspace documents
relations:
  - "scripts/archive-document-version.sh"
  - "scripts/purge-old-versions.sh"
  - "scripts/safe-document-edit.sh"
---

# Document Version Control System

## Overview

WorkspaceOS includes an automatic document versioning system that archives documents before modifications, provides easy revert capability, and auto-purges old versions to prevent clutter.

**Problem Solved**: Unlike Claude artifacts (which maintain version history), when AI agents edit files directly in the workspace, version history can be lost. This system provides version control without Git's overhead and without file clutter.

## Architecture

### Core Components

1. **`archive-document-version.sh`** - Archive individual documents
2. **`purge-old-versions.sh`** - Auto-cleanup old versions
3. **`safe-document-edit.sh`** - AI workflow wrapper

### Storage Structure

```
.archive/
├── document-versions/
│   ├── 2025-10-15/
│   │   ├── assets-vibeos-final-recommendations-143022.md
│   │   ├── assets-vibeos-final-recommendations-150334.md
│   │   └── knowledge-governance-overview-161205.md
│   ├── 2025-10-14/
│   │   └── ...
│   └── 2025-10-08/  # Auto-purged after retention period
├── archive-log.txt    # Log of all archive operations
└── purge-log.txt      # Log of all purge operations
```

**Key Features**:
- Organized by date for easy navigation
- Timestamped filenames prevent conflicts
- Path-safe naming (slashes converted to dashes)
- Automatic cleanup after retention period (default: 7 days)

## Usage

### For AI Agents: Before Editing Any Document

**Recommended Workflow**:
```bash
# Before editing a document, archive it
./scripts/archive-document-version.sh archive <file-path>

# Or use the safe wrapper (recommended)
./scripts/safe-document-edit.sh <file-path>
```

**Example**:
```bash
# AI is about to edit recommendations document
./scripts/safe-document-edit.sh assets/vibeos-final-recommendations.md

# This automatically:
# 1. Archives current version
# 2. Shows file info
# 3. Confirms safety net is active
# 4. Shows recent versions

# Then AI proceeds with edits
```

### For Users: Reverting Changes

**List versions of a document**:
```bash
./scripts/archive-document-version.sh list assets/vibeos-final-recommendations.md
```

**Output**:
```
Versions of: assets/vibeos-final-recommendations.md
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  2025-10-15 150334 (45K) - .archive/document-versions/2025-10-15/assets-vibeos-final-recommendations-150334.md
  2025-10-15 143022 (22K) - .archive/document-versions/2025-10-15/assets-vibeos-final-recommendations-143022.md
  2025-10-14 183045 (20K) - .archive/document-versions/2025-10-14/assets-vibeos-final-recommendations-183045.md
```

**Restore a version**:
```bash
./scripts/archive-document-version.sh restore \
  .archive/document-versions/2025-10-15/assets-vibeos-final-recommendations-143022.md \
  assets/vibeos-final-recommendations.md
```

This will:
1. Archive the current version (safety net)
2. Restore the selected version
3. Log the operation

### Automatic Cleanup

**Run purge manually**:
```bash
./scripts/purge-old-versions.sh
```

**Set custom retention period**:
```bash
RETENTION_DAYS=14 ./scripts/purge-old-versions.sh
```

**Automate purge** (add to cron or run periodically):
```bash
# Daily at 2am
0 2 * * * cd /path/to/workspace && ./scripts/purge-old-versions.sh >> logs/purge.log 2>&1
```

## Integration with AI Agents

### Behavioral Pattern

AI agents should be trained to:
1. **Before modifying any document**: Call `safe-document-edit.sh`
2. **After major changes**: Remind user versions are available
3. **When user says "revert"**: List versions and offer restoration

### Prompt Engineering Pattern

Add to `.cursorrules`:
```
## Document Modification Protocol

Before modifying any existing document:
1. Archive current version: `./scripts/safe-document-edit.sh <file>`
2. Proceed with modifications
3. After completion, inform user that previous version is archived

When user requests revert:
1. List versions: `./scripts/archive-document-version.sh list <file>`
2. Ask which version to restore
3. Restore: `./scripts/archive-document-version.sh restore <archive> <file>`
```

## Benefits Over Alternatives

### vs. Git-Only Approach
- ✅ Faster (no commit overhead)
- ✅ Document-specific (not all-or-nothing)
- ✅ Automatic (no manual commits)
- ✅ Time-based retention (auto-cleanup)
- ✅ Easy AI integration

### vs. Manual Backups
- ✅ Automatic (AI-triggered)
- ✅ Organized (date-based structure)
- ✅ Auto-cleanup (no manual deletion needed)
- ✅ Easy revert (simple commands)

### vs. Claude Artifacts
- ✅ Works in file system (not just chat UI)
- ✅ Integrates with workspace tools
- ✅ Survives session changes
- ✅ Works with any AI agent

## Configuration

### Environment Variables

- `RETENTION_DAYS` - How long to keep archived versions (default: 7)
  ```bash
  export RETENTION_DAYS=14  # Keep versions for 14 days
  ```

### Archive Location

Default: `.archive/document-versions/`

To change, edit the scripts and update `ARCHIVE_BASE` variable.

## Maintenance

### Check Archive Size

```bash
du -sh .archive/document-versions/
```

### View Archive Log

```bash
tail -f .archive/document-versions/archive-log.txt
```

### View Purge Log

```bash
tail -f .archive/document-versions/purge-log.txt
```

### Manual Cleanup

If needed, manually delete old date directories:
```bash
rm -rf .archive/document-versions/2025-10-01
```

## Best Practices

### For AI Agents

1. **Always archive before edit**: No exceptions for "small" changes
2. **Log operations**: Use provided logging mechanisms
3. **Inform user**: After significant changes, mention version is saved
4. **Easy revert**: When user expresses regret, offer to list/restore versions

### For Users

1. **Review regularly**: Check archive size periodically
2. **Adjust retention**: If 7 days isn't enough, increase `RETENTION_DAYS`
3. **Verify restorations**: After restoring, check the document
4. **Use Git for long-term**: Version system is for short-term safety, use Git for permanent history

## Troubleshooting

### "Archive directory full"
**Solution**: Run `./scripts/purge-old-versions.sh` or decrease `RETENTION_DAYS`

### "Can't find archived version"
**Possible causes**:
- Version was purged (older than retention period)
- File wasn't archived before edit
**Solution**: Check purge log to see if it was deleted

### "Restore failed"
**Possible causes**:
- Archive file doesn't exist
- Incorrect path
**Solution**: Use `list` command to find correct archive path

## Future Enhancements

Potential improvements:
- [ ] Diff view between versions
- [ ] Compression for old archives
- [ ] Selective retention (keep weekly snapshots longer)
- [ ] Integration with Git (archive on commit)
- [ ] Web UI for browsing versions
- [ ] Automatic archiving on file watch

## Summary

The Document Version Control System provides:
- ✅ **Safety**: Never lose document versions
- ✅ **Simplicity**: Simple commands, clear structure
- ✅ **Automation**: AI-triggered, auto-cleanup
- ✅ **Performance**: Fast, no Git overhead
- ✅ **Flexibility**: Configurable retention, easy revert

This system enables confident AI-driven document editing with a safety net for reverting unwanted changes.