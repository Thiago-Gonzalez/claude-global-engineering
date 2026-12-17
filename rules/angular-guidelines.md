---
paths:
  - "**/*.ts"
  - "**/*.tsx"
  - "**/*.html"
  - "**/*.scss"
  - "**/angular.json"
  - "**/package.json"
  - "**/tsconfig*.json"
---

# Angular Engineering Guidelines
Detect Angular version from package.json, lockfile, angular.json, TypeScript version and workspace patterns. Angular 18 and 20 have version-specific differences; do not apply syntax/API based on latest docs without checking target.

- Follow current project's standalone/module architecture, style and state strategy.
- Use strict TypeScript; avoid `any` unless justified and contained.
- Prefer clear component responsibility; avoid oversized components and duplicate state.
- Use Signals, RxJS, forms, and change detection in a manner compatible with detected version and existing conventions.
- Manage subscriptions/lifecycles safely; avoid nested subscriptions when composition works.
- Keep API communication in services/data-access layers according to project patterns.
- Consider accessibility, responsive behavior, loading/empty/error states, and security (sanitization; no unsafe bypass by default).
- Tests follow existing runner and patterns; check lint, build, unit tests and relevant e2e.
- Do not force migrations or new state libraries without request and rationale.
