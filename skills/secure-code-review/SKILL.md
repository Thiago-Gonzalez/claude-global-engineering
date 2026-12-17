---
name: secure-code-review
description: Review code changes for security vulnerabilities and provide evidence-backed findings and remediation.
---


# Secure Review
Scope diff and affected boundaries. Review authentication, authorization, input validation, injection, SSRF, secret exposure, sensitive logging, dependency/supply chain, unsafe deserialization, file paths, CORS/CSRF, IAM least privilege.
Report findings in format:
- Severity
- Evidence (file/line/symbol)
- Impact
- Conditions/exploitability
- Remediation
Do not execute destructive or exploit actions. Do not invent findings.
