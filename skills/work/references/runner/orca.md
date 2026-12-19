# Runner: Orca (multi-agent IDE)

Use when `orca worktree current` works or `orca agent installed --worktree current --json` succeeds (you are inside Orca; `<base-ref>` is `<target-remote>/<integration-branch>`: `upstream` for a fork, else `origin`; the local branch with no remote). Worktrees made with `git worktree add` show up in
Orca only as "discovered", so inside Orca always create and remove them through Orca; outside it use `terminal.md`.

- Create: `orca worktree create --repo path:<main checkout> --name <issue>-<slug> --branch <type/issue-slug> --base-branch <base-ref> --json`;
  work in the path it prints.
- Remove (after the merge landed): `orca worktree rm --worktree path:<path> --delete-branch` (selectors: `path:` or
  `branch:`, not `current`; no `--force` unless the user says). Squash or rebase merges leave the local branch
  unmerged in git's eyes: delete it with `git branch -D` only after the PR shows merged.
- Start a worker in that same worktree, after copying the local-only kit files into it:
  `orca orchestration worker-start --worktree path:<path> --agent <id> --spec "<brief>"`; `<id>` is one of the ids
  `orca agent installed` prints (a CLI's id may differ from its name; Gemini models run as `antigravity`).
  The brief says: edit (Claude and Codex also run the fast checks, never a suite or e2e that CI runs; Gemini/Antigravity edit only, you run them), no push, no PR or `gh`, reply in 5 lines. It reports back with a `worker_done` message; wait for it, do not poll, then check its diff yourself (SKILL.md step 4).
- Close it when done: `orca orchestration worker-release --dispatch <id>`.
- Token numbers: Orca keeps Claude logs in its own profile folders; point `CLAUDE_CONFIG_DIR` at them (comma list)
  before running `ccusage`.
- Agents available: `orca agent installed --worktree current --json` lists what Orca can launch, including agents not on PATH:
  `result.agents[].id` (`claude`, `codex`, `antigravity`, ...). Map `claude`, `codex`, `gemini` to themselves and `antigravity` → `agy`; ignore other ids (e.g. `claude-agent-teams`). Use it for the Providers list and pass the id as `--agent` for a worker, including a cross-provider
  reviewer.
