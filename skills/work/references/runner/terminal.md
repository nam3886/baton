# Runner: plain terminal (any OS)

Outside Orca only; inside Orca use `orca.md`.

1. `git worktree add ../<repo>.wt/<issue>-<slug> -b <branch> <base-ref>` (`<target-remote>/<integration-branch>`: `upstream` for a fork, else `origin`; the local branch when there is no remote); copy local-only kit files.
2. In that folder, run the provider non-interactively and wait for it to exit. Workers get the narrowest grant: edit
   files and run the repo's own checks; they never push, open PRs or call `gh`. You check the diff (SKILL.md step 4), run the checks
   yourself, commit and publish.
   - Claude: `claude -p "<brief>" --model <model> --effort <effort> --permission-mode acceptEdits --allowedTools "Bash(git status *)" "Bash(git diff *)" "Bash(<test command> *)"`
   - Codex: `codex exec -m <model> -c model_reasoning_effort=<effort> -s workspace-write "<brief>"` (no network)
   - Gemini: `gemini -p "<brief>" -m <model> --approval-mode auto_edit` (edits only: you run tests and commit)
   - Antigravity: `agy -p "<brief>" --model <model> --mode accept-edits --sandbox` (edits only: you run tests and commit)
   A worktree does not confine a shell and shares refs and credentials with the repo, so these limits are the guard.
   A CLI that cannot be given such a grant does not run as a worker: do the task in this session.
3. The result is the exit code and the last lines; the worker leaves edits in the worktree for you to read. No way to run a worker → do the task in
   this session.
4. Done: `git worktree remove <path>` and `git worktree prune`.
- Agents available: only what `command -v` finds on PATH. Use `orca.md` only when `orca worktree current` or `orca agent installed --worktree current --json` succeeds.
