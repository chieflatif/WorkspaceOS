#!/usr/bin/env python3
#
# lint-sop-references.py - A linter to validate the integrity of the 
# "Integration by Reference" system in the WorkspaceOS architecture.
#
# Version: 1.0.0 (Functional Implementation)
# Created: 2025-10-18
#
# This script:
# 1. Parses the Tier 4 SOP Library to find all addressable procedures.
# 2. Scans all Tier 2 .mdc rule files for references to those procedures.
# 3. Validates that every reference is valid (points to an existing procedure).
# 4. Enforces governance rules (e.g., max word count for procedures).
# 5. Exits with a non-zero status code if any errors are found, for CI/CD integration.
#
import re
import sys
import os

# --- Configuration ---
SOP_LIBRARY_PATH = "knowledge/governance/WORKSPACEOS-SUPPORT-RULES.md"
RULES_DIR = ".cursor/rules/"
SOP_REFERENCE_PATTERN = re.compile(r"SOP§([\d\.]+)")
SOP_ANCHOR_PATTERN = re.compile(r"-\s*\*\*Reference\*\*:\s*`(SOP§[\d\.]+)`")
MAX_WORD_COUNT = 150  # Governance Rule: SOP chunks must be concise

# --- ANSI Colors ---
RED = '\033[0;31m'
GREEN = '\033[0;32m'
YELLOW = '\033[1;33m'
NC = '\033[0m'

def parse_sop_library():
    """
    Parses the SOP library file to build a dictionary of available procedures.

    Returns:
        A dictionary where keys are SOP reference IDs (e.g., "SOP§2.1")
        and values are the word count of the procedure's text.
        Returns None if the library file cannot be found.
    """
    procedures = {}
    if not os.path.exists(SOP_LIBRARY_PATH):
        return None

    with open(SOP_LIBRARY_PATH, 'r', encoding='utf-8') as f:
        content = f.read()

    # Split the document into procedures based on the '---' separator
    procedure_blocks = re.split(r'\n---\n', content)
    
    for block in procedure_blocks:
        match = SOP_ANCHOR_PATTERN.search(block)
        if match:
            ref_id = match.group(1)
            # A simple word count, good enough for this purpose
            word_count = len(block.split())
            procedures[ref_id] = word_count
            
    return procedures

def main():
    """
    Main linter execution function.
    """
    print("--- Running SOP Reference Linter ---")
    errors_found = 0
    
    sop_procedures = parse_sop_library()

    if sop_procedures is None:
        print(f"{RED}FATAL: SOP Library not found at '{SOP_LIBRARY_PATH}'{NC}")
        sys.exit(1)

    print(f"Found {len(sop_procedures)} addressable procedures in the SOP Library.")

    if not os.path.isdir(RULES_DIR):
        print(f"{YELLOW}WARNING: Rules directory '{RULES_DIR}' not found. Skipping.{NC}")
        sys.exit(0)

    # Iterate over all .mdc files in the rules directory
    for filename in os.listdir(RULES_DIR):
        if filename.endswith(".mdc"):
            filepath = os.path.join(RULES_DIR, filename)
            try:
                with open(filepath, 'r', encoding='utf-8') as f:
                    content = f.read()
            except Exception as e:
                print(f"{YELLOW}WARNING: Could not read file {filepath}. Skipping. Error: {e}{NC}")
                continue
            
            # Find all SOP§X.Y references in the file
            references_in_file = SOP_REFERENCE_PATTERN.findall(content)
            
            if not references_in_file:
                continue

            print(f"\nScanning {filepath}...")
            
            for ref_num in references_in_file:
                ref_id = f"SOP§{ref_num}"
                
                # Rule 1: Check if the reference points to a real procedure
                if ref_id not in sop_procedures:
                    print(f"  {RED}ERROR: Broken reference. '{ref_id}' in {filepath} does not exist in the SOP Library.{NC}")
                    errors_found += 1
                    continue
                
                # Rule 2: Check if the referenced procedure violates governance rules
                word_count = sop_procedures[ref_id]
                if word_count > MAX_WORD_COUNT:
                    print(f"  {RED}ERROR: Governance violation. Procedure '{ref_id}' exceeds the word count limit "
                          f"(found {word_count}, max is {MAX_WORD_COUNT}).{NC}")
                    errors_found += 1
                else:
                    print(f"  {GREEN}✓ OK: Reference '{ref_id}' is valid (words: {word_count}).{NC}")

    print("\n--- Linter Finished ---")
    if errors_found > 0:
        print(f"{RED}Found {errors_found} errors. Please fix the issues above.{NC}")
        sys.exit(1)
    else:
        print(f"{GREEN}✓ Success! All SOP references are valid.{NC}")
        sys.exit(0)

if __name__ == "__main__":
    main()
