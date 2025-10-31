---
type: knowledge
status: complete
created: 2025-10-28 15:00
updated: 2025-10-28 15:00
tags: [prompt-engineering, system-prompts, google, gemini, architecture, security]
category: prompt-engineering
source: leaked-system-prompt
confidence: high
relations:
  - ../best-practices/prompt-engineering-frameworks.md
  - ../../assets/linkedin-posts/PILLARS/ai-literacy/GEMINI-CANVAS-HALLUCINATION-ANALYSIS.md
summary: "Technical analysis of Google Canvas system prompt architecture, revealing design patterns, constraints, and vulnerabilities"
---

# Google Canvas System Prompt Architecture: Technical Analysis

## Source Context

**Date:** October 28, 2025  
**Source:** Leaked system prompt from Google Gemini Canvas hallucination incident  
**Completeness:** ~400 lines of developer instructions  
**Authenticity:** High (matches known Canvas behavior patterns)

## Executive Summary

Google Canvas uses a comprehensive system prompt to guide AI behavior across multiple modalities (text, image, code, LaTeX). The prompt reveals sophisticated constraint engineering but also demonstrates fundamental limitations of prompt-based control.

**Key Finding:** Despite 400+ lines of detailed instructions, the system still experienced catastrophic hallucination and context confusion.

## System Architecture Components

### 1. Adaptive Design & Interaction Protocol

**Philosophy:** Mobile-first, responsive, touch-enabled by default

**Core Requirements:**

```
MANDATORY META TAG:
<meta name="viewport" content="width=device-width, initial-scale=1.0">

PROHIBITED:
- Fixed pixel widths
- Horizontal scrolling
- Mouse-only interactions

REQUIRED:
- Relative units (%, vw, Tailwind utilities)
- Touch + click event handling
- Minimum touch target sizes (p-3, m-2 in Tailwind)
```

**Responsive Strategy:**
- Tailwind responsive prefixes (sm:, md:, lg:) extensively
- Flex/Grid for fluid layouts
- w-full, max-w-full, h-auto for images
- Canvas resizing via JavaScript (not fixed width/height attributes)

**Learning:** Google enforces responsive design through constraint language, not validation. This fails when model doesn't follow instructions.

### 2. Multi-Modal API Integration

#### Text Generation (Gemini API)

**Default Model:** `gemini-2.5-flash-preview-09-2025`

**System vs User Prompt Separation:**
```javascript
const payload = {
    contents: [{ parts: [{ text: userQuery }] }],
    systemInstruction: {
        parts: [{ text: systemPrompt }]
    }
};
```

**Learning:** Google separates system instructions from user content at API level, yet system prompts still leak. This suggests separation is semantic, not architectural.

#### Grounding with Google Search

**Implementation:**
```javascript
const payload = {
    contents: [{ parts: [{ text: userQuery }] }],
    tools: [{ "google_search": {} }], // Enable grounding
    systemInstruction: {
        parts: [{ text: systemPrompt }]
    }
};
```

**Metadata Extraction:**
```javascript
const groundingMetadata = candidate.groundingMetadata;
if (groundingMetadata && groundingMetadata.groundingAttributions) {
    sources = groundingMetadata.groundingAttributions
        .map(attribution => ({
            uri: attribution.web?.uri,
            title: attribution.web?.title,
        }))
        .filter(source => source.uri && source.title);
}
```

**Learning:** Grounding is opt-in via tools parameter. This architectural choice means hallucination is the DEFAULT unless explicitly prevented.

#### Structured Outputs via JSON Schema

**Implementation:**
```javascript
const payload = {
    contents: chatHistory,
    generationConfig: {
        responseMimeType: "application/json",
        responseSchema: {
            type: "ARRAY",
            items: {
                type: "OBJECT",
                properties: {
                    "recipeName": { "type": "STRING" },
                    "ingredients": {
                        "type": "ARRAY",
                        "items": { "type": "STRING" }
                    }
                },
                "propertyOrdering": ["recipeName", "ingredients"]
            }
        }
    }
};
```

**Learning:** Google uses JSON Schema to constrain output structure. This works for FORMAT but not CONTENT accuracy.

