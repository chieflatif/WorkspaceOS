#!/bin/bash

# ==============================================================================
#
#          AUTOMATED DEVELOPMENT FRAMEWORK SETUP SCRIPT
#
# This script initializes a new project by copying the generic development
# framework and preparing a hyper-customization prompt for an AI agent.
#
# ==============================================================================

# --- Helper Functions for Colors and Banners ---
print_banner() {
    echo ""
    echo "=============================================================================="
    echo "    🚀  Welcome to the Automated Development Framework Setup System! 🚀    "
    echo "=============================================================================="
    echo ""
}

print_step() {
    echo ""
    echo "➡️  $1"
    echo "------------------------------------------------------------------------------"
}

print_success() {
    echo "✅  $1"
}

print_error() {
    echo "❌  ERROR: $1" >&2
    exit 1
}

# --- Main Script Logic ---

# Step 1: Welcome Banner
print_banner
echo "This script will guide you through setting up a new project."
echo "It will create a new directory, copy the generic framework, and then"
echo "prepare a prompt you can use with an AI to hyper-customize the framework."
echo ""
read -p "Press [Enter] to begin..."

# Step 2: Get New Project Directory Name
print_step "Step 1: Name Your New Project"
read -p "Enter the name for your new project directory (e.g., my-new-app): " PROJECT_DIR

if [ -z "$PROJECT_DIR" ]; then
    print_error "Project directory name cannot be empty."
fi

if [ -d "../$PROJECT_DIR" ]; then
    print_error "A directory named '$PROJECT_DIR' already exists. Please choose a different name."
fi

# Step 3: Create Directory and Copy Framework
print_step "Step 2: Creating Project Directory and Copying Framework"
SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )

echo "Creating new project directory at: ../$PROJECT_DIR"
mkdir -p "../$PROJECT_DIR" || print_error "Failed to create directory."

echo "Copying generic framework files..."
# Use rsync to copy all files and directories, excluding the script itself and .git history
rsync -av --exclude='.git' --exclude='setup-project.sh' "$SCRIPT_DIR/" "../$PROJECT_DIR/" || print_error "Failed to copy framework files."
print_success "Framework copied successfully to ../$PROJECT_DIR"

# Step 4: Get Paths to Core Project Documents
print_step "Step 3: Provide Core Project Documents"
echo "Please provide the absolute paths to your three core project documents."
echo "These will be used to generate the hyper-customization prompt."
echo ""

read -p "Enter the path to your Product Requirements Document (PRD): " PRD_PATH
read -p "Enter the path to your Technical Architecture Document: " ARCH_PATH
read -p "Enter the path to your Business Requirements Document (BRD): " BRD_PATH

if [ ! -f "$PRD_PATH" ] || [ ! -f "$ARCH_PATH" ] || [ ! -f "$BRD_PATH" ]; then
    print_error "One or more document paths are invalid. Please ensure the files exist."
fi

# Step 5: Read Document Contents
PRD_CONTENT=$(cat "$PRD_PATH")
ARCH_CONTENT=$(cat "$ARCH_PATH")
BRD_CONTENT=$(cat "$BRD_PATH")

# Step 6: Generate the Final Prompt File
print_step "Step 4: Generating Hyper-Customization Prompt"
PROMPT_FILE="../$PROJECT_DIR/hyper-customize-prompt.txt"

cat > "$PROMPT_FILE" << EOL
# ==============================================================================
#               HYPER-CUSTOMIZATION PROMPT FOR AI AGENT
# ==============================================================================
#
# INSTRUCTIONS:
# 1. Start a new conversation with a powerful AI agent.
# 2. Copy the ENTIRE content of this file below this line.
# 3. Paste it as the first message to the AI.
#
# The AI will then perform a complete, automated customization of your
# new project's development framework based on the documents you provided.
# ==============================================================================

**MISSION DIRECTIVE: HYPER-CUSTOMIZE THE NEW DEVELOPMENT FRAMEWORK**

You are an expert AI agent specializing in software development methodologies and project setup. Your mission is to customize a generic development framework for a new project named "$PROJECT_DIR".

You will use the three core project documents provided below to understand the project's requirements, technology stack, and business goals.

**YOUR WORKFLOW:**

1.  **SYNTHESIZE PROJECT ESSENCE:** Read and thoroughly understand the three documents provided below (\`PRD\`, \`Technical Architecture\`, and \`BRD\`). From these, synthesize the key details of the project, including:
    *   The project's primary language and technology stack.
    *   The core business entities and processes.
    *   The testing framework and quality assurance standards.
    *   Key architectural patterns and constraints.

2.  **EXECUTE CUSTOMIZATION:** Once you have a complete understanding, you will perform a comprehensive, multi-file edit operation.
    *   First, read the \`customization-manifest.json\` file to get the exact list of files that require customization.
    *   For each file in the manifest, you will:
        a. Read the file.
        b. Replace all \`{{PLACEHOLDER}}\` variables with the specific details you synthesized from the project documents.
        c. Rewrite any generic sections to be highly specific and relevant to the "$PROJECT_DIR" project. The goal is to make the framework feel like it was custom-built for this project from day one.

3.  **REPORT & HALT:** After you have completed all the edits, report that the hyper-customization is complete. List all the documents you have customized. Then, STOP and await further instructions.

---
### CORE DOCUMENT 1: Product Requirements Document (PRD)
---
\`\`\`
$PRD_CONTENT
\`\`\`

---
### CORE DOCUMENT 2: Technical Architecture
---
\`\`\`
$ARCH_CONTENT
\`\`\`

---
### CORE DOCUMENT 3: Business Requirements Document (BRD)
---
\`\`\`
$BRD_CONTENT
\`\`\`
EOL

print_success "Generated hyper-customization prompt at: $PROMPT_FILE"

# --- Final Instructions ---
echo ""
echo "=============================================================================="
echo "    🎉  Setup Complete! Your new project is ready for customization. 🎉    "
echo "=============================================================================="
echo ""
echo "Your new project is located at: ../$PROJECT_DIR"
echo ""
echo "NEXT STEPS:"
echo "1. Open the file: $PROMPT_FILE"
echo "2. Copy its entire content."
echo "3. Start a new conversation with your AI assistant."
echo "4. Paste the content as the very first message."
echo ""
echo "The AI will take it from there. Good luck!"
echo ""




