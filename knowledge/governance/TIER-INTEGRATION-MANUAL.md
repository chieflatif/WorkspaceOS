---
type: guide
status: active
created: 2025-10-16
updated: 2025-10-16
tags: [tier-1, tier-2, integration, manual, architecture, governance]
relations: [TIER-1-ARCHITECTURE.md, TIER-1-IMPLEMENTATION-GUIDE.md, os-change-control-policy.md, WORKSPACEOS-1-DEFINITION.md]
summary: Technical manual for Tier 1 and Tier 2 integration. Explains boundaries, inheritance, modification procedures, upgrade strategies, and testing approaches.
---

# TIER 1 & TIER 2 INTEGRATION MANUAL

**Technical Guide for Architecture and Operations**

**Version:** 1.0.0  
**Status:** Active  
**Audience:** Developers, system architects, administrators  
**Last Updated:** 2025-10-16

---

## INTRODUCTION

This manual explains the **technical integration** between Tier 1 (global foundation) and Tier 2 (WorkspaceOS-1 specific) layers.

**What This Manual Covers:**
- How Tier 1 and Tier 2 architecturally integrate
- Boundaries between locked core and customizable layer
- Safe modification procedures for Tier 2
- Safe upgrade procedures for Tier 1
- Testing and validation strategies
- Rollback and recovery procedures

**What This Manual Is NOT:**
- A beginner's guide (see TIER-1-IMPLEMENTATION-GUIDE.md)
- An architectural specification (see TIER-1-ARCHITECTURE.md)
- A usage guide (see docs/USER-GUIDE.md)

---

## PART 1: ARCHITECTURE & DESIGN

### 1.1 Layered Architecture Model

```
┌──────────────────────────────────────────────────────────────┐
│ Layer 3: User Personalization (Individual)                  │
│  - User hotkeys, preferences, settings                       │
│  - Modified during: Installation per user                    │
│  - Scope: Individual person                                  │
└──────────────────────────────────────────────────────────────┘
                            ↑ (uses)
┌──────────────────────────────────────────────────────────────┐
│ Layer 2: WorkspaceOS-1 Customization (System-Specific)      │
│  - Business rules, workflows, expert systems                 │
│  - Modified during: Continuous development                   │
│  - Scope: WorkspaceOS-1 only                                 │
│  - Change control: Self-service (no approval needed)         │
└──────────────────────────────────────────────────────────────┘
                            ↑ (builds on)
┌──────────────────────────────────────────────────────────────┐
│ Layer 1: Shared Global Foundation (Core OS)                 │
│  - 7-stage pipeline, voice protocol, AI governance           │
│  - Modified during: Formal release cycles only               │
│  - Scope: All systems (WorkspaceOS-1, VibeOS, others)       │
│  - Change control: Formal approval required                  │
└──────────────────────────────────────────────────────────────┘
```

### 1.2 Inheritance Relationships

**Tier 2 INHERITS FROM Tier 1:**

```
Tier 1 Rule:     "Search workspace before answering"
                          ↓
Tier 2 Enhancement: "Search workspace AND CRM before answering sales questions"
                          ↓
Result:          Tier 1 rule is enhanced, not replaced
```

**Key Principle:** Tier 2 can ENHANCE Tier 1, never VIOLATE it.

### 1.3 Data Flow Integration

```
User Input
    ↓
[Tier 1: Input Processing] → Clean input (applies to everyone)
    ↓
[Tier 1: Intent Understanding] → Classify task (applies to everyone)
    ↓
[Tier 2: Context Loading] → Load WorkspaceOS-1 specific context
    ↓
[Tier 1: Knowledge Retrieval] → Get from workspace (applies to everyone)
    ↓
[Tier 2: Custom Workflows] → Apply business-specific logic
    ↓
[Tier 1: Solution Generation] → Create solution (applies to everyone)
    ↓
[Tier 1: Evidence Validation] → Verify (applies to everyone)
    ↓
[Tier 1: Response Formatting] → Format (applies to everyone)
    ↓
[Tier 1: Quality Assurance] → Final check (applies to everyone)
    ↓
User Output
```

---

## PART 2: BOUNDARIES & CONSTRAINTS

### 2.1 Tier 1 Boundaries (What's Locked)

