---
name: feature-delivery
description: Feature delivery workflow. Invoke when the user requests this repeatable engineering process.
---

# Feature Delivery

# Feature Delivery — Workflow prompt playbook

Prompt to Kiro:
"Create a workflow for this feature. Plan the steps: spec-planner creates testable requirements/design/task list; software-architect reviews the design (pause for my approval on material decisions); relevant implementation specialist(s) implement bounded tasks; test-engineer validates acceptance criteria; code-reviewer independently reviews diff and tests; orchestrator synthesizes results. Keep changes scoped. Pass artifact outputs explicitly between steps. Use bounded review/fix iterations (maximum 2), stop if validation cannot be run or a destructive/production action is proposed, and ask me before any such action. Show me the proposed workflow tree before starting."

Expected outputs: requirements/design/tasks; implementation diff; test evidence; independent review findings; summary of unresolved risks.

## Execution safeguards
- Inspect repository facts and available commands before acting.
- Present the plan and acceptance criteria before non-trivial changes.
- Ask before destructive, irreversible, production or materially architectural actions.
- Run only authorized validations and report exact outcomes.

