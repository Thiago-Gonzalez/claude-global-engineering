---
name: aws-messaging
description: Design AWS SQS/SNS/EventBridge messaging contracts and reliable event processing.
---


# AWS Messaging
- Choose service based on event fanout, ordering, filtering, retention, delivery and integration constraints.
- Define event contract/versioning and producer/consumer ownership.
- Consider duplicate delivery, idempotency, retries, DLQ/redrive, visibility timeout, FIFO ordering, batch partial failures.
- IAM permissions should scope resources and actions.
- Observe queue depth/age, DLQ metrics, errors, throttles and processing latency.
- Verify service details in AWS docs relevant to deployed region/service options.
