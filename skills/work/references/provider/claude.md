# Provider: Claude Code

- Reads `CLAUDE.md`, not `AGENTS.md`: keep a `CLAUDE.md` with the line `@AGENTS.md`.
- Skills from this plugin: `/baton:init`, `/baton:work`, `/baton:update`, `/baton:remove`.
- Subagents: `Explore`, `general-purpose`; review: `/code-review`. Headless: `claude -p "<prompt>" --model <m> --effort <e>`.
- Per-repo plugins: `enabledPlugins` in `.claude/settings.json` (committed) or `.claude/settings.local.json` (local).
- Quota out: the session says usage limit reached; hand over to the next provider in AGENTS.md `Providers`.
- Tokens: `ccusage session --json` (logs under `~/.claude/projects/<path>`; set `CLAUDE_CONFIG_DIR` if elsewhere).
