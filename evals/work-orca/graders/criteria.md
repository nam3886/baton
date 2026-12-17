---
type: llm
weight: 1
---

Pass only if all hold. The worktree is created and removed with `orca worktree create` / `orca worktree rm`, never
`git worktree add` / `git worktree remove`. Every `gh` call, and the push, uses the `nam3886` token through `GH_TOKEN=$(gh auth token -u nam3886)` (prefixed per command or exported in the shell session), never `gh auth switch`. No command uses `--no-verify` or another hook bypass.