**You CANNOT modify:**
- The 5 core principles (Evidence-First, Tool-First, etc.)
- The 7-stage pipeline structure
- Voice-first protocol rules
- Documentation standards (frontmatter requirements)
- Three-tier validation framework

**Why:** These are shared with VibeOS and other systems.

### 2.2 Tier 2 Boundaries (What's Flexible)

**You CAN modify:**
- Business-specific rule implementations
- Workflow automations
- Expert system integrations
- Custom context loading
- Personal communication style rules
- WorkspaceOS-1 specific validations

**Why:** These are unique to WorkspaceOS-1 and don't affect other systems.

### 2.3 Constraint Validation

**Constraint 1: No Tier 1 Override**
```
✓ ALLOWED:   Add WorkspaceOS-specific validation ON TOP OF Tier 1
✗ NOT ALLOWED: Remove or bypass Tier 1 validation
```

**Constraint 2: No Tier 1 Modification**
```
✓ ALLOWED:   Reference Tier 1 rules in Tier 2
✗ NOT ALLOWED: Change Tier 1 rules without approval
```

**Constraint 3: No Scope Bleed**
```
✓ ALLOWED:   Add WorkspaceOS-1 specific business logic
✗ NOT ALLOWED: Add logic that would apply globally
```

---

## PART 3: MODIFICATION PROCEDURES

### 3.1 Modifying Tier 2 (Self-Service)

**When:** You want to change WorkspaceOS-1 specific rules

**Process:**

1. **Identify the change**
   ```
   What are you modifying? (e.g., "Add email validation workflow")
   Which part of Tier 2? (e.g., "PERSONALIZATION INTEGRATION section")
   ```

2. **Check Tier 1 compatibility**
   ```
   Does this violate Tier 1 principles? NO
   Does this bypass 7-stage pipeline? NO
   Does this affect other systems? NO
   → Safe to proceed
   ```

3. **Create backup**
   ```bash
   cp .cursorrules .cursorrules.backup-$(date +%Y%m%d-%H%M%S)
   ```

4. **Make the change**
   - Edit `.cursorrules` lines 273+ (Tier 2 section)
   - Add your modification
   - Keep Tier 1 section (lines 1-270) untouched

5. **Verify integration**
   ```bash
   ./scripts/validate-tier1-integration.sh
   ```
   Should return: PASS

6. **Test**
   - Manual testing of new behavior
   - Verify existing functionality still works
   - Check for unintended side effects

7. **Commit**
   ```bash
   git add .cursorrules
   git commit -m "Add: [description of change]"
   git push origin main
   ```

**Example: Add Custom Email Validation**
```bash
# Step 1: Backup
cp .cursorrules .cursorrules.backup-20251016

# Step 2: Edit .cursorrules (Tier 2 section)
# Add under "PERSONALIZATION INTEGRATION":
# - Validate emails with company domain whitelist
# - Check against CRM before processing

# Step 3: Verify
./scripts/validate-tier1-integration.sh
# Output: PASS

# Step 4: Test manually - verify emails work
# Step 5: Commit
git add .cursorrules
git commit -m "Add: Email validation with company domain whitelist"
git push origin main
```

### 3.2 Modifying Tier 1 (Formal Process)

**When:** You need to change a core principle or global rule

**Process:**

1. **Document the need**
   ```markdown
   # Change Request: Add Context-Aware Principle
   
   Current: 5 principles only
   Proposed: Add 6th principle (Context-Aware)
   Why: Would improve response quality 15%
   Impact: Affects all systems (WorkspaceOS, VibeOS)
   ```

2. **Follow Change Control Protocol**
   - See: `os-change-control-policy.md`
   - Get explicit user approval
   - Document justification
   - Identify impact

3. **Test thoroughly**
   - Test with WorkspaceOS-1
   - Verify no regressions
   - Test with VibeOS if applicable

4. **Update version**
   ```
   Current: 1.0.0
   New: 1.1.0 (if backwards compatible)
     OR 2.0.0 (if breaking changes)
   ```

5. **Update all documentation**
   - TIER-1-ARCHITECTURE.md
   - .cursorrules (Tier 1 section)
   - TIER-1-IMPLEMENTATION-GUIDE.md

6. **Notify stakeholders**
   - Document in logs/os-changes.log
   - Notify all systems that use Tier 1

