---
name: code-review
description: Conduct evidence-driven code reviews for correctness, maintainability, security, compatibility and test adequacy.
---


# Review Checklist
1. Compare diff to requirements/acceptance criteria.
2. Check logic, edge cases, nulls, errors, concurrency and compatibility.
3. Check security and sensitive data handling.
4. Check persistence, transactions, messaging, idempotency and performance where relevant.
5. Check tests and quality commands.
6. Report only actionable findings with severity, evidence, impact and suggested fix.
Avoid style-only notes handled by formatter. State scope and limitations.
