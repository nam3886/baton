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

- Issues in a hub repo: every issue command takes `-R <hub>`, and the PR body names it `<hub>#N` (`Closes` or `Refs` as `work` step 7 says).
- Issue (add `-R <repo holding the issues>` in a fork checkout; examples below omit it): `gh issue create -t "<title>" -b "<body>" [-l risk:high]`; claim: `gh issue edit N --add-assignee @me --add-label in-progress`.
  Issues kept in another repo (AGENTS.md `Issues` says where): add `-R owner/hub` and the label AGENTS.md records, if any; the PR
  body names it `owner/hub#N`, with the same choice of word.
- State comment: `gh issue comment N -b "..."`, `gh pr comment N -R <target-repo> -b "..."`.
- PR: `gh pr create --draft --repo <target-repo> --base <integration-branch> --head <branch-or-fork:branch> -t "<PR title, work step 7>" -F body.md` (always pass the base: without it gh may pick the default branch). Record the printed PR URL: it names the target repo and number.
- Every later call pins the target: `gh pr ready N -R <target-repo>`, `gh pr comment N -R <target-repo> -b "..."`, `gh pr checks N -R <target-repo>`, `gh pr merge N -R <target-repo> ...`, `gh pr revert N -R <target-repo>`. `gh api` has no `-R`: put the repo in the path (`repos/<o>/<r>/...`; Enterprise: `--hostname <host>`). PR repo and issues hub are different repos: issue commands take `-R <hub>`, PR commands `-R <target-repo>`. A bare number in a fork checkout may be another repo's PR.
- Before merging, re-read `gh pr view N -R <target-repo> --json url,baseRefName,headRefOid,isDraft,state` (gh has no `baseRepository` field): `url` must start with the recorded target repo, `baseRefName` equal the recorded base, `headRefOid` the sha you checked, `state` OPEN. Same facts via API: `gh api repos/<o>/<r>/pulls/N --jq '[.base.repo.full_name,.base.ref,.head.sha]'`.
- Checks at a sha: required names come from the ruleset (`gh api repos/<o>/<r>/rules/branches/<branch>`, `required_status_checks`, field `integration_id`) and classic
  protection (`gh api repos/<o>/<r>/branches/<branch>/protection/required_status_checks`, `checks[].app_id`; "Branch not protected" = none; on either call, 403 `Upgrade to GitHub Pro or make this repository public` = the plan has none, so none; any other error is not "none"), else the workflow's job
  names. baton passes a required name only when **every** result with that name on the head sha passes, whatever its
  source: collect all `commits/<sha>/check-runs` entries (`name`, `status`, `conclusion`, `app.id`; paginate) and all
  `commits/<sha>/status` `statuses[]` entries (`context`, `state`; the top-level `state` reads `pending` when there are none, ignore it). For each
  required name: at least one result, and every result with that name is `completed/success` (check run) or `success`
  (status). One red, pending, skipped or neutral result of either kind fails the name, even beside a green one; a green
  result from an app other than the rule's `integration_id`/`app_id` does not count. Also read `gh pr view N -R <target-repo> --json mergeStateStatus`: anything but `CLEAN` is not ready (`BLOCKED`, `BEHIND`, `DIRTY`, `UNKNOWN`), except `HAS_HOOKS` (ready) and `UNSTABLE` (a non-required result is red: ready only when the required set was read and passes above, else ask); this is GitHub's own verdict, including the test merge commit, which results on the head sha do not show. Required set, source or verdict cannot be determined → stop and ask.
