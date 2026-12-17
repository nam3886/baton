# Platform: local only (no remote, unknown host, or no CLI)

Issues: `git-bug` (issues stored in git refs, works offline, syncs with GitHub/GitLab later through bridges).
Install: Go (`go install github.com/git-bug/git-bug@latest`), Homebrew, Scoop, or the release binary.

- Issue: `git-bug bug new -t "<title>" -m "<body>"`; list: `git-bug bug`; comment: `git-bug bug comment new <id> -m "..."`;
  labels: `git-bug bug label new <id> in-progress`; close: `git-bug bug status close <id>`. First use: create an
  identity with `git-bug user create`.
- No remote at all: the base is the local integration branch (not `origin/...`). No PRs: the "PR" is the branch. Run
  the checks, write the evidence and verdict as a `git-bug` comment, then merge locally with
  `git merge --no-ff <branch>` in the checkout that has the integration branch, only if that checkout is clean and
  checks passed (high risk: the user approved). Otherwise stop and report the branch and commit, waiting for the user.
- Remote exists but no CLI: push branches and give the user the compare URL to open the PR by hand; this is not the
  local merge above.
- git-bug cannot be installed: say so and stop at the plan; the branch and commits are the record. No notes files.

## Report

`git-bug bug` (open issues), `git branch --no-merged <integration-branch>`, `git worktree list`; merged work is the
`git log --merges --since=7.days <integration-branch>` list.
