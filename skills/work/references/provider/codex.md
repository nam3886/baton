# Provider: Codex CLI

- Reads `AGENTS.md` directly.
- Plugin skills are namespaced the same way: `baton:init`, `baton:work`...; mention one with `$baton:work` or pick
  it from `/skills`. Slash `/baton:...` is Claude syntax.
- No named subagents; review with `codex review` (or `/review`); a worker is a new `codex exec` in its own worktree:
  `codex exec -m <model> -c model_reasoning_effort=<effort> "<brief>"`.
- Per-repo config: `.codex/config.toml` in the repo (loaded for trusted projects): `[plugins."name"] enabled`,
  `[mcp_servers.name] enabled`.
- Tokens: `ccusage codex session --json` (reads `~/.codex/sessions`, or `$CODEX_HOME/sessions`).
