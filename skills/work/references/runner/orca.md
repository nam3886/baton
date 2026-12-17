# Runner: Orca (multi-agent IDE)

Use when `orca worktree current` works (you are inside Orca). Worktrees made with `git worktree add` show up in
Orca only as "discovered", so inside Orca always create and remove them through Orca; outside it use `terminal.md`.

- Create: `orca worktree create --repo path:<main checkout> --name <issue>-<slug> --branch <type/issue-slug> --base-branch origin/<integration-branch> --json`;
  work in the path it prints.
- Remove (after merge): `orca worktree rm --worktree <selector> --delete-branch` (no `--force` unless the user says).
- Start a worker in its own worktree: `orca orchestration worker-start --worktree new-child --agent <claude|codex|gemini> --spec "<brief>"`.
  It reports back with a `worker_done` message; wait for it, do not poll.
- Close it when done: `orca orchestration worker-release --dispatch <id>`.
- Local-only kit files: copy them into the new worktree before the worker starts (or tell the worker to).
- Token numbers: Orca keeps Claude logs in its own profile folders; point `CLAUDE_CONFIG_DIR` at them (comma list)
  before running `ccusage`.
