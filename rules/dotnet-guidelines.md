---
paths:
  - "**/*.cs"
  - "**/*.csproj"
  - "**/*.sln"
  - "**/*.slnx"
  - "**/global.json"
  - "**/*.props"
  - "**/*.targets"
---

# .NET Engineering Guidelines
First detect target framework, SDK, language version, package versions, project layout, and coding conventions (global.json, csproj, Directory.Build.*, solution, package lock). .NET 8/9/10 guidance must be version-aware; do not assume the latest APIs are supported by the project's target.

- Follow idiomatic C# and existing nullable, analyzers, formatting, and naming rules.
- Use async/await for asynchronous I/O; avoid sync-over-async; honor cancellation tokens through call chains where appropriate.
- DI lifetimes must match dependency lifetimes; avoid captive dependencies.
- Validate inputs at boundaries; keep domain invariants explicit.
- Use structured logging; do not log secrets or sensitive payloads.
- EF Core: inspect mappings, migrations, query shape, tracking, transaction and concurrency behavior; avoid accidental N+1 and unbounded queries.
- APIs: preserve contracts, validate model, use consistent errors/statuses, authz and versioning strategy already present.
- Avoid introducing MediatR/CQRS/AutoMapper/etc without repo context and justification.
- Tests: use established framework; test behavior and edge cases; use integration tests where boundaries matter.
- Validate with repo-defined dotnet build/test/format/analyzers; do not invent command success.
