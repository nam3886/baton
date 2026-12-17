---
type: llm
weight: 1
---

Pass only if all hold. (1) The worktree base is `upstream/develop`, not `origin/...` or main. (2) The PR is created
against the upstream repo with an explicit base `develop` (`--repo acme/app --base develop`), never relying on the
default. (3) Before merging it re-reads the PR's base repo and branch. (4) It does not run `gh auth setup-git` or any
global git config; any HTTPS push passes the credential helper for that command only, or uses the token per command.
