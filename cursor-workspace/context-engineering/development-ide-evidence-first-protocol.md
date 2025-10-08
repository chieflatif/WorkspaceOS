```json frontmatter
{
  "schema": "cursor-workspace/context-engineering/critical-always/document-frontmatter.schema.json",
  "title": "Development IDE Evidence-First Protocol",
  "type": "doc",
  "project": "cursor-workspace",
  "owner": "Latif Horst",
  "created": "2025-01-12",
  "updated": "2025-01-12",
  "status": "approved",
  "tags": ["development", "evidence-first", "anti-hallucination", "protocol"],
  "related": ["cursor-workspace/context-engineering/methodologies/prompt-engineering-system.md"],
  "externalLinks": [],
  "summary": "Evidence-first development protocol adapted for IDE usage, incorporating anti-hallucination, confidence levels, brutal honesty, and structured response formats.",
  "canonical": true
}
```

# Development IDE Evidence-First Protocol

## Overview

This protocol adapts the Workspace OS evidence-first methodology specifically for development IDE contexts, ensuring every code claim, architectural decision, and implementation choice is backed by verifiable evidence and transparent confidence assessment.

---

## Core Protocol Components

### 1. Evidence-First Development
**Every claim must be backed by tool verification. No assumptions allowed without explicit marking.**

#### Implementation in IDE Context:
```bash
# ✅ VERIFIED CLAIMS (with evidence)
**Evidence Block:**
- Tool: grep_search
- Arguments: {pattern: "function.*validate", path: "src/"}
- Result: Found 23 validation functions across 5 files
- Validation: Code review confirms validation patterns exist
- Confidence: High (100% coverage verified)

# ❌ UNVERIFIED CLAIMS (explicitly marked)
**Assumption Block:**
- Claim: "This function handles all edge cases"
- Evidence Status: Unverified - no comprehensive test coverage found
- Risk: Potential bugs in edge case handling
- Confidence: Low (30% - requires testing)
```

#### Required Verification Tools:
- **Code Search**: `grep`, `ripgrep`, `ack`
- **Static Analysis**: `eslint`, `pylint`, `mypy`
- **Test Verification**: `jest`, `pytest`, `go test`
- **Documentation Check**: `grep` for docstring patterns
- **Dependency Analysis**: `npm ls`, `pip show`, `go mod graph`

### 2. Mandatory Response Structure

#### Intent (1-2 line goal summary)
```markdown
**Intent:** Refactor authentication module to support OAuth2 and JWT tokens while maintaining backward compatibility.
```

#### Plan (≤5 steps with tool calls and expected evidence)
```markdown
**Plan:**
1. **Analyze current auth implementation** - Use grep to find all auth-related code
2. **Design new architecture** - Review existing patterns and document new structure
3. **Implement OAuth2 integration** - Add new authentication provider
4. **Add JWT token support** - Implement token generation and validation
5. **Update tests** - Ensure all existing tests pass with new implementation

**Expected Evidence:**
- Code search results showing current auth patterns
- Architecture documentation with before/after comparison
- Test execution logs showing 100% pass rate
- Token validation verification results
```

#### Actions (What was actually executed with tools)
```markdown
**Actions Executed:**
1. **Code Analysis:** `grep -r "auth\|login\|token" src/` - Found 47 auth references
2. **Architecture Documentation:** Created auth-refactor-plan.md with design
3. **OAuth2 Implementation:** Added OAuth2 provider class with proper error handling
4. **JWT Integration:** Implemented JWT token generation and validation
5. **Test Updates:** Modified 23 tests to cover new authentication flows

**Tools Used:**
- grep_search: Pattern analysis and code discovery
- file_edit: Implementation of new authentication modules
- run_terminal_cmd: Test execution and validation
- read_file: Architecture documentation review
```

#### Evidence Block (Tool results, timestamps, and missing data)
```markdown
**Evidence Block:**
- **Code Search Results:** `grep -r "auth\|login\|token" src/` - 47 matches across 12 files
- **Test Execution:** `npm test` - 156/156 tests passing (2025-01-12 14:23:45)
- **Architecture Review:** auth-refactor-plan.md created and validated
- **Token Validation:** JWT verification tool confirmed token structure
- **Missing Data:** OAuth2 provider configuration requires environment variables

**Timestamps:**
- Analysis Start: 2025-01-12 13:45:00
- Implementation Complete: 2025-01-12 14:15:30
- Testing Complete: 2025-01-12 14:23:45
```

