# baton's own PRs: one open PR per purpose

Applies before `init`, `update` or `remove` plans or opens a PR (or MR), in this repo or any other.

- Purposes and branches: `chore/baton-init`, `chore/baton-update-<version>`, `chore/baton-remove`,
  `chore/baton-push-fix` (a direct-push fix outside the init PR), `chore/baton-cleanup-<this repo's name>` (in
  another repo). The first line of the PR body is `<!-- baton:pr <purpose> <canonical owner/name of the repo being set up> -->`.
- Look first, on the repo that would receive it: `gh pr list -R <repo> --state open --limit 200 --json number,title,headRefName,body,files,url`
  (GitLab: `glab mr list -R <repo> -P 100 -F json`; local: `git branch --list 'chore/*'`). Same purpose = that marker,
  that branch, or, for a PR from an earlier run or version without them, a title, body or file list that does the same
  job for the same repo (cleanup: removes or rewrites the same notes). Another version's update PR is the same purpose.
- One exists → **never open a second**. Give its URL in the preview and report. Add to it only when it is baton's own
  and the user accepts; otherwise leave it as it is. A pushed branch without a PR is reused the same way.
- One was closed unmerged → say so; the user decides whether to try again.
- Look again right before creating: the preview may be old by then.
