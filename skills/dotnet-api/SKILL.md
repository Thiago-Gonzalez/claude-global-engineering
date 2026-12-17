---
name: dotnet-api
description: Implement or review ASP.NET Core APIs with version-aware C#/.NET practices. Use for API endpoints, middleware, DI, validation, error handling, and integration tests.
---


# .NET API Workflow
- Detect target framework and SDK from repo metadata.
- Follow existing API conventions, route and contract versioning, auth policies and error envelopes.
- Validate inputs at boundary; use cancellation tokens for async I/O.
- Keep application/business logic out of transport layer according to current architecture.
- Check DI lifetimes, observability, exception handling and OpenAPI.
- Add tests for valid, invalid, unauthorized/forbidden and relevant failure cases.
- Build and test with repo commands; report evidence.