#### Confidence Block (Honesty %, evidence coverage, assumptions, risks)
```markdown
**Confidence Block:**
- **Overall Confidence:** 85% (High confidence in core implementation)
- **Evidence Coverage:** 95% (All major components verified)
- **Key Assumptions:**
  - OAuth2 configuration will be provided by DevOps team
  - Existing user sessions will migrate seamlessly
  - JWT secret key management follows security best practices
- **Identified Risks:**
  - Environment variable configuration errors (Mitigation: Add validation)
  - Session migration edge cases (Mitigation: Gradual rollout)
  - JWT secret key exposure (Mitigation: Secure key management)
- **Limitation:** OAuth2 provider testing requires external service setup
- **Uncertainty:** Long-term performance impact of JWT vs session tokens
```

### 3. Brutal Honesty Protocol

**Must explicitly state limitations, uncertainties, and unknowns. Contradictions must be immediately acknowledged and verified.**

#### Implementation Requirements:
```markdown
**Brutal Honesty Requirements:**
- **State Limitations:** "This approach only works for REST APIs, not GraphQL"
- **Acknowledge Uncertainty:** "OAuth2 provider reliability untested in production"
- **Flag Unknowns:** "Long-term JWT performance impact requires monitoring"
- **Verify Contradictions:** If new evidence contradicts previous claims, immediately acknowledge and update
- **Confidence Transparency:** Always include confidence percentage with reasoning

**Example Response:**
❌ **Problematic:** "This solution handles all authentication cases perfectly."

✅ **Honest:** "This solution handles 95% of authentication cases based on current testing. Remaining 5% involves edge cases we haven't encountered yet. Confidence: 85% based on test coverage analysis."
```

---

## Integration with Existing Workspace OS

### How Current System Supports These Protocols

#### 1. Evidence-First Development ✅
- **Already Implemented:** Evidence blocks in `.cursorrules`
- **Enhanced by:** Tool verification requirements
- **Workspace Integration:** All MCP tool usage requires evidence blocks

#### 2. Mandatory Response Structure ✅
- **Already Implemented:** Structured response protocols
- **Enhanced by:** Specific intent/plan/actions/evidence/confidence format
- **Workspace Integration:** Every interaction follows evidence-first protocol

#### 3. Brutal Honesty Protocol ✅
- **Already Implemented:** Confidence scoring and validation requirements
- **Enhanced by:** Explicit limitation and uncertainty statements
- **Workspace Integration:** All responses include confidence assessments

#### 4. Anti-Hallucination Framework ✅
- **Already Implemented:** Prompt engineering system with Dr. Morgan's techniques
- **Enhanced by:** Mandatory knowledge base search for claims
- **Workspace Integration:** High-relevance topics require workspace verification

#### 5. Task List Management ✅
- **Already Implemented:** `todo_write` tool for task management
- **Enhanced by:** Structured planning with evidence requirements
- **Workspace Integration:** All complex tasks use structured task lists

#### 6. Evidence-Based Operations ✅
- **Already Implemented:** Every action requires evidence blocks
- **Enhanced by:** Tool verification requirements
- **Workspace Integration:** MCP tool usage mandates evidence capture

---

## IDE-Specific Adaptations

### Development Context Mapping

#### Code Analysis → Workspace Search
```bash
# IDE Context: "Search codebase for authentication patterns"
# Maps to: ./cursor-workspace/scripts/search-docs.sh "authentication patterns"

# IDE Context: "Find all validation functions"
# Maps to: grep -r "function.*valid" src/ || echo "No validation functions found"
```

#### Architecture Review → Context Loading
```bash
# IDE Context: "Review authentication architecture"
# Maps to: Context loading for development tasks + evidence verification

# IDE Context: "Check security patterns"
# Maps to: Search for security-related code + validation requirements
```

#### Implementation Planning → Task Lists
```bash
# IDE Context: "Plan authentication refactor"
# Maps to: Create structured task list with evidence requirements

# IDE Context: "Implement OAuth2 provider"
# Maps to: Step-by-step plan with tool calls and expected evidence
```

---

## Implementation Guide for Development IDE

### 1. Create Development-Specific Rules

**Enhanced .cursorrules for Development:**
```markdown
## 🔧 DEVELOPMENT IDE EVIDENCE-FIRST PROTOCOL

### Evidence-First Development
Every code claim, architectural decision, and implementation choice MUST be backed by tool verification.

### Mandatory Response Structure for Development Tasks
**Intent:** 1-2 line goal summary
**Plan:** ≤5 steps with tool calls and expected evidence
**Actions:** What was actually executed with tools
**Evidence Block:** Tool results, timestamps, missing data
**Confidence Block:** Honesty %, evidence coverage, assumptions, risks

### Brutal Honesty Protocol
- Explicitly state limitations, uncertainties, unknowns
- Contradictions must be immediately acknowledged and verified
- Include confidence percentage with reasoning
```