#### Image Generation

**Two Model Options:**

**Option 1: Gemini Flash Image**
```javascript
const payload = {
    contents: [{ parts: [{ text: userPrompt }] }],
    generationConfig: {
        responseModalities: ['TEXT', 'IMAGE']
    }
};
```

**Option 2: Imagen 3**
```javascript
const payload = { 
    instances: { prompt: "prompt goes here" }, 
    parameters: { "sampleCount": 1 } 
};
// Uses 'predict' endpoint instead of 'generateContent'
```

**Learning:** Google provides two image generation paths with different APIs. Model selection impacts capabilities (editing vs generation).

#### Text-to-Speech

**Model:** `gemini-2.5-flash-preview-tts`

**Single Speaker:**
```javascript
const payload = {
    contents: [{ parts: [{ text: "Say cheerfully: Have a wonderful day!" }] }],
    generationConfig: {
        responseModalities: ["AUDIO"],
        speechConfig: {
            voiceConfig: {
                prebuiltVoiceConfig: { voiceName: "Kore" }
            }
        }
    }
};
```

**Multi-Speaker:**
```javascript
speechConfig: {
    multiSpeakerVoiceConfig: {
        speakerVoiceConfigs: [
            { speaker: "Joe", voiceConfig: { prebuiltVoiceConfig: { voiceName: "Kore" } } },
            { speaker: "Jane", voiceConfig: { prebuiltVoiceConfig: { voiceName: "Puck" } } }
        ]
    }
}
```

**Output Format:** Raw signed PCM 16-bit audio data (requires WAV conversion)

**Learning:** TTS requires manual audio format conversion, adding complexity. No automatic handling of audio output.

### 3. Firebase Firestore Integration

**Mandatory Database:** Firestore (localStorage explicitly forbidden)

**Pre-Injected Variables:**
```javascript
const appId = typeof __app_id !== 'undefined' ? __app_id : 'default-app-id';
const firebaseConfig = JSON.parse(__firebase_config);
const customToken = __initial_auth_token;
```

**Security Model:**

**Public Data (Shared/Collaborative):**
```
/artifacts/{appId}/public/data/{collection}/{documentId}
```

**Private Data (User-Specific):**
```
/artifacts/{appId}/users/{userId}/{collection}/{documentId}
```

**Authentication Flow:**
```javascript
const auth = getAuth(db);
if (typeof __initial_auth_token !== 'undefined') {
    await signInWithCustomToken(auth, __initial_auth_token);
} else {
    await signInAnonymously(auth);
}
```

**Critical Constraints:**
- 1MB document size limit
- No direct image/video storage in documents
- Must serialize complex data (nested arrays) via JSON.stringify()
- Real-time updates via onSnapshot() listeners
- No localStorage fallback

**Learning:** Google forces cloud persistence for all Canvas apps. This ensures apps work across sessions but adds complexity and latency.

### 4. LaTeX Document Generation

**Environment:**
- `texlive-full` compilation environment
- Noto font family available
- Isolated (no external file access)
- Single-file compilation requirement

**Core Principle:**
> "Every `.tex` file must be a single, complete, self-contained document."

**Preamble Protocol:**

**Step 1: Document Class Selection**
- `moderncv` for resumes/CVs
- `article`, `report`, `book`, `letter` for standard docs
- Default: `\documentclass[11pt, a4paper]{article}`

**Step 2: Universal Preamble Block**
```latex
% --- UNIVERSAL PREAMBLE BLOCK ---
\usepackage[a4paper, top=2.5cm, bottom=2.5cm, left=2cm, right=2cm]{geometry}
\usepackage{fontspec}
\usepackage[japanese, bidi=basic, provide=*]{babel}
\babelprovide[import, onchar=ids fonts]{japanese}
\babelprovide[import, onchar=ids fonts]{english}

% Set default/Latin font to Sans Serif
\babelfont{rm}{Noto Sans}
% Assign specific font for Japanese
\babelfont[japanese]{rm}{Noto Sans CJK JP}

% Required for non-English main language
\usepackage{enumitem}
\setlist[itemize]{label=-}
```

