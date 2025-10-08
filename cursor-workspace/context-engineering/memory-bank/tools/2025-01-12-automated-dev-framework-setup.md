```json frontmatter
{
  "schema": "cursor-workspace/context-engineering/critical-always/document-frontmatter.schema.json",
  "title": "Automated Development Framework Setup Script",
  "type": "doc",
  "project": "cursor-workspace",
  "owner": "Latif Horst",
  "created": "2025-01-12",
  "updated": "2025-01-12",
  "status": "approved",
  "tags": ["memory-bank", "tools", "automation", "development"],
  "related": ["cursor-workspace/context-engineering/memory-bank/tools/README.md"],
  "externalLinks": [],
  "summary": "Memory bank entry documenting the automated development framework setup script for project initialization and AI-powered customization.",
  "canonical": true
}
```

# Automated Development Framework Setup Script

**Date Created:** 2025-01-12  
**Last Updated:** 2025-01-12  
**Category:** tools  
**Tags:** #automation #development #framework #ai-integration #bash-script  
**Status:** Active  

## Summary
A sophisticated bash script that automates new project initialization by copying generic frameworks and generating AI-powered customization prompts based on core project documents (PRD, Technical Architecture, BRD).

## Context
Created as part of the development automation workflow system to bridge the gap between generic frameworks and project-specific needs. Leverages AI agents for intelligent customization rather than manual framework adaptation.

## Details

### Location
`/cursor-workspace/development/automation-workflows/setup-project.sh`

### Key Features
- Interactive guided setup process with color-coded output
- Project directory creation and framework copying (excludes git history)
- Integration with three core project documents
- Generates comprehensive AI customization prompts
- Error handling and validation
- Uses rsync for efficient file copying

### Workflow
1. **Project Setup**: Creates new project directory
2. **Framework Copy**: Copies generic framework files using rsync
3. **Document Integration**: Reads PRD, Technical Architecture, and BRD documents
4. **Prompt Generation**: Creates `hyper-customize-prompt.txt` for AI agent consumption
5. **Handoff**: Provides clear next steps for AI customization

### Usage
```bash
cd cursor-workspace/development/automation-workflows/
./setup-project.sh
```

### Requirements
- Bash shell environment
- rsync utility
- Three core project documents (PRD, Technical Architecture, BRD)

### Output
- New project directory with copied framework
- `hyper-customize-prompt.txt` file ready for AI agent processing

## Related Memories
- [Development Automation Workflows](../workflows/development-automation-system.md)
- [AI Agent Integration Patterns](../patterns/ai-agent-integration.md)

## Evolution Log
- 2025-01-12: Initial creation and filing in automation-workflows directory




