#!/usr/bin/env python3
#
# context-injector.py - A script to demonstrate the Just-in-Time (JIT)
# injection mechanism for the WorkspaceOS architecture.
#
# Version: 1.0.0 (Functional Implementation)
# Created: 2025-10-18
#
# This script is a functional command-line utility. It reads a "Base Prompt"
# from stdin, scans it for SOP references, injects the corresponding procedures
# from the SOP Library, and prints the final "Augmented Prompt" to stdout.
#
# How to test it:
# cat some_file.md | python3 scripts/context-injector.py
#
import re
import sys
import os

# --- Configuration ---
SOP_LIBRARY_PATH = "knowledge/governance/WORKSPACEOS-SUPPORT-RULES.md"
SOP_REFERENCE_PATTERN = re.compile(r"SOP§([\d\.]+)")
SOP_ANCHOR_PATTERN = re.compile(r"-\s*\*\*Reference\*\*:\s*`(SOP§[\d\.]+)`")

def parse_sop_library():
    """
    Parses the SOP library file and returns a dictionary mapping
    reference IDs to their full procedure text.
    """
    procedures = {}
    if not os.path.exists(SOP_LIBRARY_PATH):
        return None

    with open(SOP_LIBRARY_PATH, 'r', encoding='utf-8') as f:
        content = f.read()

    procedure_blocks = re.split(r'\n---\n', content)
    
    for block in procedure_blocks:
        match = SOP_ANCHOR_PATTERN.search(block)
        if match:
            ref_id = match.group(1)
            # The procedure text is the whole block for simplicity
            procedures[ref_id] = block.strip()
            
    return procedures

def main():
    """
    Main execution logic.
    """
    base_prompt_content = sys.stdin.read()
    sop_library = parse_sop_library()
    
    if sop_library is None:
        # If the library is missing, just pass through the original prompt
        print(base_prompt_content, end="")
        return

    # Find all unique SOP references in the base prompt
    references_found = set(SOP_REFERENCE_PATTERN.findall(base_prompt_content))
    injected_sops = []

    for ref_num in references_found:
        ref_id = f"SOP§{ref_num}"
        procedure_text = sop_library.get(ref_id)
        
        if procedure_text:
            injected_sops.append(
                f"--- BEGIN INJECTED PROCEDURE {ref_id} ---\n"
                f"{procedure_text}\n"
                f"--- END INJECTED PROCEDURE {ref_id} ---\n"
            )

    if injected_sops:
        # Construct the final augmented prompt
        augmented_prompt = (
            f"{base_prompt_content}\n\n"
            "--- [AUTOMATIC] RELEVANT STANDARD OPERATING PROCEDURES INJECTED ---\n\n"
            + "\n".join(injected_sops)
        )
        print(augmented_prompt, end="")
    else:
        # No references found, print original prompt without modification
        print(base_prompt_content, end="")

if __name__ == "__main__":
    main()
