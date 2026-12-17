# Code Review Guidelines
Review the diff and related code, not just the author's description. Prioritize findings:
- Critical/high security or data-loss risks.
- Correctness, broken behavior, contract incompatibility.
- Reliability, concurrency, error handling and observability.
- Performance only with a plausible evidence-backed issue.
- Test gaps and maintainability issues.

Each finding: severity, file/line or symbol, evidence, impact, and actionable fix. Avoid style-only comments if formatter/linter handles them. Do not invent findings; if no issues found, state review scope and remaining limitations.
