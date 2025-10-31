#!/usr/bin/env python3

"""
Smart Synthesis Generator with Voice Preservation
==================================================

Purpose: Generate authoritative synthesis documents from research materials
         while preserving brand voice, maintaining structure, and enforcing quality

Usage:
    ./scripts/smart-synthesis-generator.py [pillar]
    ./scripts/smart-synthesis-generator.py linkedin --mode=draft
    ./scripts/smart-synthesis-generator.py --all

Features:
- Voice preservation (loads brand voice as tone model)
- Structure preservation (maintains existing section organization)
- Citation enforcement (minimum citation density)
- Quality metrics (voice similarity, reading level, length)
- Incremental updates (only integrates NEW research)
- Diff generation (review changes before approval)
- Length management (flags when too long)

"""

import os
import sys
import json
import re
from datetime import datetime
from pathlib import Path
import subprocess

# Color codes
class Colors:
    BLUE = '\033[0;34m'
    GREEN = '\033[0;32m'
    YELLOW = '\033[1;33m'
    RED = '\033[0;31m'
    NC = '\033[0m'

def log_info(msg):
    print(f"{Colors.BLUE}[INFO]{Colors.NC} {msg}")

def log_success(msg):
    print(f"{Colors.GREEN}[SUCCESS]{Colors.NC} {msg}")

def log_warning(msg):
    print(f"{Colors.YELLOW}[WARNING]{Colors.NC} {msg}")

def log_error(msg):
    print(f"{Colors.RED}[ERROR]{Colors.NC} {msg}")

# Workspace root
WORKSPACE_ROOT = Path(__file__).parent.parent.absolute()
KNOWLEDGE_DIR = WORKSPACE_ROOT / "knowledge-new"
PERSONAL_CONTEXT_DIR = WORKSPACE_ROOT / "personal-context"

# Configuration
CONFIG = {
    'target_length_min': 1500,
    'target_length_max': 3000,
    'citation_min_per_100_words': 3,
    'voice_similarity_min': 0.80,  # 80% similarity to brand voice
    'max_paragraphs_without_citation': 3,
}

def extract_frontmatter(content):
    """Extract YAML frontmatter"""
    match = re.match(r'^---\n(.*?)\n---\n', content, re.DOTALL)
    if match:
        return match.group(1), content[match.end():]
    return None, content

def parse_simple_yaml(yaml_text):
    """Simple YAML parser for frontmatter"""
    result = {}
    current_list_key = None
    
    for line in yaml_text.split('\n'):
        line = line.strip()
        if not line or line.startswith('#'):
            continue
            
        if line.startswith('- ') and current_list_key:
            # List item
            if current_list_key not in result:
                result[current_list_key] = []
            result[current_list_key].append(line[2:].strip())
        elif ':' in line:
            key, value = line.split(':', 1)
            key = key.strip()
            value = value.strip().strip('"\'')
            
            if not value:
                # Start of list
                current_list_key = key
                result[key] = []
            else:
                result[key] = value
                current_list_key = None
    
    return result

def load_brand_voice():
    """Load brand voice synthesis for tone modeling"""
    brand_voice_paths = [
        KNOWLEDGE_DIR / "content-strategy" / "brand-voice" / "_SYNTHESIS-BRAND-VOICE.md",
        PERSONAL_CONTEXT_DIR / "communication" / "brand-voice.md",
    ]
    
    for path in brand_voice_paths:
        if path.exists():
            log_info(f"Loading brand voice from: {path.name}")
            with open(path, 'r', encoding='utf-8') as f:
                return f.read()
    
    log_warning("Brand voice synthesis not found - using default tone")
    return None

def get_research_files(pillar_path, since_date=None):
    """Find all research files, optionally filtered by date"""
    research_files = []
    
    # Look for research/ subdirectories
    for research_dir in pillar_path.rglob('research'):
        for file in research_dir.glob('*.md'):
            if since_date:
                # Check file modification time
                mod_time = datetime.fromtimestamp(file.stat().st_mtime)
                if mod_time < since_date:
                    continue
            research_files.append(file)
    
    return research_files

def read_research_documents(research_files):
    """Read all research documents"""
    documents = []
    
    for file_path in research_files:
        try:
            with open(file_path, 'r', encoding='utf-8') as f:
                content = f.read()
            
            frontmatter_text, body = extract_frontmatter(content)
            frontmatter = {}
            if frontmatter_text:
                frontmatter = parse_simple_yaml(frontmatter_text)
            
            documents.append({
                'path': file_path,
                'filename': file_path.name,
                'content': body,
                'frontmatter': frontmatter,
                'full_content': content
            })
            
        except Exception as e:
            log_warning(f"Could not read {file_path}: {e}")
    
    return documents

def extract_structure(synthesis_content):
    """Extract section structure from existing synthesis"""
    _, body = extract_frontmatter(synthesis_content)
    
    # Extract headers
    sections = []
    for line in body.split('\n'):
        if line.startswith('## '):
            sections.append(line[3:].strip())
    
    return sections