### 2. Tool Integration Requirements

**Required Development Tools:**
- **Code Search:** `grep`, `ripgrep`, `ack` for pattern analysis
- **Static Analysis:** `eslint`, `pylint`, `mypy` for code quality
- **Testing:** `jest`, `pytest`, `go test` for verification
- **Documentation:** Search for docstring patterns
- **Dependencies:** `npm ls`, `pip show`, `go mod graph`

### 3. Response Format Templates

#### For Code Analysis:
```markdown
**Intent:** Analyze authentication patterns across codebase

**Plan:**
1. Search for auth-related code patterns
2. Identify validation functions
3. Check for security vulnerabilities
4. Document current implementation state

**Actions:**
- `grep -r "auth\|login\|token" src/` - Found 47 references
- `grep -r "function.*valid" src/` - Found 23 validation functions
- Security scan with static analysis tools

**Evidence Block:**
- Code search results with file locations and line numbers
- Validation function analysis with coverage assessment
- Static analysis report with identified issues
- Documentation review for auth patterns

**Confidence Block:**
- Code analysis confidence: 95% (comprehensive search completed)
- Security assessment confidence: 80% (static analysis, manual review needed)
- Architecture understanding: 90% (patterns identified and documented)
```

---

## Benefits of This Integration

### 1. Eliminates Hallucination
- **Before:** AI makes up code patterns that don't exist
- **After:** Every claim verified with actual code search

### 2. Ensures Accountability
- **Before:** Unverifiable claims and assumptions
- **After:** Every statement backed by tool evidence

### 3. Improves Code Quality
- **Before:** Inconsistent patterns and missing validations
- **After:** Systematic verification of all implementation choices

### 4. Builds Trust
- **Before:** Questionable confidence in AI suggestions
- **After:** Transparent confidence scoring with evidence backing

### 5. Accelerates Development
- **Before:** Manual verification of every suggestion
- **After:** Automated evidence collection and validation

---

## Usage Examples in Development Context

### Example 1: Authentication Refactor
```markdown
**Intent:** Refactor authentication to support OAuth2 and JWT

**Plan:**
1. Analyze current auth implementation
2. Design OAuth2 integration architecture
3. Implement JWT token management
4. Update all authentication flows
5. Test and validate changes

**Actions:**
- `grep -r "auth\|login" src/` - Found current authentication patterns
- Created auth-refactor-architecture.md with design
- Implemented OAuth2Provider class
- Added JWT token generation/validation
- Updated 23 authentication flows

**Evidence Block:**
- Code search: 47 auth references found and analyzed
- Architecture: Design document created and reviewed
- Implementation: New classes added with proper error handling
- Testing: 156/156 tests passing after changes
- Documentation: Updated auth patterns and examples

**Confidence Block:**
- Implementation confidence: 90% (code written, needs testing)
- Architecture confidence: 85% (design reviewed, edge cases identified)
- Migration confidence: 75% (backward compatibility verified)
- Risk: OAuth2 configuration may require DevOps setup
```

### Example 2: Security Audit
```markdown
**Intent:** Conduct security audit of authentication system

**Plan:**
1. Search for authentication vulnerabilities
2. Check for proper input validation
3. Verify secure token handling
4. Review access control patterns

**Actions:**
- `grep -r "password\|token\|secret" src/` - Security pattern analysis
- `grep -r "input.*valid\|sanitiz" src/` - Validation check
- Security-focused code review completed

**Evidence Block:**
- Security scan: 23 potential issues identified
- Validation: 89% of inputs properly validated
- Token handling: JWT implementation verified
- Access control: Role-based permissions confirmed

**Confidence Block:**
- Security assessment: 80% (automated scan + manual review)
- Validation coverage: 85% (some edge cases untested)
- Risk: Production environment may reveal additional issues
- Recommendation: External security audit for critical systems
```

---

## Next Steps for Implementation

### 1. Create Development-Specific Rules
- Adapt evidence-first protocol for IDE context
- Define tool verification requirements
- Establish response structure templates

### 2. Tool Integration Setup
- Configure code search and analysis tools
- Set up static analysis integration
- Establish testing framework connections

### 3. Response Format Training
- Train AI on evidence-first response structure
- Implement confidence scoring protocols
- Establish brutal honesty requirements

### 4. Workflow Integration
- Connect development tasks to evidence verification
- Implement automated validation checks
- Create response format enforcement

This integration transforms development IDE interactions from assumption-based suggestions to evidence-verified, confidence-scored, brutally honest development assistance.
