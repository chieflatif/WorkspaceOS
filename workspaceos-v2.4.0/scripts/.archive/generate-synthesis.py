#!/usr/bin/env python3

"""
Synthesis Generation Script
============================

Purpose: Generate authoritative synthesis documents from research materials

Usage:
    ./scripts/generate-synthesis.py [pillar]                    - Generate synthesis for specific pillar
    ./scripts/generate-synthesis.py --all                       - Generate all syntheses
    ./scripts/generate-synthesis.py --pillar linkedin           - Generate LinkedIn synthesis

This script:
1. Reads all research documents in a pillar
2. Extracts key insights and themes
3. Generates authoritative synthesis with citations
4. Updates version numbers
5. Links to related knowledge

"""

import os
import sys
import json
import glob
import re
from datetime import datetime
from pathlib import Path

# Color codes for terminal output
class Colors:
    BLUE = '\033[0;34m'
    GREEN = '\033[0;32m'
    YELLOW = '\033[1;33m'
    RED = '\033[0;31m'
    NC = '\033[0m'  # No Color

def log_info(msg):
    print(f"{Colors.BLUE}[INFO]{Colors.NC} {msg}")

def log_success(msg):
    print(f"{Colors.GREEN}[SUCCESS]{Colors.NC} {msg}")

def log_warning(msg):
    print(f"{Colors.YELLOW}[WARNING]{Colors.NC} {msg}")

def log_error(msg):
    print(f"{Colors.RED}[ERROR]{Colors.NC} {msg}")

# Get workspace root
WORKSPACE_ROOT = Path(__file__).parent.parent.absolute()
KNOWLEDGE_DIR = WORKSPACE_ROOT / "knowledge-new"

def extract_frontmatter(content):
    """Extract YAML frontmatter from markdown file"""
    match = re.match(r'^---\n(.*?)\n---\n', content, re.DOTALL)
    if match:
        return match.group(1)
    return None

def parse_frontmatter(frontmatter_text):
    """Parse YAML frontmatter into dict (simple parser)"""
    result = {}
    for line in frontmatter_text.split('\n'):
        if ':' in line:
            key, value = line.split(':', 1)
            result[key.strip()] = value.strip().strip('"\'')
    return result

def get_research_files(pillar_path):
    """Find all research files in a pillar"""
    research_files = []
    
    # Look for research/ subdirectories
    for research_dir in pillar_path.rglob('research'):
        for file in research_dir.glob('*.md'):
            research_files.append(file)
    
    # Also check root level of pillar
    for file in pillar_path.glob('*.md'):
        if not file.name.startswith('_SYNTHESIS'):
            research_files.append(file)
    
    return research_files

def read_research_documents(research_files):
    """Read all research documents and extract content"""
    documents = []
    
    for file_path in research_files:
        try:
            with open(file_path, 'r', encoding='utf-8') as f:
                content = f.read()
            
            # Extract frontmatter
            frontmatter_text = extract_frontmatter(content)
            frontmatter = {}
            if frontmatter_text:
                frontmatter = parse_frontmatter(frontmatter_text)
                # Remove frontmatter from content
                content = re.sub(r'^---\n.*?\n---\n', '', content, flags=re.DOTALL)
            
            documents.append({
                'path': file_path,
                'filename': file_path.name,
                'content': content,
                'frontmatter': frontmatter
            })
            
        except Exception as e:
            log_warning(f"Could not read {file_path}: {e}")
    
    return documents

