# Automation Workflows

This directory contains automated scripts and workflows for development processes.

## Available Scripts

### setup-project.sh
**Automated Development Framework Setup System**

A sophisticated bash script that initializes new projects by:
1. Creating a new project directory
2. Copying a generic development framework
3. Generating an AI-powered hyper-customization prompt

**Features:**
- Interactive guided setup process
- Copies framework files while excluding git history
- Integrates with three core project documents (PRD, Technical Architecture, BRD)
- Generates a comprehensive prompt for AI agents to customize the framework
- Color-coded output with progress indicators

**Usage:**
```bash
cd cursor-workspace/development/automation-workflows/
./setup-project.sh
```

**Requirements:**
- Bash shell
- rsync utility
- Three core project documents:
  - Product Requirements Document (PRD)
  - Technical Architecture Document
  - Business Requirements Document (BRD)

**Output:**
- New project directory with copied framework
- `hyper-customize-prompt.txt` file ready for AI agent consumption

This script is part of a larger development methodology that leverages AI agents for project customization and setup automation.




