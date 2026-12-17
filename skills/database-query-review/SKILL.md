---
name: database-query-review
description: Review SQL and database access for correctness, performance, safety and dialect compatibility.
---


# Database Review
- Detect engine/version and ORM/driver.
- Use parameterized statements; inspect explain/query plans where possible.
- Consider indexes and selectivity, joins, pagination, cardinality, lock/isolation, transaction boundaries.
- Identify data volume and workload assumptions.
- Avoid performance assertions without measurements or plausible plan evidence.
- Treat destructive schema/data operations as approval-gated.
