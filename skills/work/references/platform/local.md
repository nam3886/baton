# Platform: local only (no remote, unknown host, or no CLI)

Issues: `git-bug` (issues stored in git refs, works offline, syncs with GitHub/GitLab later through bridges).
Install: Go (`go install github.com/git-bug/git-bug@latest`), Homebrew, Scoop, or the release binary.

- Issue: `git-bug bug new -t "<title>" -m "<body>"`; list: `git-bug bug`; comment: `git-bug bug comment new <id> -m "..."`;
  labels: `git-bug bug label new <id> in-progress`; close: `git-bug bug status close <id>`.
- No PRs: the "PR" is the branch. Run the checks, write the evidence and the verdict as a `git-bug` comment, then
  merge locally: `git switch main && git merge --no-ff <branch>`. This is the one case where you merge on the
  integration branch yourself, only after checks pass and (high risk) the user approved.
- Remote exists but no CLI: push branches, give the user the compare URL to open the PR by hand.
- If git-bug cannot be installed: keep a `## Tasks` list in the user's notes outside the repo and say so; never a
  handoff file inside the repo.
