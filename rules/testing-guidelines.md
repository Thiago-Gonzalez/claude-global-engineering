---
paths:
  - "**/*Tests.cs"
  - "**/*Test.cs"
  - "**/*.spec.ts"
  - "**/*.test.ts"
  - "**/playwright.config.*"
  - "**/vitest.config.*"
---

# Testing and Validation Guidelines
Choose tests based on behavior, risk, and boundaries:
- Unit tests for isolated logic and invariants.
- Integration tests for persistence, messaging, API contracts and external boundaries.
- Contract tests when producer/consumer compatibility matters.
- E2E tests for critical user journeys, not every edge.
- Include happy path, invalid input, boundary, error, concurrency/idempotency cases where relevant.
- Prefer deterministic tests; avoid brittle timing and shared mutable state.
- Follow repo's framework and naming patterns; don't add a test framework without justification.
- Report commands exactly; distinguish skipped, failed, blocked and passed.
