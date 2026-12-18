# baton's own PRs: one open PR per purpose

Applies before `init`, `update` or `remove` plans or opens a PR (or MR), in this repo or any other.

- Purposes and branches: `chore/baton-init`, `chore/baton-update-<version>`, `chore/baton-remove`,
  `chore/baton-push-fix` (a direct-push fix outside the init PR), `chore/baton-cleanup-<this repo's owner>-<name>` (in
  another repo; `/` in the owner path becomes `-`). The first line of the PR body is
  `<!-- baton:pr <purpose> <canonical owner/name of the repo being set up> -->`.
- Look first, on the repo that would receive it, open and closed: `gh pr list -R <repo> --state all --limit 1000
  --json number,title,headRefName,body,state,url` (GitLab: `glab mr list -R <repo> --all -P 100 -p <page> -F json`,
  page after page until one comes back short; local: `git branch --list 'chore/*'`). As many results as the limit →
  raise it. The lookup fails or may be incomplete → create nothing and say so.
- Same purpose = that marker, or that branch, or, for a PR from an earlier run or version without a marker, a title,
  body or changed files that do the same job for the same repo (read a likely one: `gh pr view <n> -R <repo> --json
  files`; `glab mr diff <n> -R <repo>`). Another version's update PR is the same purpose.
- A marker's repo name may be from before a rename or transfer: resolve it to the canonical name before comparing.
  Naming a different repo → not a match. A branch of that name that holds another repo's work: leave it, add `-2`.
- An **open** one exists → **never open a second**. Give its URL in the preview and report. Add to it only when it is
  baton's own and the user accepts; otherwise leave it as it is. A pushed branch without a PR is reused the same way.
- Closed unmerged → say so; the user decides whether to try again. Merged → that work is done; it does not block a
  later, different change (the next update, a new fix).
- Look again right before creating: the preview may be old by then.
