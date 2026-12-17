---
name: bugfix-verified
description: Bugfix verified workflow. Invoke when the user requests this repeatable engineering process.
---

# Bugfix Verified

# Bug Fix Until Verified — Workflow prompt playbook

Prompt:
"Create a bounded workflow: reproduce or establish evidence; bug-investigation agent forms/discriminates hypotheses; relevant implementation specialist makes a narrow fix; test-engineer adds regression test and reruns same verification. code-reviewer independently checks. Maximum 3 implementation iterations. Stop and ask if repro is unavailable, evidence is inconclusive, scope expands, or validation is blocked. No deployment. Show plan before running."

## Execution safeguards
- Inspect repository facts and available commands before acting.
- Present the plan and acceptance criteria before non-trivial changes.
- Ask before destructive, irreversible, production or materially architectural actions.
- Run only authorized validations and report exact outcomes.

