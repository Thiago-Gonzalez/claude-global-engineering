---
name: independent-review
description: Independent review workflow. Invoke when the user requests this repeatable engineering process.
---

# Independent Review

# Independent Review — Workflow prompt playbook

Prompt:
"Create a workflow with independent code-reviewer and security-reviewer branches to review the supplied diff against requirements. Read-only. Each branch must report severity, exact evidence, impact and actionable remediation. Join and deduplicate findings without downgrading severity. Include test evidence and gaps. Do not change files. Show plan before starting."

## Execution safeguards
- Inspect repository facts and available commands before acting.
- Present the plan and acceptance criteria before non-trivial changes.
- Ask before destructive, irreversible, production or materially architectural actions.
- Run only authorized validations and report exact outcomes.