- Merge: `gh pr merge N -R <target-repo> --merge|--squash|--rebase --match-head-commit <sha>` with a method the repo allows. Merge queue on: `gh pr merge N -R <target-repo> --auto --match-head-commit <sha>` (no method) and confirm it landed. Turn on
  "Automatically delete head branches" in repo settings if you own it (and AGENTS.md `Platform settings` allows it); else `git push <push-remote> --delete <branch>` (a fork's own remote, not upstream).
- Wait for checks (`work` step 9): `gh pr checks N -R <target-repo> --watch` (no `--fail-fast`: an optional red job would end the
  wait while required ones still run), one command per PR. `no checks reported` right after a push: none has registered
  yet, so run `sleep 30` then the same command once more (that one retry is not polling); still none → CI did not start,
  find out why. Do not use
  `--auto` for this: private repos on GitHub Free lack it, and it stays armed when a writer pushes again, so a head
  whose evidence nobody read can merge.
- A PR that a workflow opened or updated with the repo's own `GITHUB_TOKEN` (release and dependency bots): its
  `pull_request` runs wait for approval and no checks show: do not merge over that. Someone with write access selects
  **Approve workflows to run** on the PR; then wait and gate as usual. To run them without approval the owner gives that
  workflow a GitHub App or personal access token (GitHub docs, GITHUB_TOKEN).
- Red integration branch: for each build or test workflow that runs on it after a push or on a schedule (not deploy or
  housekeeping ones), and for each of those triggers it has (`on:`), `gh run list -R <target-repo> --workflow <file>
  --branch <branch> --event <push|schedule> -L 50 --json databaseId,conclusion,headSha` (`<branch>`: the integration
  branch; scheduled runs are listed under the default branch). Take the newest run with a verdict (skip running,
  `cancelled`, `skipped`); none in a full list → double `-L` until one shows or the list comes back short. Any verdict
  not `success` → red. A `cancelled` run newer than that one may hold a failed job
  (`gh run view <id> -R <target-repo> --json jobs`): that is red too. Green again = a `success` run on the commit that
  fixed it or later (`gh run watch <id> -R <target-repo>`), not an older one. A known flake:
  `gh run rerun <id> -R <target-repo> --failed`, then watch it.
- Revert: `gh pr revert N -R <target-repo>`.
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
since=$(date -u -d '7 days ago' +%F 2>/dev/null || date -u -v-7d +%F)    # UTC; PowerShell: (Get-Date).ToUniversalTime().AddDays(-7).ToString('yyyy-MM-dd')
until=$(date -u -d yesterday +%F 2>/dev/null || date -u -v-1d +%F)
day=<YYYY-MM-DD>   # one UTC day at a time, from $since through $until
gh pr list --state merged --search "merged:$since..$until" -L 200 --json number,title,createdAt,mergedAt,comments
gh run list --branch <integration-branch> --created "${day}T00:00:00Z..${day}T23:59:59Z" -L 1000 --json workflowName,conclusion
gh run list --event pull_request --status completed --created "${day}T00:00:00Z..${day}T23:59:59Z" -L 1000 --json databaseId,headSha,workflowName,createdAt,conclusion
gh pr list -L 200 --json number,title,isDraft,labels
gh issue list -l needs-owner -L 200
git worktree list ; git branch -r --merged origin/<integration-branch>
```
A run listing with filters returns at most 1,000 runs (GitHub docs, workflow runs), whatever `-L` says: query one
UTC window at a time, both bounds set, windows that do not overlap (a day, or less), and halve a window whose list has
1,000 rows. `-L 200` lists: a
list as long as its `-L` was cut, double it. A rerun replaces the run's listing with its latest attempt, so fetch
attempt 1 for each run id: `gh api repos/<o>/<r>/actions/runs/<id>/attempts/1 --jq '[.created_at,.updated_at,.conclusion]'`.
Count reverts by title `Revert "`; median of mergedAt − createdAt; average of `Token:` comment lines. Gate time per
head sha: from the earliest `created_at` to the latest `updated_at` of attempt 1 of its required workflows' runs, only
for head shas whose required runs all finished `success` or `failure` (pending, canceled and skipped runs would skew
the percentiles); say how many head shas the median and p90 used.

Online self-hosted runners: `gh api --paginate repos/<owner>/<repo>/actions/runners` (and `orgs/<owner>/actions/runners`); keep
`status: online`. Always run it for a private repo (`gh repo view --json isPrivate`), whatever the workflow's `runs-on` says; never for a public one. No list or no access → say so, propose nothing.
