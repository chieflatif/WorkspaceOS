---
name: "Draft LinkedIn Post from Notes"
description: "Uses a specific set of notes to draft a LinkedIn post in the user's brand voice, following proven engagement strategies."
tags: [linkedin, content-creation, social-media]
version: 1.0

# This section defines the specific context files the Orchestration Engine needs to assemble for this workflow.
required_contexts:
  - "personal-context/communication/brand-voice.md"
  - "knowledge/expert-systems/content-expert/linkedin-strategy.md" # Assuming a content-expert is defined by the user
  - "placeholder: 'Path to the source notes file'"

# This section is for future integration with tools.
required_tools:
  - "none"

# This is the meta-prompt template. The engine will inject the content of the
# required_contexts into the {placeholders} before execution.
prompt_template: |
  **Context:**
  1.  **Brand Voice & Style Guide:**
      ```
      {brand-voice.md}
      ```
  2.  **LinkedIn Content Strategy:**
      ```
      {linkedin-strategy.md}
      ```
  3.  **Source Notes:**
      ```
      {notes_placeholder}
      ```

  **Task:**
  Using the provided context, please perform the following actions:
  1.  **Analyze:** Read the Brand Voice, LinkedIn Strategy, and Source Notes.
  2.  **Draft:** Write a new LinkedIn post based on the key ideas in the Source Notes.
  3.  **Apply Strategy:** The post's structure MUST follow the principles outlined in the LinkedIn Content Strategy.
  4.  **Apply Voice:** The post's tone and style MUST adhere to the Brand Voice & Style Guide.
  5.  **Output:** Provide only the final, complete, and ready-to-publish LinkedIn post. Do not include any of your own commentary or preamble.
---
