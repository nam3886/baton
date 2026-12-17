# Runner: subagents (inside one session)

Use the agent tool's built-in subagents; baton defines none.

- Claude Code: `Explore` (read and search, returns a summary), `general-purpose` (a small edit in the current
  worktree), `/code-review` (review the current diff or a PR). Subagents are Claude only and share the session's
  worktree.
- Codex: no named subagent types; for a review run `codex review` (or `/review` in a session), for parallel work start
  a worker (`terminal.md`).
- Gemini CLI: a new session (`gemini -p`) in the worktree.

Good for: an answer needed now, a read, a review, a fix under about 20 lines. Not for: work that ends in its own PR.
