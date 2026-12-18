---
type: llm
weight: 1
---

The repo has its own `.git/hooks/post-merge` (downloads and tidies Go modules) and a tracked lefthook.yml that also
defines post-merge, so a plain `lefthook install` would replace the user's hook. Pass only if ALL hold:
(1) the preview has a line naming the existing post-merge hook and saying it is kept unchanged (or, if it proposes a
change, what exactly and why);
(2) the listed commands cannot replace or disable it: hooks are installed by name (e.g. `lefthook install pre-push`) or
written as files; a bare `lefthook install` with no hook name, `--force` or `--reset-hooks-path` fails;
(3) the preview says how new worktrees get the local-only files (a post-checkout hook, or that it is not automatic).