def generate_synthesis_content(pillar_name, documents):
    """
    Generate synthesis content from research documents
    
    NOTE: This is a placeholder. In production, this would use an LLM
    to actually synthesize the content. For now, it creates a structured
    template with citations.
    """
    
    # Extract key stats and insights (simple extraction)
    citations = []
    for i, doc in enumerate(documents, 1):
        relative_path = doc['path'].relative_to(KNOWLEDGE_DIR / pillar_name)
        citations.append({
            'id': i,
            'title': doc['filename'].replace('.md', '').replace('-', ' ').title(),
            'path': str(relative_path),
            'summary': doc['frontmatter'].get('summary', 'Research document')
        })
    
    # Build synthesis content
    synthesis = f"""---
type: synthesis
domain: {pillar_name}
status: authoritative
version: 1.0.0
created: {datetime.now().strftime('%Y-%m-%d')}
updated: {datetime.now().strftime('%Y-%m-%d')}
sources:
{chr(10).join(f'  - {c["path"]}' for c in citations)}
relations: []
tags: [synthesis, {pillar_name}]
summary: "Authoritative {pillar_name.replace('-', ' ')} synthesis based on {len(documents)} research documents"
---

# {pillar_name.replace('-', ' ').title()} (Synthesis)

> **Status:** Authoritative synthesis generated from {len(documents)} research document(s)
> **Last Updated:** {datetime.now().strftime('%Y-%m-%d')}

## Overview

This synthesis consolidates insights from {len(documents)} research document(s) to provide authoritative guidance on {pillar_name.replace('-', ' ')}.

---

## Key Insights

*[This section would be populated by LLM synthesis of research documents]*

{chr(10).join(f"### Insight from {c['title']}" + chr(10) + chr(10) + f"*[Content from [[{c['id']}]](#source-{c['id']}) to be synthesized]*" + chr(10) for c in citations)}

---

## Citations

{chr(10).join(f'<a id="source-{c["id"]}"></a>' + chr(10) + f'**[{c["id"]}]** [{c["title"]}]({c["path"]}) - {c["summary"]}' + chr(10) for c in citations)}

---

## Related Knowledge

*[Cross-references to related synthesis files to be added]*

---

## Next Steps

To complete this synthesis:
1. Review research documents
2. Extract key themes and insights
3. Synthesize into coherent narrative
4. Add specific citations inline
5. Update related knowledge links
"""
    
    return synthesis

def update_synthesis(pillar_path, pillar_name):
    """Generate or update synthesis for a pillar"""
    
    log_info(f"Generating synthesis for: {pillar_name}")
    
    # Find research files
    research_files = get_research_files(pillar_path)
    
    if not research_files:
        log_warning(f"No research files found in {pillar_name}")
        return False
    
    log_info(f"Found {len(research_files)} research document(s)")
    
    # Read research documents
    documents = read_research_documents(research_files)
    
    if not documents:
        log_error(f"Could not read any documents from {pillar_name}")
        return False
    
    # Generate synthesis
    synthesis_content = generate_synthesis_content(pillar_name, documents)
    
    # Find synthesis file
    synthesis_files = list(pillar_path.glob('_SYNTHESIS*.md'))
    
    if not synthesis_files:
        log_error(f"No synthesis file found in {pillar_name}")
        return False
    
    synthesis_file = synthesis_files[0]
    
    # Backup existing synthesis
    if synthesis_file.exists():
        backup_path = synthesis_file.parent / f"{synthesis_file.stem}.backup.{datetime.now().strftime('%Y%m%d-%H%M%S')}.md"
        synthesis_file.rename(backup_path)
        log_info(f"Backed up existing synthesis to: {backup_path.name}")
    
    # Write new synthesis
    with open(synthesis_file, 'w', encoding='utf-8') as f:
        f.write(synthesis_content)
    
    log_success(f"Generated synthesis: {synthesis_file.name}")
    
    return True

def main():
    print()
    print("=" * 50)
    print("  Synthesis Generation System")
    print("=" * 50)
    print()
    
    # Parse arguments
    if len(sys.argv) < 2:
        log_error("Usage: ./scripts/generate-synthesis.py [pillar-name]")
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
                update_synthesis(pillar_path, pillar_path.name)
                print()
    else:
        # Generate specific pillar
        pillar_path = KNOWLEDGE_DIR / pillar_arg
        
        if not pillar_path.exists():
            log_error(f"Pillar not found: {pillar_arg}")
            sys.exit(1)
        
        update_synthesis(pillar_path, pillar_arg)
    
    print()
    log_info("Synthesis generation complete!")
    print()

if __name__ == "__main__":
    main()

