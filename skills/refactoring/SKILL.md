---
name: refactoring
description: Plan a safe incremental refactor while preserving observable behavior and contracts.
---


# Refactoring Workflow
- Identify code smells and evidence, intended outcomes, and explicit non-goals.
- Establish current behavior with tests or characterization tests.
- Plan small steps preserving public contracts.
- Avoid simultaneous feature changes.
- Validate after each meaningful step; compare tests and diff.
- Record risks and rollback approach.