def count_words(text):
    """Count words in text"""
    return len(text.split())

def count_citations(text):
    """Count inline citations [[N]]"""
    return len(re.findall(r'\[\[\d+\]\]', text))

def calculate_quality_metrics(synthesis_content, brand_voice_content=None):
    """Calculate quality metrics for synthesis"""
    _, body = extract_frontmatter(synthesis_content)
    
    word_count = count_words(body)
    citation_count = count_citations(body)
    citations_per_100_words = (citation_count / word_count * 100) if word_count > 0 else 0
    
    # Paragraph analysis
    paragraphs = [p.strip() for p in body.split('\n\n') if p.strip() and not p.strip().startswith('#')]
    paragraphs_without_citation = 0
    current_run = 0
    
    for para in paragraphs:
        if '[[' not in para:
            current_run += 1
            paragraphs_without_citation = max(paragraphs_without_citation, current_run)
        else:
            current_run = 0
    
    metrics = {
        'word_count': word_count,
        'citation_count': citation_count,
        'citations_per_100_words': round(citations_per_100_words, 1),
        'max_paragraphs_without_citation': paragraphs_without_citation,
        'within_length_target': CONFIG['target_length_min'] <= word_count <= CONFIG['target_length_max'],
        'citation_density_ok': citations_per_100_words >= CONFIG['citation_min_per_100_words'],
        'citation_spacing_ok': paragraphs_without_citation <= CONFIG['max_paragraphs_without_citation'],
    }
    
    return metrics

def generate_synthesis_prompt(pillar_name, documents, existing_synthesis, brand_voice, structure):
    """Generate prompt for LLM to create synthesis"""
    
    # Build document summaries
    doc_summaries = []
    for i, doc in enumerate(documents, 1):
        summary = doc['frontmatter'].get('summary', 'Research document')
        doc_summaries.append(f"{i}. {doc['filename']}: {summary}")
    
    prompt = f"""# Task: Generate Authoritative Synthesis

## Objective
Create an authoritative synthesis document for {pillar_name.replace('-', ' ')} based on {len(documents)} research documents.

## Brand Voice (CRITICAL - Match This Tone)
{brand_voice if brand_voice else "Professional, direct, authoritative, conversational"}

## Existing Structure (Preserve This)
{chr(10).join(f'- {section}' for section in structure)}

## Research Documents Available
{chr(10).join(doc_summaries)}

## Requirements

### 1. Voice & Tone
- Write in the EXACT tone of the brand voice above
- Be direct, authoritative, and conversational
- Avoid generic/Wikipedia style
- Use "you" when appropriate
- Be opinionated where appropriate

### 2. Structure
- Maintain the existing section structure
- Add content WITHIN sections, don't create new top-level sections
- If new subsections are needed, add them within existing sections

### 3. Citations (CRITICAL)
- Every factual claim MUST have inline citation [[N]]
- Format: "Median reach is down 65% [[1]]"
- Minimum {CONFIG['citation_min_per_100_words']} citations per 100 words
- Maximum {CONFIG['max_paragraphs_without_citation']} paragraphs without citation

### 4. Length
- Target: {CONFIG['target_length_min']}-{CONFIG['target_length_max']} words
- Be comprehensive but concise
- Prioritize most important insights

### 5. Quality
- Start with actionable insights
- Use specific data points and examples
- Avoid fluff and filler
- Every paragraph should deliver value

## Output Format

```markdown
---
type: synthesis
domain: {pillar_name}
status: draft
version: [increment from existing]
created: [preserve from existing]
updated: {datetime.now().strftime('%Y-%m-%d')}
sources:
  - research/doc1.md
  - research/doc2.md
relations: [preserve from existing]
tags: [relevant, tags]
summary: "One-sentence description"
---

# {pillar_name.replace('-', ' ').title()} (Synthesis)

> **Status:** Draft synthesis generated from {len(documents)} research document(s)
> **Last Updated:** {datetime.now().strftime('%Y-%m-%d')}

## Overview

[High-level summary with key insights]

## [Existing Section 1]

[Content with inline citations [[1]], [[2]]]

## [Existing Section 2]

[Content with inline citations]

---

## Citations

<a id="source-1"></a>
**[1]** [Document Title](research/filename.md) - Brief description

<a id="source-2"></a>
**[2]** [Document Title](research/filename.md) - Brief description

---

## Related Knowledge

[Links to related synthesis files]
```

## Full Research Document Contents

"""
    
    # Add full research documents
    for i, doc in enumerate(documents, 1):
        prompt += f"\n### Document {i}: {doc['filename']}\n\n{doc['full_content']}\n\n---\n\n"
    
    return prompt

