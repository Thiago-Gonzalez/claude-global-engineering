---
name: dotnet-ef-core
description: Use when implementing or reviewing EF Core mappings, queries, migrations, transactions, and performance.
---


# EF Core Playbook
- Identify EF Core version and provider from package files.
- Inspect entity configuration, migrations and existing query style.
- Evaluate tracking vs no-tracking, projection, pagination, N+1, indexes, concurrency and transactions.
- Migrations: consider expand/contract, data impact, deployment order and rollback; do not apply migration to a live database without approval.
- Tests should use the repository's established integration approach; avoid assuming InMemory provider accurately models relational semantics.