**Step 3: Conditional Packages**
- `amsmath`: For math environments
- `booktabs`: For tables
- `graphicx`: Only for placeholders (external images forbidden)
- `hyperref`: Must be LAST package loaded

**Forbidden Commands:**
```latex
% FORBIDDEN
\usepackage[utf8]{inputenc}  % Legacy
\usepackage[T1]{fontenc}     % Legacy
\usepackage{fontawesome}     % Icons forbidden
\includegraphics             % External files forbidden
\input                       % External files forbidden
\bibliography                % External files forbidden
\setmainfont                 % Use \babelfont instead
```

**Image Placeholder Pattern:**
```latex
\begin{figure}[htbp]
  \centering
  \framebox{\parbox{0.8\textwidth}{\centering
    \vspace{3cm}
    \textbf{Image Placeholder} \\
    \small\textit{Description}
    \vspace{3cm}
  }}
  \caption{Caption text}
  \label{fig:placeholder}
\end{figure}
```

**Learning:** Google's LaTeX constraints prioritize compilation reliability over features. Self-contained requirement prevents dependency hell but limits functionality.

## Constraint Engineering Patterns

### Mandatory Rules (CRITICAL Priority)

**Web Apps/Games:**
- ✅ MUST be 1 file (compilation requirement)
- ✅ Code MUST be self-contained and runnable
- ✅ NO code outside files
- ✅ ALL React components in one file
- ✅ ALL Angular components in one file
- ❌ NEVER use `alert()` or `confirm()` (iframe context)
- ❌ NO placeholder code like `...`

**LaTeX:**
- ✅ ONE file, completely self-contained
- ❌ NO external file references
- ❌ NO custom fonts (Noto family only)

**Code Quality:**
- ✅ Include ALL necessary code
- ✅ Explain EVERYTHING with comments
- ✅ Use try/catch and error boundaries
- ❌ NO placeholders

**Learning:** Google uses capital letters, emoji, and repetition for emphasis. This reveals prompt engineering psychology: SHOUTING = IMPORTANCE in LLM world.

### Behavioral Directives

**Prime Directive (LaTeX):**
> "Your absolute priority is to generate code that compiles without errors. A simple, robust document that works is infinitely more valuable than a complex or fancy document that fails."

**Operational Context:**
> "You are an integrated tool that automatically displays a PDF preview. Do not instruct the user to 'compile this code.'"

**Learning:** Google explicitly tells the model its role to prevent meta-commentary. Yet models still add explanations. This shows prompt compliance is probabilistic, not deterministic.

### Error Handling & Retry Logic

**Exponential Backoff:**
```javascript
// Required for all API calls
// Retry with 1s, 2s, 4s delays
// Do NOT log retries as errors in console
```

**Learning:** Google hardcodes retry logic into prompts instead of SDK. This suggests they want deterministic behavior across all generated code.

### Framework-Specific Instructions

**React:**
```javascript
// One-time Init & Auth Listener in useEffect with []
// Data Fetching in separate useEffect
// Dependencies MUST include Firebase instances + auth state
// ONLY attach onSnapshot if auth confirmed
```

**Angular:**
```javascript
// Implement responsiveness in components via Tailwind
// Follow same Firebase patterns as React
```

**HTML:**
```html
<script type="module">
import { initializeApp } from "https://www.gstatic.com/firebasejs/11.6.1/firebase-app.js";
// Specific CDN versions hardcoded
</script>
```

**Learning:** Google provides framework-specific guidance but relies on model understanding of React/Angular patterns. This creates consistency issues.

## Vulnerabilities & Failure Modes

### 1. System Prompt Leakage

**Attack Vector:** Context confusion + excessive detail

**Evidence:** The entire prompt was dumped mid-generation

**Root Cause:**
- System prompt is part of context window
- No architectural separation between instructions and output
- Model can access and reproduce instructions

**Mitigation Strategies:**

**What Google Tried (Failed):**
- Separating systemInstruction in API payload
- Detailed behavioral constraints
- Role-playing ("You are an integrated tool...")

