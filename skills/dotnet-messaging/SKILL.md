---
name: dotnet-messaging
description: Design or implement .NET messaging with SQS/SNS/RabbitMQ or relevant broker. Use when creating consumers, publishers, retry, DLQ or event contracts.
---


# Messaging Reliability Playbook
- Identify broker and client/library version.
- Define message contract, schema evolution and ownership.
- Account for at-least-once delivery and idempotency.
- Set timeout, retry/backoff, DLQ/redrive and poison message policy.
- For batch handlers, understand partial batch failure support.
- Correlate logs/traces and avoid sensitive message payload logs.
- Test duplicate delivery, transient failure, malformed messages and contract compatibility.
