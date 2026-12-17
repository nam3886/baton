# Runner: Orca (multi-agent IDE)

Use only if the user runs Orca; everything else in baton works without it.

- Start a worker in its own worktree: `orca orchestration worker-start --worktree new-child --agent <claude|codex|gemini> --spec "<brief>"`.
  It reports back with a `worker_done` message; wait for it, do not poll.
- Close it when done: `orca orchestration worker-release --dispatch <id>`. Remove the worktree: `orca worktree rm <name>`.
- Local-only kit files: copy them into the new worktree before the worker starts (or tell the worker to).
- Token numbers: Orca keeps Claude logs in its own profile folders; point `CLAUDE_CONFIG_DIR` at them (comma list)
  before running `ccusage`.