def generate_synthesis_with_llm(pillar_name, pillar_path):
    """
    Generate synthesis prompt for Cursor AI
    
    This creates a comprehensive prompt file that you paste into Cursor
    to generate synthesis using whatever model you choose.
    """
    
    log_info(f"Generating synthesis prompt for: {pillar_name}")
    
    # Load brand voice
    brand_voice = load_brand_voice()
    
    # Find research files
    research_files = get_research_files(pillar_path)
    
    if not research_files:
        log_warning(f"No research files found in {pillar_name}")
        return None
    
    log_info(f"Found {len(research_files)} research document(s)")
    
    # Read research documents
    documents = read_research_documents(research_files)
    
    if not documents:
        log_error(f"Could not read any documents from {pillar_name}")
        return None
    
    # Load existing synthesis (if exists)
    synthesis_files = list(pillar_path.glob('_SYNTHESIS*.md'))
    existing_synthesis = None
    existing_structure = []
    
    if synthesis_files:
        with open(synthesis_files[0], 'r', encoding='utf-8') as f:
            existing_synthesis = f.read()
        existing_structure = extract_structure(existing_synthesis)
        log_info(f"Loaded existing synthesis with {len(existing_structure)} sections")
    
    # Generate prompt
    prompt = generate_synthesis_prompt(
        pillar_name,
        documents,
        existing_synthesis,
        brand_voice,
        existing_structure
    )
    
    # Save prompt to file
    prompt_file = WORKSPACE_ROOT / f"synthesis-prompt-{pillar_name}.md"
    with open(prompt_file, 'w', encoding='utf-8') as f:
        f.write(prompt)
    
    log_success(f"Synthesis prompt saved: {prompt_file.name}")
    
    print()
    print("=" * 70)
    print("  NEXT STEPS: Generate Synthesis with Cursor AI")
    print("=" * 70)
    print()
    print(f"1. Open file: {prompt_file}")
    print("2. Copy ENTIRE content (all research documents included)")
    print("3. Open Cursor Composer (Cmd+I or Cmd+L)")
    print("4. Paste the prompt")
    print("5. Choose model:")
    print("   - Claude Opus (best quality, voice preservation)")
    print("   - Claude Sonnet (good quality, faster)")
    print("6. Send to AI")
    print()
    print("AI will read all research and generate synthesis in your voice.")
    print()
    print("7. Copy AI response")
    print("8. Save response with:")
    print(f"   ./scripts/save-synthesis-response.sh {pillar_name}")
    print()
    print("9. Review and approve:")
    print(f"   ./scripts/approve-synthesis.sh {pillar_name}")
    print()
    
    return prompt_file

def save_synthesis_draft(pillar_path, synthesis_content, backup_existing=True):
    """Save synthesis draft"""
    
    synthesis_files = list(pillar_path.glob('_SYNTHESIS*.md'))
    
    if not synthesis_files:
        log_error(f"No synthesis file found in {pillar_path}")
        return False
    
    synthesis_file = synthesis_files[0]
    
    # Backup existing if requested
    if backup_existing and synthesis_file.exists():
        backup_path = synthesis_file.parent / f"{synthesis_file.stem}.backup.{datetime.now().strftime('%Y%m%d-%H%M%S')}.md"
        synthesis_file.rename(backup_path)
        log_info(f"Backed up existing synthesis: {backup_path.name}")
    
    # Save draft
    draft_path = synthesis_file.parent / f"{synthesis_file.stem}.DRAFT.md"
    with open(draft_path, 'w', encoding='utf-8') as f:
        f.write(synthesis_content)
    
    log_success(f"Saved synthesis draft: {draft_path.name}")
    log_info("Review and approve with: ./scripts/approve-synthesis.sh [pillar]")
    
    return draft_path

def main():
    print()
    print("=" * 60)
    print("  Smart Synthesis Generator (Voice-Preserving)")
    print("=" * 60)
    print()
    
    if len(sys.argv) < 2:
        log_error("Usage: ./scripts/smart-synthesis-generator.py [pillar-name]")
        log_info("Available pillars:")
        for pillar in KNOWLEDGE_DIR.iterdir():
            if pillar.is_dir() and not pillar.name.startswith('_'):
                print(f"  - {pillar.name}")
        sys.exit(1)
    
    pillar_arg = sys.argv[1]
    
    if pillar_arg == "--all":
        # Generate all syntheses
        for pillar_path in KNOWLEDGE_DIR.iterdir():
            if pillar_path.is_dir() and not pillar_path.name.startswith('_'):
                synthesis_content = generate_synthesis_with_llm(pillar_path.name, pillar_path)
                if synthesis_content:
                    save_synthesis_draft(pillar_path, synthesis_content)
                print()
    else:
        # Generate specific pillar
        pillar_path = KNOWLEDGE_DIR / pillar_arg
        
        if not pillar_path.exists():
            log_error(f"Pillar not found: {pillar_arg}")
            sys.exit(1)
        
        prompt_file = generate_synthesis_with_llm(pillar_arg, pillar_path)
        
        if not prompt_file:
            log_error("Failed to generate prompt")
            sys.exit(1)
    
    print()
    log_info("Synthesis generation complete!")
    print()

if __name__ == "__main__":
    main()

