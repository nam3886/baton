# Runner: plain terminal (any OS)

Outside Orca only; inside Orca use `orca.md`.

1. `git worktree add ../<repo>.wt/<issue>-<slug> -b <branch> origin/<integration-branch>`; copy local-only kit files.
2. In that folder, run the provider non-interactively in the background (see `../provider/<name>.md` for flags):
   - Claude: `claude -p "<brief>" --model <model> --effort <effort>`
   - Codex: `codex exec -m <model> -c model_reasoning_effort=<effort> "<brief>"`
   - Gemini: `gemini -p "<brief>" -m <model>`
3. The result is the exit code and the last lines; details are on the PR.
4. Done: `git worktree remove <path>` and `git worktree prune`.
