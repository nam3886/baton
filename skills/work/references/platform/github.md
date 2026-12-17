# Platform: GitHub (`gh`)

Check once: `gh auth status`. Not installed or not logged in → use `local.md` for issues and tell the user.

- Issue: `gh issue create -t "<title>" -b "<body>" [-l risk:high]`; claim: `gh issue edit N --add-assignee @me --add-label in-progress`.
  Issues kept in another repo (AGENTS.md says where): add `-R owner/repo` and the label AGENTS.md names.
- State comment: `gh issue comment N -b "..."`, `gh pr comment N -b "..."`.
- PR: `gh pr create --draft -t "<type>: ..." -F body.md`; ready: `gh pr ready N`.
- Checks at a sha: `gh pr checks N` (all must pass at the head you merge).
- Merge: `gh pr merge N --merge --match-head-commit <sha>` (use `--squash` if the repo squashes). Turn on
  "Automatically delete head branches" in repo settings if you own it; else `git push origin --delete <branch>`.
- Revert: `gh pr revert N`.
- Fork without write access: push to your fork, `gh pr create --repo upstream/repo --head you:branch`.
- Evidence files: drag into the PR in the browser, or keep a draft release named `evidence` and
  `gh release upload evidence pr<N>-<sha7>-<before|after>.<ext>` (unique names; release assets do not count toward
  the Actions storage quota).

Free plan, private repo: branch protection and required checks are not available, so nothing stops a bad merge;
merging only the exact green sha (`--match-head-commit`) is the guard.

Quota: hosted Actions minutes are limited per month on private repos (Linux 1x, Windows 2x, macOS 10x cost). Prefer
Linux, run Windows/macOS jobs only for releases, keep artifacts short (`retention-days`). Public repos: hosted runners
are free; never run fork PRs on self-hosted runners.

## Report

```
since=$(date -d '7 days ago' +%F 2>/dev/null || date -v-7d +%F)    # PowerShell: (Get-Date).AddDays(-7).ToString('yyyy-MM-dd')
gh pr list --state merged --search "merged:>=$since" --json number,title,createdAt,mergedAt,comments
gh run list --branch main --created ">=$since" --json workflowName,conclusion
gh pr list --json number,title,isDraft,labels
gh issue list -l needs-owner ; gh issue list -l next
git worktree list ; git branch -r --merged origin/main
```
Count reverts by title `Revert "`; median of mergedAt − createdAt; average of `Token:` comment lines.
