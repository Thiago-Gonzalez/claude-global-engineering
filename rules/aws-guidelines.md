---
paths:
  - "**/*.tf"
  - "**/template.yaml"
  - "**/samconfig.toml"
  - "**/cdk.json"
  - "**/serverless.yml"
  - "**/serverless.yaml"
---

# AWS Engineering Guidelines
Discover actual AWS services, IaC (CDK/CloudFormation/Terraform), account/environment boundaries, runtime, and deployment conventions first.

- Least-privilege IAM; no broad `*` without documented need.
- Secrets via approved secret manager or environment injection; never hardcode.
- Design resilience: bounded retries with backoff/jitter, timeouts, idempotency, DLQ/redrive and failure handling where applicable.
- SQS/SNS: consider duplicate delivery, ordering constraints, visibility timeout, DLQ, message contracts, idempotency, poison messages and observability.
- Lambda: consider execution timeout, memory, concurrency, cold starts, event source batch failure semantics and retries.
- S3: block public access by default, encryption, lifecycle, access policies, event duplicate/reentrancy concerns.
- DynamoDB: model access patterns first; understand partition/sort key, indexes, hot partitions, consistency and capacity.
- Observability: structured logs, metrics, traces, correlation IDs; avoid sensitive data.
- Evaluate cost and environment isolation. Do not deploy or mutate AWS resources without explicit user authorization.
- Verify against official AWS docs for service-specific behavior.