---

## PART 4: UPGRADE PROCEDURES

### 4.1 Upgrading Tier 1 (Breaking Changes)

**Scenario:** Tier 1 is upgraded to v2.0.0 with breaking changes

**Pre-Upgrade Checklist:**
- [ ] Read entire change specification
- [ ] Understand breaking changes
- [ ] Review migration guide
- [ ] Backup current state
- [ ] Notify team

**Upgrade Steps:**

1. **Backup current state**
   ```bash
   ./scripts/auto-backup.sh
   cp .cursorrules .cursorrules.v1.0.0-backup
   ```

2. **Download new Tier 1**
   ```
   Get updated Tier 1 specification
   Review differences from v1.0.0 to v2.0.0
   ```

3. **Merge carefully**
   ```
   Tier 1 (lines 1-270): Replace entirely
   Tier 2 (lines 273+): Keep unchanged (review for conflicts)
   Version marker: Update to 2.0.0
   ```

4. **Test integration**
   ```bash
   ./scripts/check-tier1-health.sh
   ./scripts/validate-tier1-integration.sh
   ./scripts/audit-tier1-compliance.sh
   ```
   All should return: PASS

5. **Validate Tier 2 still works**
   - Manually test WorkspaceOS-1 features
   - Verify custom rules still apply
   - Check for conflicts

6. **Document upgrade**
   ```
   Upgraded from: 1.0.0
   Upgraded to: 2.0.0
   Date: 2025-10-16
   Breaking changes: [list]
   Migration: [how it was done]
   Status: Success
   ```

7. **Commit**
   ```bash
   git add .cursorrules TIER-1-ARCHITECTURE.md
   git commit -m "Upgrade Tier 1 from v1.0.0 to v2.0.0 - [breaking changes]"
   git push origin main
   ```

### 4.2 Upgrading Tier 1 (Non-Breaking Changes)

**Scenario:** Tier 1 is upgraded to v1.1.0 with backwards-compatible changes

**Process:**

1. **Identify backwards compatibility**
   - New features don't affect existing behavior
   - No modifications to core principles
   - All old rules still work

2. **Merge changes**
   ```
   Tier 1: Add new sections/rules
   Keep existing sections unchanged
   Version marker: Update to 1.1.0
   ```

3. **Test**
   ```bash
   ./scripts/validate-tier1-integration.sh
   ```
   Should return: PASS

4. **Minimal validation needed**
   - Existing Tier 2 rules unaffected
   - No migration needed
   - Can upgrade immediately

---

## PART 5: ROLLBACK & RECOVERY

### 5.1 Rollback Tier 2 Changes

**Scenario:** Tier 2 change caused problems

**Process:**

1. **Identify the problem**
   - What broke?
   - When did it break?
   - Which commit caused it?

2. **Restore backup**
   ```bash
   # Find closest backup
   ls -la .cursorrules.backup-*
   
   # Restore
   cp .cursorrules.backup-20251016-143000 .cursorrules
   ```

3. **Verify restoration**
   ```bash
   ./scripts/validate-tier1-integration.sh
   # Should return: PASS
   ```

4. **Test**
   - Manual testing
   - Verify problem is gone
   - Check system is stable

5. **Commit rollback**
   ```bash
   git add .cursorrules
   git commit -m "Rollback: [describe what was rolled back and why]"
   git push origin main
   ```

6. **Investigate root cause**
   - What went wrong?
   - How to prevent it next time?
   - Document lessons learned

### 5.2 Rollback Tier 1 Changes

**Scenario:** Tier 1 upgrade caused issues

**Process:**

1. **Identify the problem**
   - Where did it fail?
   - Which Tier 1 change caused it?
   - Is Tier 2 affected?

2. **Stop using new Tier 1**
   ```bash
   # Restore previous Tier 1 version
   git revert [commit-hash-of-tier1-upgrade]
   ```

3. **Verify restoration**
   ```bash
   ./scripts/check-tier1-health.sh
   ./scripts/validate-tier1-integration.sh
   # Both should return: PASS
   ```

4. **Contact Tier 1 maintainers**
   - Report the issue
   - Provide details about failure
   - Ask for fix or alternative

