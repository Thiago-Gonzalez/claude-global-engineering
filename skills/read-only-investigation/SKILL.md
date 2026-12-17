---
name: read-only-investigation
description: Read only investigation workflow. Invoke when the user requests this repeatable engineering process.
---

# Read Only Investigation

# Read-only Investigation — Workflow prompt playbook

Prompt:
"Create a read-only workflow to investigate [question]. Use the minimum specialist agent(s). Inspect relevant files and official docs where needed. Do not edit files, run mutating commands, or change infrastructure. Report conclusions with repository paths/symbols and citations for external docs; distinguish evidence from assumptions; include uncertainty and next actions. Show proposed workflow before running."

## Execution safeguards
- Inspect repository facts and available commands before acting.
- Present the plan and acceptance criteria before non-trivial changes.
- Ask before destructive, irreversible, production or materially architectural actions.
- Run only authorized validations and report exact outcomes.

