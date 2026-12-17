---
paths:
  - "**/*.sql"
  - "**/*DbContext*.cs"
  - "**/*Repository*.cs"
  - "**/*Migration*.cs"
---

# Database Guidelines
Identify engine and version, ORM/driver, schema/migrations, query patterns, transaction semantics, and data criticality.

- Parameterize values; never build SQL with untrusted string concatenation.
- Inspect query plan/index selectivity for performance claims.
- Consider isolation, locks, deadlocks, consistency, pagination, nullability and data volume.
- Migration changes should be forward/backward compatibility-aware and have rollback/recovery plan.
- Avoid destructive DDL/DML without explicit authorization and backups/impact discussion.
- Do not assume SQL Server/PostgreSQL/MySQL syntax is interchangeable.
- Test data access at appropriate integration level; do not expose real production data.
