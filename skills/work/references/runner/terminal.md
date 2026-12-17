# Runner: plain terminal (any OS)

Outside Orca only; inside Orca use `orca.md`.

1. `git worktree add ../<repo>.wt/<issue>-<slug> -b <branch> <base-ref>` (`origin/<integration-branch>`; the local branch when there is no remote); copy local-only kit files.
2. In that folder, run the provider non-interactively and wait for it to exit. Edits alone are not enough: it must also
   run tests and git, so grant those in the command (and only in this worktree):
   - Claude: `claude -p "<brief>" --model <model> --effort <effort> --permission-mode acceptEdits --allowedTools "Bash(git:*)" "Bash(gh:*)" "Bash(<test command>:*)"`
   - Codex: `codex exec -m <model> -c model_reasoning_effort=<effort> -s workspace-write "<brief>"` (this sandbox has no network: the worker commits, the lead pushes)
   - Gemini: `gemini -p "<brief>" -m <model> --approval-mode auto_edit`
   - Antigravity: `agy -p "<brief>" --model <model> --mode accept-edits`
   A worker that cannot get these permissions does not run: do the task in this session.
3. The result is the exit code and the last lines; details are on the PR. No way to run a worker → do the task in
   this session.
4. Done: `git worktree remove <path>` and `git worktree prune`.
- Agents available: only what is on PATH. Use `orca.md` only when `orca worktree current` succeeds.
