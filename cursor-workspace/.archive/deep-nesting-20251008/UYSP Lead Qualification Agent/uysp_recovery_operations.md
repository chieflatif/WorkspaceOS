# UYSP Recovery & Operations Guide
*Complete System Recovery, Backup Procedures, and Operational Framework*

## Table of Contents
1. [Emergency Recovery Procedures](#emergency-recovery-procedures)
2. [Backup & Version Control](#backup--version-control)
3. [Operational Monitoring](#operational-monitoring)
4. [Troubleshooting Framework](#troubleshooting-framework)
5. [Fallback Procedures](#fallback-procedures)
6. [Daily Operations](#daily-operations)

### System Recovery From Complete Failure

#### Project Recovery After Catastrophic Failure
Based on attached failure analysis document - this actually happened:

```bash
# Complete system recovery procedure
#!/bin/bash
echo "=== UYSP CATASTROPHIC RECOVERY ==="

# Step 1: Assess damage
echo "1. Checking what survived..."
ls -la workflows/ 2>/dev/null || echo "Workflows directory missing"
ls -la backups/ 2>/dev/null || echo "No backups found"
ls -la config/ 2>/dev/null || echo "Config missing"

# Step 2: Find ANY working backup
BACKUP_FOUND=false
for backup_dir in backups/*/; do
  if [ -f "$backup_dir/VERSION.txt" ]; then
    echo "Found backup: $backup_dir"
    cat "$backup_dir/VERSION.txt"
    BACKUP_FOUND=true
    LATEST_BACKUP="$backup_dir"
  fi
done

if [ "$BACKUP_FOUND" = false ]; then
  echo "CRITICAL: No backups found - starting from scratch"
  echo "Initializing new project structure..."
  mkdir -p {workflows,config,patterns,tests,backups,scripts}
  
  # Load critical patterns
  echo "HUMAN MUST provide pattern files 00, 01-05, 06"
  echo "These contain the exact implementation requirements"
fi

# Step 3: Restore from backup if found
if [ "$BACKUP_FOUND" = true ]; then
  read -p "Restore from $LATEST_BACKUP? (y/n) " -n 1 -r
  echo
  if [[ $REPLY =~ ^[Yy]$ ]]; then
    cp -r "$LATEST_BACKUP"/* ./ 2>/dev/null || echo "Partial restore only"
    echo "Restored from backup"
  fi
fi

# Step 4: Verify critical components
echo "4. Checking critical components..."
echo "Field normalization pattern: $([ -f patterns/00-field-normalization-mandatory.txt ] && echo 'FOUND' || echo 'MISSING - CRITICAL')"
echo "Testing protocol: $([ -f patterns/06-testing-reality.txt ] && echo 'FOUND' || echo 'MISSING - CRITICAL')"  
echo "Airtable schema: $([ -f config/airtable-schema.json ] && echo 'FOUND' || echo 'MISSING')"

# Step 5: Recovery checklist
echo "5. Recovery checklist:"
echo "[ ] Pattern 00 (field normalization) - MANDATORY first"
echo "[ ] Pattern 06 (reality testing) - MANDATORY verification"
echo "[ ] n8n environment variables set"
echo "[ ] TEST_MODE=true confirmed"
echo "[ ] Airtable base ID confirmed"
echo "[ ] All API credentials re-verified"
echo "[ ] Smart Field Mapper implemented FIRST"

echo "=== RECOVERY READY ==="

Root Cause Analysis IntegrationFrom attached failure analysis - these were the ACTUAL causes:90% of failures were caused by:Missing field normalization (45% of problems)Solution: ALWAYS implement Pattern 00 first
Verification: Test with 10 payload variations
Cursor AI lies about tool access (25% of problems)  Solution: Demand proof of tool failures
Verification: Test MCP commands directly
Platform gotchas unknown (20% of problems)Solution: Check Settings tabs, credential corruption
Verification: Manual UI checks required
International phone mishandling (10% of problems) - Solution: Add explicit routing in Phase 2 for non-US numbers
Repeated loops in fixes (from learnings) - Solution: Enforce 3-try limit with web_search escalation
Recovery Priority Order:
Field normalization implementation
1.5. Validate international phone handling with +44 test payload.
1.6. Check for loops: If error repeated 3+, search for solutions.
Reality-based testing setup
Platform gotcha prevention
Evidence-based verification
Only then build other features

Critical System FailuresIf Workflows Deleted/CorruptedImmediate Response:bash

# Check backup directory first
ls -la workflows/backups/

# Restore latest working version
cp workflows/backups/[latest-working].json workflows/

Recovery Steps:Import JSON via n8n UI (never via MCP - causes corruption)
Re-select ALL credentials in UI (corruption likely)
Enable "Always Output Data" on IF/Switch nodes
Test with single payload before full deployment
Document what caused the failure

If No Records Creating Despite "Success"Root Cause: 90% chance missing field normalization
Diagnosis Protocol:

1. Check webhook payload in execution logs
2. Verify Smart Field Mapper exists as first node
3. Check field variations against normalization code
4. Verify Airtable table IDs (not names)
5. Check expression syntax (spaces required)

Recovery Actions:Add Smart Field Mapper immediately after webhook
Update all downstream nodes to use normalized data
Re-test with all 10 payload variations
Export working configuration

If Costs SpikingImmediate Actions:

1. Set TEST_MODE=true in n8n variables
2. Check Daily_Costs table for actual spending
3. Lower DAILY_COST_LIMIT to halt further calls
4. Audit execution logs for API call loops

Investigation Steps:Check circuit breaker logs
Review enrichment cache hit rates
Verify retry logic isn't looping
Check if duplicate prevention working

If SMS Not SendingDiagnosis Checklist:DND list checked before send?
Time window validation passed?
10DLC limits under threshold?
SimpleTexting API credentials valid?
Phone number in E.164 format?

Recovery Process:Test with known good phone number
Check SimpleTexting dashboard for errors
Verify webhook delivery confirmations
Review Communications table for send attempts

Backup & Version ControlAutomated Backup SystemSession-Based Versioningbash

# After each successful component
./scripts/version-snapshot.sh [session] [version] "[description]"

# Example
./scripts/version-snapshot.sh 3 "v1.2" "Qualification working with field normalization"

Daily Backup Protocolbash

# Automatic daily backup (set as cron job)
#!/bin/bash
DATE=$(date +%Y%m%d)
BACKUP_DIR="backups/daily/$DATE"

mkdir -p "$BACKUP_DIR"
cp workflows/*.json "$BACKUP_DIR/"
cp config/*.env "$BACKUP_DIR/" 2>/dev/null || true

# Export Airtable schemas
airtable-mcp export_schema --base-id $AIRTABLE_BASE_ID > "$BACKUP_DIR/airtable-schema.json"

# Create manifest
echo "Backup created: $(date)" > "$BACKUP_DIR/manifest.txt"
echo "Workflows: $(ls workflows/*.json | wc -l)" >> "$BACKUP_DIR/manifest.txt"
echo "Component status: $(cat memory_bank/progress.md | grep '\[✓\]' | wc -l) complete" >> "$BACKUP_DIR/manifest.txt"

Recovery TestingWeekly Recovery Drillbash

# Simulate workflow deletion
mv workflows/uysp-lead-processing-v1.json workflows/deleted-test.json

# Restore from backup
cp backups/latest/uysp-lead-processing-v1.json workflows/

# Verify restoration
n8n-mcp get_workflow --name "uysp-lead-processing-v1"

# Test with single payload
testsprite send --url [webhook] --payload [test-payload-1]

# Confirm Airtable record created
airtable-mcp search_records --table-id [people] --filter "email='test@example.com'"

# Restore original (end test)
mv workflows/deleted-test.json workflows/uysp-lead-processing-v1.json

Version Control for Non-Technical UsersSimple Git Workflowbash

# After successful session
git add .
git commit -m "Session [N] complete: [component] working with evidence: [record-ids]"
git tag "session-[N]-complete"

# If something breaks, revert
git checkout "session-[N-1]-complete"

Folder-Based Backup (Git Alternative)bash

# After major milestones
cp -r uysp-implementation "uysp-implementation-$(date +%Y%m%d-%H%M)"

# Keep only last 5 versions
ls -dt uysp-implementation-* | tail -n +6 | xargs rm -rf

Operational MonitoringDaily Health ChecksSystem Status Dashboardjavascript

// Check via n8n-mcp daily
const healthCheck = {
  workflows: {
    main: await n8n.getWorkflow('uysp-lead-processing-v1'),
    utilities: await n8n.getWorkflow('uysp-daily-metrics-v1'),
    errors: await n8n.getWorkflow('uysp-error-handler-v1')
  },
  
  lastExecution: await n8n.getLastExecution('uysp-lead-processing-v1'),
  
  costs: await airtable.searchRecords({
    table: 'Daily_Costs',
    filter: `{date} = '${new Date().toISOString().split('T')[0]}'`
  }),
  
  metrics: {
    leadsProcessed: await getCountToday('People'),
    smsSent: await getCountToday('Communications'),
    meetingsBooked: await getCountToday('Meetings')
  }
};

Red Flag AlertsMonitor these conditions daily:No leads processed in 24 hours → Check webhook connectivity
Cost limit exceeded → Circuit breaker should have triggered
>50 items in human review queue → Scoring logic needs tuning
<90% field mapping success → New webhook variations detected
Zero SMS sent but qualified leads exist → Compliance blocking sends

Weekly Review ProtocolField Mapping Analysissql

-- Query Field_Mapping_Log for unknown fields
SELECT 
  unknown_field,
  COUNT(*) as occurrences,
  MIN(timestamp) as first_seen,
  MAX(timestamp) as last_seen,
  webhook_source
FROM Field_Mapping_Log 
WHERE timestamp >= date('now', '-7 days')
GROUP BY unknown_field, webhook_source
ORDER BY occurrences DESC

Actions: Add legitimate new field variations to Smart Field Mapper
Include international variations (e.g., 'phone_intl').Performance Metrics Reviewjavascript

// Weekly performance analysis
const weeklyMetrics = {
  processingTime: calculateAverage('People', 'processing_time'),
  enrichmentSuccess: calculateRate('People', 'enrichment_attempted', 'title_found'),
  smsConversion: calculateRate('Communications', 'sent_time', 'clicked'),
  meetingConversion: calculateRate('Communications', 'clicked', 'meeting_booked'),
  costPerMeeting: totalCosts / totalMeetings
};

Monthly OptimizationCost Optimization ReviewApollo API usage patterns
Cache hit rates improvement opportunities  
Qualification threshold adjustments
SMS template performance comparison

System Scaling PreparationIdentify bottlenecks in current architecture
Plan for increased lead volume
Review human review queue patterns
Prepare for Phase 2 features

Troubleshooting FrameworkSystematic Debugging ProtocolStep 1: Isolate the Problem

1. Is it affecting ALL leads or specific types?
2. When did it start? (check execution logs)
3. What changed recently? (check git log)
4. Is it platform-wide or workflow-specific?

Step 2: Check the Usual Suspects

Field Normalization Issues:
- New webhook field variations?
- Smart Field Mapper updated correctly?
- Downstream nodes using normalized data?

Platform Gotchas:
- "Always Output Data" toggles disabled?
- Credentials corrupted after update?
- Expression syntax missing spaces?
- Table IDs vs names issue?

API Issues:
- Rate limits exceeded?
- Authentication failures?
- Service outages?
Looping Fixes: If repeating 3+ times, STOP and web_search '[error] n8n workaround'.

Step 3: Evidence Collectionbash

# Get execution details
n8n-mcp get_execution --id [execution-id] --include-data

# Check Airtable for actual results
airtable-mcp search_records --table-id [table] --filter [relevant]

# Review error logs
airtable-mcp search_records --table-id [Error_Log] --filter "timestamp >= '$(date -d '1 hour ago')'"

# Check cost tracking
airtable-mcp search_records --table-id [Daily_Costs] --filter "date = '$(date +%Y-%m-%d)'"

Common Error Patterns & Solutions"No output data returned"Cause: Missing "Always Output Data" toggle
Solution: Enable in Settings tab of IF/Switch nodes
Prevention: Add to component checklist

"Cannot read property 'length' of undefined"Cause: Array expected but got undefined
Solution: Add null checks or default empty arrays
Prevention: Validate all array operations

"Expression error: filterByFormula"Cause: Missing spaces in expressions or nested quotes
Solution: Use {{ $json.field }} format consistently
Prevention: Context7 validation before deployment

"No authentication data defined on node"Cause: Credential IDs corrupted by programmatic updates
Solution: Re-select credentials in n8n UI
Prevention: Never update workflows via MCP

Fallback ProceduresWhen MCP Tools Fail CompletelyClaude Code Server Comprehensive Backup SystemFrom attached Claude Code Server Workflows document - COMPLETE implementation:bash

# Complete project setup when MCP fails
mkdir -p uysp-implementation/{workflows,config,scripts,docs,backups,tests,patterns}
cd uysp-implementation

# Initialize git version control
git init
echo "*.env" > .gitignore
echo "backups/" >> .gitignore

# Generate complete workflow from patterns
cat > scripts/generate-workflow.js <<'EOF'
const fs = require('fs');

function generateWebhookWorkflow() {
  const workflow = {
    "name": "uysp-lead-processing-v1",
    "nodes": [
      {
        "parameters": {
          "httpMethod": "POST",
          "path": "kajabi-leads",
          "authentication": "headerAuth",
          "headerAuth": {
            "name": "X-API-Key",
            "value": "={{ $credentials.webhookKey }}"
          }
        },
        "id": "webhook_receiver",
        "name": "Webhook Receiver",
        "type": "n8n-nodes-base.webhook",
        "typeVersion": 1,
        "position": [250, 300]
      },
      {
        "parameters": {
          "jsCode": "[FIELD_NORMALIZATION_CODE_HERE]"
        },
        "id": "smart_field_mapper",
        "name": "Smart Field Mapper",
        "type": "n8n-nodes-base.code",
        "typeVersion": 1,
        "position": [450, 300]
      }
    ],
    "connections": {
      "webhook_receiver": {
        "main": [
          [
            {
              "node": "smart_field_mapper",
              "type": "main",
              "index": 0
            }
          ]
        ]
      }
    }
  };
  
  fs.writeFileSync('workflows/webhook-receiver.json', JSON.stringify(workflow, null, 2));
  console.log('Workflow generated: workflows/webhook-receiver.json');
}
EOF

# Generate Airtable schema
cat > scripts/generate-airtable-schema.js <<'EOF'
[COMPLETE SCHEMA GENERATION CODE FROM ATTACHED DOC]
EOF

# Create comprehensive test suite  
cat > tests/run-tests.js <<'EOF'
[COMPLETE TEST RUNNER CODE FROM ATTACHED DOC]
EOF

Voice-Dictation Friendly CommandsFrom attached version control strategy:bash

# Save current work
echo 'alias save="./scripts/quick-save.sh"' >> ~/.bashrc

# Create version
echo 'alias version="./scripts/version-snapshot.sh"' >> ~/.bashrc

# List versions
echo 'alias versions="./scripts/list-versions.sh"' >> ~/.bashrc

# Restore version
echo 'alias restore="./scripts/restore-version.sh"' >> ~/.bashrc

Usage:"Save" - Quick backup
"Version 1 v1.0 foundation done" - Create version
"Versions" - List all versions
"Restore v1.0" - Go back to version

When n8n Platform Issues OccurCredential Corruption RecoveryFrom failure analysis - this happens frequently:bash

# Detect credential corruption
if [[ "$error" == *"No authentication data defined"* ]]; then
  echo "CREDENTIAL CORRUPTION DETECTED"
  echo "NEVER fix via MCP - will make worse"
  echo "HUMAN MUST:"
  echo "1. Open each node in n8n UI"
  echo "2. Click credential dropdown"
  echo "3. Re-select same credential" 
  echo "4. Save node"
  echo "5. Test workflow"
fi

Always Output Data Toggle RecoveryCannot be automated - MUST be manual:bash

# Check for "No output data returned" errors
if [[ "$error" == *"No output data returned"* ]]; then
  echo "ALWAYS OUTPUT DATA TOGGLE ISSUE"
  echo "HUMAN MUST:"
  echo "1. Open node in n8n UI"
  echo "2. Click Settings tab (NOT Parameters)"
  echo "3. Enable 'Always Output Data'"
  echo "4. Save node"
  echo "5. Apply to ALL IF and Switch nodes"
fi

When APIs Are DownApollo API OutageImmediate: Use cached data for recent leads
Fallback: Route to human review queue
Long-term: Queue for processing when restored

SimpleTexting API IssuesImmediate: Log SMS attempts for retry
Fallback: Switch to Twilio SMS if configured
Long-term: Implement SMS provider redundancy

Airtable OutageImmediate: Queue data locally via n8n
Fallback: Use backup database if configured
Long-term: Batch upload when restored

When Human Resources UnavailableAuto-Qualification BackupIf human review queue gets overwhelmed:Lower Review Thresholds: Route more leads to auto-qualify
Batch Processing: Process review queue weekly instead of daily
Conservative Scoring: Use stricter ICP score requirements
Automated Decisions: Use rule-based qualification for common cases

Daily OperationsMorning Startup (15 minutes)System Status Checkbash

# Run daily health check
./scripts/daily-health-check.sh

# Expected output:
# ✓ All workflows active
# ✓ Last execution: < 1 hour ago
# ✓ Costs under limit: $X of $50
# ✓ Field mapping: >90% success
# ✓ Review queue: < 50 items

Priority ActionsCheck human review queue (Airtable view)
Review overnight metrics (Daily_Metrics table)
Check for new field variations (Field_Mapping_Log)
Verify cost tracking (Daily_Costs table)

End of Day Wrap-up (10 minutes)Data Validationbash

# Verify day's processing
./scripts/daily-summary.sh

# Expected output:
# Leads processed: XXX
# SMS sent: XXX  
# Meetings booked: XXX
# Cost per meeting: $X.XX
# Field mapping success: XX%

Backup Verificationbash

# Confirm backups created
ls -la backups/daily/$(date +%Y%m%d)/

# Verify backup integrity
./scripts/test-backup-restoration.sh

Weekly Maintenance (30 minutes)Performance ReviewField Mapping: Add new variations discovered
Cost Optimization: Identify high-cost low-value operations  
Template Performance: A/B test results analysis
Error Patterns: Common issues and solutions

System UpdatesPattern Updates: Incorporate new learnings
Test Suite: Add edge cases discovered
Documentation: Update operational procedures
Backup Rotation: Archive old backups

Success Metrics & KPIsSystem Health IndicatorsDaily MetricsUptime: >99% (workflows executing successfully)
Processing Speed: <5 minutes average per lead
Field Mapping: >95% success rate
Cost Efficiency: <$5 per meeting booked
Error Rate: <1% of executions

Weekly TrendsLead Volume: Track growth/decline patterns
Qualification Rate: Monitor accuracy improvements
SMS Response: Track engagement trends
Meeting Quality: Confirm qualification accuracy

Business Impact TrackingMonth 1 TargetsMeetings Booked: 30+ total
System Reliability: 99%+ uptime
Cost Control: Under budget every day
Team Adoption: Zero manual workarounds needed

Growth IndicatorsProcessing Capacity: Ready for 2x volume
Feature Readiness: Phase 2 components planned
Operational Maturity: Self-healing systems
Knowledge Transfer: Team independence

Appendix: Quick ReferenceEmergency Contacts & Resourcesn8n Support: [Your support channel]
Airtable Support: support@airtable.com  
Apollo Support: support@apollo.io
SimpleTexting Support: support@simpletexting.com

Critical File Locations

/uysp-implementation/
├── workflows/backups/           # All workflow versions
├── config/environment.template  # Environment variables
├── memory_bank/progress.md      # Current status
├── tests/webhook-payloads.js    # Test data
└── scripts/                     # Operational scripts
    ├── daily-health-check.sh
    ├── backup-workflows.sh
    └── test-backup-restoration.sh

Quick Commandsbash

# System status
./scripts/daily-health-check.sh

# Emergency backup
./scripts/backup-workflows.sh "EMERGENCY-$(date +%H%M)"

# Restore latest
cp backups/latest/* workflows/

# Test system
testsprite send --url [webhook] --payload [test-1]
