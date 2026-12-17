# Platform: GitHub (`gh`)

Check once: `gh auth status`. Not installed or not logged in → use `local.md` for issues and tell the user.

**Several accounts.** The active one may not own the repo, and baton never runs `gh auth switch`. Pick the account per
command: the repo owner if it is logged in (`gh auth status` lists them), else the logged-in account that
`GH_TOKEN=$(gh auth token -u <acct>) gh repo view <owner/repo> --json viewerPermission` shows can push. Then prefix
every `gh` call and every `git push`/`fetch`/`push --delete` (with the credential-helper flags below) with
`GH_TOKEN=$(gh auth token -u <acct>)` (Enterprise host: `-h <host>`, and `GH_ENTERPRISE_TOKEN` instead), or export it for the shell session. PowerShell: `$env:GH_TOKEN = gh auth token -u <acct>`.
Write the chosen account in the AGENTS.md block (`GitHub account`). Never run `gh auth setup-git` or any
`git config --global`: they change every repo on the machine. For an HTTPS push use the helper for this one command:
`GH_TOKEN=$(gh auth token -u <acct>) git -c credential.helper= -c "credential.helper=!gh auth git-credential" push ...`.
An SSH remote ignores `GH_TOKEN` and uses the user's own key: say so in the preview and push as that key's owner. Check the permission on each repo an action touches
(code repo, issues hub, upstream), not only the code repo; several accounts fit → list them in the preview. Never print the token.

- Issues in a hub repo: every issue command takes `-R <hub>`, and the PR body says `Refs <hub>#N`.
- Issue: `gh issue create -t "<title>" -b "<body>" [-l risk:high]`; claim: `gh issue edit N --add-assignee @me --add-label in-progress`.
  Issues kept in another repo (AGENTS.md `Issues` says where): add `-R owner/hub` and the label `repo:<name>`; the PR
  body says `Refs owner/hub#N`.
- State comment: `gh issue comment N -b "..."`, `gh pr comment N -b "..."`.
- PR: `gh pr create --draft --repo <target-repo> --base <integration-branch> --head <branch-or-fork:branch> -t "<type>: ..." -F body.md` (always pass the base: without it gh may pick the default branch); ready: `gh pr ready N`.
- Before merging, re-read `gh pr view N --json baseRefName,baseRepository,headRefOid`: base repo and branch must be the recorded target, head the sha you checked.
- Checks at a sha: required names come from the ruleset (`gh api repos/<o>/<r>/rules/branches/<branch>`) and classic
  protection (`gh api repos/<o>/<r>/branches/<branch>/protection/required_status_checks`), else the workflow's job
  names. Read results at the head sha from both `commits/<sha>/check-runs` and `commits/<sha>/status` (some CI reports
  only statuses): each required name must be `success`; absent, pending or skipped is not a pass. GitHub may judge a
  test merge commit, not the head: that is fine for the gate, but re-read after any base change.
- Merge: `gh pr merge N --merge|--squash|--rebase --match-head-commit <sha>` with a method the repo allows. Merge queue on: `gh pr merge N --auto --match-head-commit <sha>` (no method) and confirm it landed. Turn on
  "Automatically delete head branches" in repo settings if you own it; else `git push <push-remote> --delete <branch>` (a fork's own remote, not upstream).
- Revert: `gh pr revert N`.
- Fork without write access: push to your fork remote, `gh pr create --repo <upstream> --base <integration-branch> --head <you>:<branch>`; the base is `<target-remote>/<integration-branch>` (`upstream`).
- Evidence: test output and a text summary go in the PR body; images and video are CI artifacts (link them; they are
  zips, not inline) or, if the user can drag them into the PR in a browser, inline. Draft-release assets do not render
  in PR markdown: use a published release only if the user agrees.

Free plan, private repo: branch protection and required checks are not available, so nothing stops a bad merge;
merging only the exact green sha (`--match-head-commit`) is the guard.

Quota: hosted Actions minutes are limited per month on private repos (Linux 1x, Windows 2x, macOS 10x cost). Prefer
Linux, run Windows/macOS jobs only for releases, keep artifacts short (`retention-days`). Public repos: hosted runners
are free; never run fork PRs on self-hosted runners.

## Report

```
since=$(date -d '7 days ago' +%F 2>/dev/null || date -v-7d +%F)    # PowerShell: (Get-Date).AddDays(-7).ToString('yyyy-MM-dd')
gh pr list --state merged --search "merged:>=$since" --json number,title,createdAt,mergedAt,comments
gh run list --branch <integration-branch> --created ">=$since" --json workflowName,conclusion
gh pr list --json number,title,isDraft,labels
gh issue list -l needs-owner
git worktree list ; git branch -r --merged origin/<integration-branch>
```
Count reverts by title `Revert "`; median of mergedAt − createdAt; average of `Token:` comment lines.

Online self-hosted runners: `gh api repos/<owner>/<repo>/actions/runners` (and `orgs/<owner>/actions/runners`); keep
`status: online`. Propose them only for private repos; no list or no access → say so, propose nothing.
