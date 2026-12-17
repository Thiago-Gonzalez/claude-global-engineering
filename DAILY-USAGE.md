# Daily Usage — Claude Code

## Inspect setup
- `/agents` — list and inspect subagents.
- `/doctor` — diagnose the Claude Code setup.
- `/context` — inspect context usage.

## Useful prompts
- "Use `spec-planning` to analyze this feature and produce requirements, design and tasks. Do not implement."
- "Ask `software-architect` for a read-only assessment of the current architecture. Cite paths and separate facts from assumptions."
- "Use `dotnet-engineer` to inspect target framework and conventions, implement this bounded task, then run relevant tests."
- "Use `angular-engineer` to detect Angular/TypeScript versions and follow existing project patterns."
- "Use `aws-engineer` to review event flow, IAM least privilege, retries, idempotency, DLQ, observability and cost. Do not deploy."
- "Use `code-reviewer` in read-only mode to review the diff against acceptance criteria."
- "Run `feature-delivery` and show the plan before implementation."
- "Run `independent-review` on the current changes without editing files."

## Important distinction
Subagents are invoked by the main Claude Code session using its Agent capability. Skills are reusable procedures invoked with `/skill-name` or automatically when Claude determines they match the task. Rules provide standing constraints; path-scoped rules load only for matching files.