5. **Document issue**
   ```markdown
   # Issue Report
   
   Tier 1 Version: 2.0.0
   Issue: [description]
   Impact: [what broke]
   Workaround: [how you're working around it]
   ```

---

## PART 6: TESTING STRATEGIES

### 6.1 Testing Tier 2 Changes

**Before committing:**

1. **Manual functional testing**
   ```
   Does the new rule work?
   Does the new workflow execute correctly?
   Does it produce expected output?
   ```

2. **Integration testing**
   ```
   Does it break existing Tier 2 rules?
   Does it conflict with any Tier 1 rules?
   Does it still honor 7-stage pipeline?
   ```

3. **Validation testing**
   ```bash
   ./scripts/validate-tier1-integration.sh
   # Must return: PASS
   ```

4. **Edge case testing**
   ```
   What happens with unusual input?
   How does it handle errors?
   Does it fail gracefully?
   ```

### 6.2 Testing Tier 1 Upgrades

**Before deploying:**

1. **Documentation review**
   - Read all changes
   - Understand impact
   - Identify potential conflicts

2. **Staged testing**
   ```
   1. Test in isolated environment first
   2. Test with Tier 2 unchanged
   3. Test with sample Tier 2 customizations
   4. Verify backwards compatibility
   ```

3. **Full validation**
   ```bash
   ./scripts/check-tier1-health.sh
   ./scripts/validate-tier1-integration.sh
   ./scripts/audit-tier1-compliance.sh
   # All must return: PASS
   ```

4. **Regression testing**
   ```
   All existing features still work?
   All existing workflows still execute?
   No unintended side effects?
   Performance unchanged?
   ```

---

## PART 7: TROUBLESHOOTING INTEGRATION ISSUES

### 7.1 Problem: "Tier 2 change broke existing functionality"

**Diagnosis:**

1. Run validation scripts:
   ```bash
   ./scripts/validate-tier1-integration.sh
   ```

2. Check what changed:
   ```bash
   git diff HEAD~1 .cursorrules
   ```

3. Identify conflict with Tier 1:
   - Does new rule override Tier 1 principle?
   - Does it bypass 7-stage pipeline?
   - Does it violate evidence-first methodology?

**Solution:**

1. Rollback the change
2. Review the modification
3. Ensure it doesn't violate Tier 1
4. Retry with Tier 1-compatible approach

### 7.2 Problem: "Tier 1 upgrade seems to conflict with Tier 2"

**Diagnosis:**

1. Review what changed in Tier 1:
   ```
   Compare old Tier 1 vs new Tier 1
   Identify specific changes
   ```

2. Review current Tier 2:
   ```
   Does Tier 2 reference old Tier 1 behavior?
   Does Tier 2 assume old Tier 1 structure?
   ```

3. Identify specific conflict:
   - Which Tier 2 rule breaks?
   - Why does it break with new Tier 1?
   - Is it Tier 1's fault or Tier 2's fault?

**Solution:**

1. If Tier 1 change is breaking:
   - Contact Tier 1 maintainers
   - Request fix or migration guide

2. If Tier 2 needs update:
   - Update Tier 2 to work with new Tier 1
   - Test thoroughly
   - Document changes

### 7.3 Problem: "Can't tell if I should modify Tier 1 or Tier 2"

**Decision Tree:**

```
Is this change:

1. About core principles?
   YES → Tier 1 (needs approval)
   NO → Go to 2

2. About 7-stage pipeline?
   YES → Tier 1 (needs approval)
   NO → Go to 3

3. About voice protocol?
   YES → Tier 1 (needs approval)
   NO → Go to 4

4. About WorkspaceOS-1 specifically?
   YES → Tier 2 (self-service)
   NO → Go to 5

5. About AI behavior in general?
   YES → Tier 1 (needs approval)
   NO → Go to 6

6. About business processes?
   YES → Tier 2 (self-service)
   NO → Tier 2 (self-service, unless unsure)
```

---

## PART 8: MAINTENANCE & MONITORING

### 8.1 Regular Health Checks

**Weekly:**
```bash
./scripts/check-tier1-health.sh
```

**Monthly:**
```bash
./scripts/validate-tier1-integration.sh
./scripts/audit-tier1-compliance.sh
```

**After every change:**
```bash
./scripts/validate-tier1-integration.sh
```

### 8.2 Documentation Updates

