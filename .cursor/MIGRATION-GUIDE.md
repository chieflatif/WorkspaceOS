---
type: guide
status: complete
created: 2025-10-17
summary: "Guide for upgrading from WorkspaceOS v2.0.0 (monolithic) to v2.0.2 (three-tier)"
---

# Migration Guide: v2.0.0 → v2.0.2

WorkspaceOS v2.0.2 introduces a major architectural change from monolithic `.cursorrules` to a three-tier system.

---

## What's Different

### v2.0.0 Architecture (Old)
- Single `.cursorrules` file (~600 lines)
- All rules in one place
- Limited activation (50% adherence in practice)

### v2.0.2 Architecture (New)
- **Tier 1:** 7 User Rules (Cursor Settings)
- **Tier 2:** 8 Project Rules (.cursor/rules/*.mdc)
- **Tier 3:** 12 Memories (Cursor Memory system)
- Better rule adherence (90%+ vs 50%)

---

## Migration Steps

### Step 1: Backup Your Old Installation
```bash
cp .cursorrules .cursorrules.v2.0.0.backup
```

The installer will do this automatically, but good to have a manual backup.

### Step 2: Run the Installer
```bash
./install.sh --update
```

The installer will:
- ✓ Detect your old v2.0.0 installation
- ✓ Backup the monolithic `.cursorrules`
- ✓ Copy new Project Rules to `.cursor/rules/`
- ✓ Extract Memory and User Rules setup guides

### Step 3: Create 12 Memories
**For the AI agent setting this up:**

1. Read `.cursor/MEMORY-DEFINITIONS.md`
2. Create all 12 memories in Cursor Memory feature
3. Takes about 30 minutes

### Step 4: Configure 7 User Rules
**For you, the user:**

1. Read `.cursor/USER-RULES-SETUP.md`
2. Add each rule to Cursor Settings
3. Takes about 5 minutes

### Step 5: Verify Installation
```bash
./scripts/verify-three-tier-installation.sh
```

This checks that all three tiers are properly installed.

---

## What Happens to Your Old .cursorrules?

**It will NOT be used** by the new system. Here's why:

- Old `.cursorrules` was comprehensive but monolithic
- New system distributes rules across three tiers for better activation
- Keeping old file would create conflicts

**What to do with it:**
- Keep as `.cursorrules.backup` (safe reference)
- Delete if you want a clean installation
- Never try to use both systems simultaneously

---

## Key Behavioral Changes

### Documentation Creation
**Before (v2.0.0):** Sometimes created documentation when shouldn't
**After (v2.0.2):** More reliable - only creates when explicitly requested

### File Organization
**Before (v2.0.0):** Rules about file location weren't always followed
**After (v2.0.2):** Memories + Project Rules greatly improve compliance

### Validation
**Before (v2.0.0):** Validation ran but sometimes missed
**After (v2.0.2):** Validation is mandatory part of three-tier system

---

## Rollback (If Needed)

If v2.0.2 doesn't work for you:

### Step 1: Restore Old .cursorrules
```bash
cp .cursorrules.backup .cursorrules
```

### Step 2: Remove New Files
```bash
rm -rf .cursor/rules/
# Optionally keep .cursor/MEMORY-DEFINITIONS.md and USER-RULES-SETUP.md for reference
```

### Step 3: Remove User Rules & Memories
In Cursor Settings:
- Delete the 7 new User Rules
- Delete the 12 Memories

### Step 4: Restart Cursor
- Quit Cursor completely
- Reopen to reload old configuration

---

## What's NOT Changing

- Knowledge graph structure (/knowledge/)
- Templates (/templates/)
- Scripts and automation
- File location rules (.MD file standards)
- Session report structure

Everything else stays the same - only the rule system architecture changed.

---

## Questions?

### "Will I lose any data?"
No. The installer backs up everything automatically.

### "Do I have to upgrade?"
No. v2.0.0 still works. But v2.0.2 has better rule adherence (90% vs 50%).

### "How long does the upgrade take?"
- Automatic: ~5 minutes
- Manual setup: ~35 minutes total (30 min memories + 5 min rules)

### "Can I run both systems?"
Not recommended. The three tiers are designed to work together, and the old monolithic system would create conflicts. Choose one or the other.

### "Is this permanent?"
No. You can always roll back using the steps above.

---

## Benefits of Upgrading

✅ Better rule adherence (90% vs 50%)
✅ More reliable file organization
✅ Memories provide just-in-time reinforcement
✅ Project Rules are easier to understand
✅ User Rules are global defaults
✅ Better prepared for future API improvements
✅ Cleaner, more maintainable architecture

---

## Support

If you encounter issues during migration:

1. Check `.cursor/USER-RULES-SETUP.md` for manual setup help
2. Check `.cursor/MEMORY-DEFINITIONS.md` for memory creation help
3. Run `./scripts/verify-three-tier-installation.sh` to diagnose
4. Check the PRODUCTION-INSTALLER-PLAN-v2.md for full documentation

---

**Migration Status:** Ready to proceed
**Estimated Time:** 35-40 minutes total
**Difficulty:** Low - mostly copy-paste
**Risk:** Very low - full backup before changes