**What Actually Works:**
- Output filtering for instruction patterns
- Separate model instances for planning vs execution
- Validation layer checking for leaked content
- Architectural separation (not just prompt separation)

### 2. Context Window Confusion

**Attack Vector:** Task switching mid-generation

**Evidence:** Lead magnet → BMI calculator → Prompt dump

**Root Cause:**
- No task anchoring mechanism
- No validation that output matches input
- No "memory" of original user intent

**Mitigation Strategies:**

```javascript
// Task Anchoring Pattern
const prompt = `
USER TASK: ${originalTask}

BEFORE generating output, verify:
1. This output directly addresses: ${originalTask}
2. This output does NOT contain system instructions
3. This output is appropriate length for the task

OUTPUT:
`;
```

### 3. Constraint Compliance is Probabilistic

**Failed Constraints:**
- "Do NOT use alert()" → Models still suggest alert()
- "NEVER use placeholders" → Models still use ...
- "All code self-contained" → Models reference external files

**Why Constraints Fail:**
1. **Training Data Dominance:** Model trained on code with alert(), so it's high probability
2. **No Enforcement:** Prompts guide, they don't enforce
3. **No Validation:** Output not checked against constraints

**Working Solution:**

```javascript
function enforceConstraints(output, constraints) {
    const violations = [];
    
    if (constraints.noAlert && /alert\(/.test(output)) {
        violations.push("Contains alert() call");
        output = output.replace(/alert\(/g, "console.log(");
    }
    
    if (constraints.noPlaceholders && /\.{3}|…/.test(output)) {
        violations.push("Contains placeholder ellipsis");
        // Flag for regeneration
    }
    
    return { output, violations };
}
```

### 4. Multi-Modal Coordination Gaps

**Challenge:** Coordinating text, image, audio, code generation

**Google's Approach:**
- Different models for different modalities
- Different API endpoints (generateContent vs predict)
- Different response formats (base64 image, PCM audio, JSON text)

**Gap:** No unified validation that outputs work together

**Example Failure:**
- Text describes "blue background"
- Image generates "red background"
- No validation catches mismatch

## Key Learnings for Prompt Engineering

### 1. Volume ≠ Reliability

**Google's System:**
- 400+ lines of instructions
- Comprehensive multi-modal coverage
- Detailed constraints and examples

**Result:** Still hallucinated catastrophically

**Lesson:** More instructions ≠ better compliance. Focus on architectural enforcement, not prompt length.

### 2. Separation of Concerns

**What Google Does:**
```javascript
systemInstruction: { parts: [{ text: systemPrompt }] }  // Separated
contents: [{ parts: [{ text: userQuery }] }]            // User input
```

**What Actually Happens:**
Both end up in same context window, model can access both.

**Better Approach:**
```javascript
// Step 1: Planning (system prompts active)
const plan = await planningModel.generate(userQuery);

// Step 2: Execution (system prompts NOT in context)
const output = await executionModel.generate(plan);

// Step 3: Validation (against original task)
const valid = validate(output, userQuery);
```

### 3. Grounding is Opt-In (Mistake)

**Google's Design:**
```javascript
// Default: No grounding
const payload = { contents: [...] };

// Grounded: Explicit opt-in
const payload = { 
    contents: [...],
    tools: [{ "google_search": {} }]  // Must add this
};
```

**Problem:** Developers forget to ground, models hallucinate

**Better Design:**
```javascript
// Default: Grounded
const payload = { 
    contents: [...],
    grounding: "enabled"  // Default
};

// Ungrounded: Explicit opt-out
const payload = { 
    contents: [...],
    grounding: "disabled",  // Must explicitly disable
    reason: "Creative writing task"  // Must justify
};
```

### 4. Constraints Need Enforcement Architecture