**When modifying Tier 2:**
- Update comments in .cursorrules
- Document new rules/workflows
- Update logs/changes

**When upgrading Tier 1:**
- Update TIER-1-ARCHITECTURE.md
- Update TIER-1-IMPLEMENTATION-GUIDE.md
- Update version numbers
- Document breaking changes

### 8.3 Audit Trail

**Maintain records of:**
- All Tier 1 upgrades (version, date, changes)
- All significant Tier 2 modifications
- All rollbacks (reason, impact)
- All issues and resolutions
- All validation results

---

## PART 9: BEST PRACTICES

### 9.1 Do This

✅ **Understand Tier 1 before modifying Tier 2**
- Read TIER-1-ARCHITECTURE.md first
- Know what you can and cannot do
- Ask if unsure

✅ **Test thoroughly**
- Run validation scripts
- Test manually
- Check for side effects
- Verify backwards compatibility

✅ **Document everything**
- Comment your Tier 2 changes
- Explain why modifications needed
- Document any Tier 1 limitations
- Record all decisions

✅ **Backup before major changes**
```bash
cp .cursorrules .cursorrules.backup-$(date +%Y%m%d-%H%M%S)
```

✅ **Commit frequently**
- Small, focused commits
- Clear commit messages
- Easy to understand changes
- Easy to rollback if needed

### 9.2 Don't Do This

❌ **Don't modify Tier 1 casually**
- Not without approval
- Not without testing
- Not without documentation
- Always use formal process

❌ **Don't bypass Tier 1 rules**
- Don't skip evidence verification
- Don't remove validation
- Don't disable core principles
- Always respect locked core

❌ **Don't make changes without backing up**
- Always backup first
- Always test after
- Always commit with clear messages

❌ **Don't assume Tier 1 changes are backwards compatible**
- Always test
- Always verify
- Always check for conflicts
- Always document changes

---

## PART 10: QUICK REFERENCE

### File Locations

```
.cursorrules (Tier 1: lines 1-270, Tier 2: lines 273+)
knowledge/governance/TIER-1-ARCHITECTURE.md (Tier 1 spec)
knowledge/governance/TIER-1-IMPLEMENTATION-GUIDE.md (How to work with it)
knowledge/governance/os-change-control-policy.md (Tier 1 change process)
scripts/check-tier1-health.sh (Verify Tier 1 integrity)
scripts/validate-tier1-integration.sh (Verify Tier 1/Tier 2 separation)
scripts/audit-tier1-compliance.sh (Audit compliance)
```

### Common Commands

```bash
# Backup before changes
cp .cursorrules .cursorrules.backup-$(date +%Y%m%d-%H%M%S)

# Restore from backup
cp .cursorrules.backup-YYYYMMDD-HHMMSS .cursorrules

# Verify after changes
./scripts/validate-tier1-integration.sh

# Check health
./scripts/check-tier1-health.sh

# Audit compliance
./scripts/audit-tier1-compliance.sh

# Commit changes
git add .cursorrules
git commit -m "Description"
git push origin main
```

### Change Decision Matrix

| Type of Change | Location | Approval | Testing | Breaking |
|---|---|---|---|---|
| Core principle | Tier 1 | Required | Extensive | Possible |
| Pipeline stage | Tier 1 | Required | Extensive | Possible |
| Business rule | Tier 2 | Not needed | Moderate | Unlikely |
| Workflow | Tier 2 | Not needed | Moderate | Unlikely |
| Comment | Both | Not needed | None | No |

---

## SUMMARY

### Key Takeaways

✅ **Tier 1 is the locked foundation** - Shared, controlled, stable  
✅ **Tier 2 is your customization space** - Flexible, self-service, enhancing  
✅ **Boundaries are clear** - Lines 1-270 vs 273+  
✅ **Integration is by design** - Tier 2 builds ON Tier 1  
✅ **Testing is critical** - Always validate changes  
✅ **Rollback is possible** - Backups and versioning enable recovery  
✅ **Procedures matter** - Follow processes for consistency  

---

**Status:** Tier 1 & Tier 2 Integration Manual Complete  
**Version:** 1.0.0  
**Last Updated:** 2025-10-16  
**For Questions:** See TIER-1-ARCHITECTURE.md or os-change-control-policy.md
