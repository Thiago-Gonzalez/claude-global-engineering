# Claude Code — Global Engineering Environment

Global personal configuration for Claude Code on Windows. It is independent of any repository and installs under `%USERPROFILE%\.claude`.

## Package contents
- `CLAUDE.md`: concise always-on engineering principles and delegation guidance.
- `rules/`: global and path-scoped engineering guidance converted from the Kiro Steering files.
- `agents/`: 10 Claude Code subagents converted from the Kiro agent profiles.
- `skills/`: 15 reusable skills plus 4 workflow skills (`feature-delivery`, `read-only-investigation`, `bugfix-verified`, `independent-review`).
- `settings.json`: conservative baseline; no hooks or MCP servers are enabled.
- `install.ps1`: installs files with timestamped backups and preserves existing settings.
- `VALIDATE.ps1`: static structure/frontmatter/JSON checks.

## Install (PowerShell)
1. Extract the ZIP.
2. Open PowerShell in the extracted `claude-code-global-engineering` folder.
3. Run:
   ```powershell
   powershell.exe -ExecutionPolicy Bypass -File ".\VALIDATE.ps1"
   powershell.exe -ExecutionPolicy Bypass -File ".\install.ps1"
   ```
   This bypass applies only to that PowerShell process; it does not change the machine's execution policy.
4. Start Claude Code and run `/agents`, then `/doctor`.
5. Confirm the user-level instructions are loaded by asking Claude to summarize the relevant global engineering principles.

## Install destination
`%USERPROFILE%\.claude\`

Expected structure:
- `%USERPROFILE%\.claude\CLAUDE.md`
- `%USERPROFILE%\.claude\agents\*.md`
- `%USERPROFILE%\.claude\rules\*.md`
- `%USERPROFILE%\.claude\skills\<skill-name>\SKILL.md`
- `%USERPROFILE%\.claude\settings.json`

## Important notes
- This is a personal starter configuration, not an organization-enforced policy. Follow your employer's VDI, security and software-use policies.
- Agent tools are explicitly scoped. Review them against your organization's permissions before use.
- The installer backs up replaced `CLAUDE.md`, `agents`, `rules`, `skills` and `settings.json` under `%USERPROFILE%\.claude-backups\`.
- The installer does not delete unrelated files or install Claude Code itself.
- Existing `settings.json` is preserved and minimally merged; inspect it after installation.
- No external MCP server, plugin, hook command or automatic deployment is configured.
- Kiro-specific workflow files were converted into Claude Code skills because Claude Code does not use Kiro's workflow recipe format.
- Some subagent orchestration behavior differs between products. The main Claude Code session remains responsible for coordinating specialists and making final decisions.

## Suggested first checks
- `/agents` — inspect available subagents.
- `/doctor` — diagnose installation and configuration.
- `/context` — inspect loaded context.
- Try `/spec-planning` for a read-only requirements/design/task breakdown.
- Try `/code-review` for a review workflow (read-only).

## Source mapping
| Kiro concept | Claude Code equivalent |
|---|---|
| Steering | `CLAUDE.md` + `rules/` |
| Custom Agents | `agents/` subagents |
| Skills | `skills/<name>/SKILL.md` |
| Hooks | Claude Code hooks in `settings.json` (not auto-configured here) |
| Workflows | Reusable workflow skills |
| permissions.yaml | Claude Code permission settings in `settings.json` (not a direct format conversion) |