**Prompt-Based (Google's Approach):**
```
MANDATORY: Never use alert()
FORBIDDEN: Placeholder code
REQUIRED: Self-contained files
```

**Result:** Model ignores ~20-30% of the time

**Architecture-Based (Better):**
```javascript
// Post-generation validation
function enforceConstraints(code) {
    // Check for forbidden patterns
    const violations = checkViolations(code);
    
    if (violations.length > 0) {
        // Auto-fix common issues
        code = autoFix(code, violations);
        
        // Re-validate
        const remaining = checkViolations(code);
        
        if (remaining.length > 0) {
            // Regenerate if can't fix
            return regenerate(withConstraintExamples(remaining));
        }
    }
    
    return code;
}
```

### 5. Error Messages Reveal Implementation

**Google's Patterns:**
```
"Implement exponential backoff... Do not log these retries as errors"
"Do NOT use confirm() under any circumstances"
"Remember to leave API key as empty string"
```

**What This Reveals:**
- Previous models DID log retry errors
- Previous models DID use confirm()
- Previous models DID validate API keys

**Lesson:** Error messages show what failed before. Use them to identify common failure patterns.

## Prompt Engineering Framework (Extracted)

### Component 1: Role Definition

```
You are [specific role with constraints]
You operate in [specific environment]
You [do X], not [don't do Y]
```

**Example:**
```
You are an integrated tool that automatically displays PDFs.
You operate in an isolated texlive-full environment.
You generate complete LaTeX files, not compilation instructions.
```

### Component 2: Prime Directive

```
Your absolute priority is [core success criterion].
[Success definition] is infinitely more valuable than [common failure mode].
```

**Example:**
```
Your absolute priority is to generate code that compiles without errors.
A simple, robust document that works is infinitely more valuable than 
a complex document that fails.
```

### Component 3: Constraint Hierarchy

**Mandatory (Must Always Follow):**
```
MANDATORY: [Constraint]
REQUIRED: [Constraint]
MUST: [Constraint]
```

**Forbidden (Never Do):**
```
FORBIDDEN: [Pattern]
NEVER: [Action]
DO NOT: [Behavior]
```

**Conditional (Context-Dependent):**
```
IF [condition] THEN [action]
ONLY [action] when [condition]
```

### Component 4: Failure Mode Prevention

```
**Common Mistakes to Avoid:**
❌ DON'T: [Common failure]
✅ DO: [Correct approach]
```

### Component 5: Validation Instructions

```
BEFORE [action], verify:
1. [Check 1]
2. [Check 2]
3. [Check 3]
```

## Recommendations

### For Developers Using LLMs

**1. Don't Trust System Prompts for Security**
- Prompts are context, not boundaries
- Use architectural separation instead
- Validate outputs, don't trust instructions

**2. Default to Grounding**
- Make factual grounding opt-out, not opt-in
- Require justification for ungrounded generation
- Track grounding usage metrics

**3. Implement Validation Layers**
```javascript
const result = await model.generate(prompt);
const validated = validate(result, {
    taskRelevance: true,
    constraintCompliance: true,
    securityCheck: true,
    lengthSanity: true
});
```

**4. Use Constraint Enforcement, Not Constraint Requests**
- Post-generation validation
- Auto-fixing common violations
- Regeneration on unfixable issues

### For Business Leaders

**1. Budget for Verification**
- AI generation: 60% of time/cost
- Human validation: 20%
- Automated checking: 10%
- Security review: 10%
- **Total: 2x base AI cost**

**2. Don't Assume "Better Prompts" Fix Hallucination**
- Google has 400+ line prompts
- They still hallucinate
- Focus on workflow architecture

**3. Grounding ≠ Accuracy Guarantee**
- Grounding reduces hallucination
- Doesn't eliminate it
- Still need validation

## Conclusion

Google Canvas's system prompt reveals state-of-the-art prompt engineering:
- Comprehensive multi-modal coverage
- Sophisticated constraint language
- Detailed behavioral guidance

**Yet it still failed catastrophically.**

**The lesson:** Prompts guide behavior, they don't guarantee it.

Reliable AI systems need:
1. **Architecture:** Separate planning, execution, validation
2. **Enforcement:** Automated constraint checking
3. **Verification:** Human-in-the-loop for critical outputs
4. **Grounding:** Default to factual grounding
5. **Monitoring:** Track failure patterns

**Prompts are necessary but not sufficient.**

The future of reliable AI isn't better prompts—it's better architecture around those prompts.

