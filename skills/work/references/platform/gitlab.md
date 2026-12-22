# Platform: GitLab (`glab`)

Check once: `glab auth status`, then `glab api user`: its `username` must be the AGENTS.md `GitLab account`, and it is the
name `--assignee` takes (`@me` is not accepted). Missing → `local.md` for issues.

**Project and host.** `<id>` below = the target project's numeric id or URL-encoded path (`group%2Fproject`), never the
fork. Remote through an SSH alias: the real host is the `hostname` line of `ssh -G <alias>`; pass `--hostname <host>` to
`glab api` and `-R https://<host>/<group>/<project>` to the other commands.

**Several accounts on one host** overwrite each other in the keyring. Give each its own config folder outside the repo,
and log in once per folder (the user runs it): `GLAB_CONFIG_DIR=<folder> glab auth login --hostname <host>
--insecure-storage` (the token is then plain text in that folder: keep it private). Set `GLAB_CONFIG_DIR` in the agent's
local, uncommitted settings for the repo (Claude Code: `env` in `.claude/settings.local.json`). A new worktree or another
agent may not have it: `glab api user` shows the wrong account → prefix the commands with it.

## Issues and MRs

- Issue: `glab api -X POST projects/<id>/issues -f title="<title>" -F description=@body.md` (add `-f labels=risk:high` if
  needed): the JSON has `iid` and `web_url` (`glab issue create` does not reliably print the URL).
- Claim through the API (`glab issue update --assignee` can fail silently): `glab api -X PUT projects/<id>/issues/N
  -F 'assignee_ids=[<your id from glab api user>]' -f add_labels=in-progress`, then read back `assignees[].username`.
  `assignee_ids` replaces the list, so reading back cannot show a race: claim only an issue with no assignee (or a
  placeholder, below), then post a note `claim: <branch>` and read the notes: an older claim note posted since the
  issue was last unassigned wins.
  An import placeholder account as assignee (issues and MRs moved from another platform) is not someone's claim:
  replace it.
- Comment: `glab issue note N -m "..."`, `glab mr note create N -m "..."` (plain `glab mr note -m` is deprecated). Add `-R <target-project>` to every call after create.
- MR: `glab mr create -y --draft --repo <target-project> --head <fork-project> --source-branch <branch> --target-branch <integration-branch> -t "<PR title, work step 7>" -d "$(cat body.md)" --remove-source-branch` (`--head` only for a fork; same project: omit it). There is no `-F body.md`. Ready: `glab mr update N -R <target-project> --ready`.
- **No pipeline on the new MR** (`glab api projects/<id>/merge_requests/N/pipelines` empty or without the head sha, as
  can happen for a branch pushed before the MR existed): `glab api -X POST projects/<id>/merge_requests/N/pipelines`.

## Ship (work steps 5-9, in this order)

1. Fetch and rebase on `<base-ref>`. Generated files that conflict or are now out of order (a migration stamped older
   than one already on the integration branch): regenerate with their tool, recommit.
2. Diff scan of work step 4: size, secrets, deleted or skipped tests, disabled checks, sensitive paths; high-risk paths
   line by line.
3. `git push --force-with-lease --force-if-includes -u <remote> <branch>`; an armed auto-merge is canceled first (below).
4. Create the MR at once (body: `Closes #N` or `Refs #N`, evidence, risk), check it has a pipeline, attach evidence.
5. Merge gate, then auto-merge.
6. Comment branch, worktree and MR link on the issue.

## Checks

- Read the MR's own pipeline, not the branch's: `glab api projects/<id>/merge_requests/N` → `target_project_id` and
  `target_branch` must be the recorded target; `head_pipeline` must have `sha` equal to the sha you merge and
  `status: success`. MR **list** responses have no `head_pipeline`: use this call, or `.../merge_requests/N/pipelines`.
- Wait for the pipeline (`work` step 9): wait on the MR's `head_pipeline` by its `project_id` and `id`, not by branch
  (MR pipelines do not run on the branch ref). One command per MR, run in the background; then make the check above:
  `until glab api projects/<pipeline-project-id>/pipelines/<pipeline-id> | grep -qE '"status": ?"(success|failed|canceled|skipped|manual)"'; do sleep 30; done`
- Red pipeline with **no jobs** = the CI file is invalid: `glab api projects/<id>/pipelines/<pipeline-id>` →
  `yaml_errors` (the pipeline page and CLI may show no message); check a fix before pushing with `glab api -X POST projects/<id>/ci/lint -F content=@.gitlab-ci.yml`.
- A job trace is cut off when long (`glab ci trace`, `.../jobs/<job-id>/trace`): read the test result from an artifact
  (junit report or log file), `glab api projects/<id>/jobs/<job-id>/artifacts/<path>`; job ids:
  `"projects/<id>/pipelines/<pipeline-id>/jobs?per_page=100&page=1"` (then `page=2`, … while a page is full).
- Red integration branch: `glab api "projects/<id>/pipelines?ref=<integration-branch>&source=push&per_page=100&page=1"`
  (newest first). Judge by job, not by pipeline status (a superseded heavy job leaves a pipeline `canceled` that may
  hold a failed gate job): for each job, its newest `success` or `failed` run on the branch
  (`"projects/<id>/pipelines/<pipeline-id>/jobs?per_page=100&page=1"`, newest pipeline first); any `failed` → red.
  A heavy suite on a schedule: the same with `source=schedule`. While a job has no verdict yet, read `page=2`, then 3,
  … (same `per_page`) until it has one or the list comes back short; a full jobs page has a next one too. Green
  again = success on the fix commit or later. Re-run for a known flaky test (`work` step 9):
  `glab api -X POST projects/<id>/pipelines/<pipeline-id>/retry`.

## Merge

Read the project first: `glab api projects/<id>` → `only_allow_merge_if_pipeline_succeeds`,
`allow_merge_on_skipped_pipeline`, `merge_method`, `squash_option`.

**Tested on the latest integration branch.** Without merge trains or merged results pipelines (Premium), an MR's green
pipeline says nothing about commits merged since. Before the gate: `glab api
"projects/<id>/merge_requests/N?include_diverged_commits_count=true"` → `diverged_commits_count` above 0 → rebase this
MR (Ship step 1, push, new pipeline; for high risk, before asking for review and approval). Only the MR whose turn it
is: rebasing every open MR after each merge burns CI for results that go stale again. `merge_method` `rebase_merge`
(semi-linear) or `ff` makes GitLab enforce this. A batch MR is never rebased: rebuild it (Batch, step 5).

**First true, second not true, AGENTS.md `Merge` says auto, MRs have their own pipeline (CI only on branch pushes never
auto-merges, `work` step 9), and `merge_method` is `rebase_merge` or `ff` → native auto-merge.** With `merge`, another
MR can land while this one waits, so the merged result was never tested: take the other path. Arm it only when the MR has a
pipeline for this sha and everything in the merge gate except that pipeline's result already holds (recorded target
project and branch; evidence attached; high risk: review and approval of this sha; integration branch not red). Approval given only as words in this session
(`work` step 8) → do not arm: wait for the pipeline and merge in this session. Then,
with the repo's own squash choice (`squash_option` `always` → `true`, `never` → `false`):

```
glab api -X PUT projects/<id>/merge_requests/N/merge -F merge_when_pipeline_succeeds=true -F auto_merge=true \
  -f sha=<full sha> -F should_remove_source_branch=true -F squash=<true|false>
```

- 404 or 405 right after creating the MR = the pipeline does not exist yet: wait 10 seconds and retry, up to 5 times.
  `sha` (and `--sha` below) takes the full 40 characters: a short one gives 409 "SHA does not match HEAD". With the full
  one, 409 = the head moved: stop, run the gate again.
- Read back `glab api projects/<id>/merge_requests/N`: `merge_when_pipeline_succeeds: true` or `state: merged`. Neither →
  it is not armed, whatever the call printed.
- Before any further push, or when the integration branch turns red:
  `glab api -X POST projects/<id>/merge_requests/N/cancel_merge_when_pipeline_succeeds`.
- Still wait for the pipeline and confirm `state: merged` before clean up. GitLab does not watch the integration branch:
  one that turns red while the MR is armed does not stop the merge, so check it again after.

**Otherwise** → never arm it (with no pipeline, or a skipped one, it would merge at once). Wait, pass the gate (the
diverged count again), then
`glab mr merge N -R <target-project> -y --sha <sha> --auto-merge=false`. If you own the project and AGENTS.md `Platform
settings` lets baton change them, propose turning "Pipelines must succeed" on (available on Free).

After the merge, `git ls-remote --heads <remote> <branch>` must be empty. An MR imported from another platform may not
remove its source branch: delete it only if it is still at the merged head, `git push
--force-with-lease=<branch>:<merged head sha> <source-remote> :<branch>` (refused → someone pushed or reused the
branch: leave it and say so).

Revert: the MR page's Revert button, or `git revert -m 1 <merge sha>` on a branch + MR.

## Batch (a manual merge train)

Several green MRs waiting, no merge trains, AGENTS.md `Merge` says auto (else list the order and ask), and
`squash_option` is not `always` (else one at a time: a squash merge rewrites the MRs into one commit, GitLab does not
mark them merged, and reverting one of them depends on a commit nothing references).

1. Each MR passes the whole merge gate by itself, except being behind the tip; cancel its armed
   auto-merge. MRs stay as they are: no rebase. A high-risk MR is not batched (its approval is for it alone).
2. Branch `batch/<name>` from the latest integration tip; for each MR in turn `git merge --no-ff <its head sha>`, so
   each keeps its own merge commit. A conflict → `git merge --abort`, leave that MR for its own turn: a resolution made
   here was never reviewed.
3. Push the branch and open one MR from it (never push the integration branch). Description: the included MRs with
   head sha and merge commit sha, and their `Closes #N` / `Refs #N` lines. One pipeline, the same gate.
4. Red → a known flaky test is re-run once; else batch only the first half. Green → land it, then batch the rest on
   the new tip (so MRs that fail only together still meet); red → halve again. The MR that is red alone on the tip is
   the bad one: comment on it, take it out, batch the rest.
5. Green, but the integration branch moved since the batch branch was made → never rebase a batch (a rebase flattens
   the per-MR merge commits or rewrites the included heads). Rebuild it: a new branch from the new tip, the same
   recorded head shas merged with `--no-ff` (step 2), a new MR and pipeline, the gate again; close the old batch MR and delete its branch.
   Green and not stale → merge with `squash=false` and `--sha` / `sha`. Read back every included MR: `state: merged`; one that is not
   gets a comment naming the batch MR, then close it, but only if its head is still the included sha (newer commits →
   leave it open, comment, keep its branch). Delete included source branches with the lease above, check the issues
   closed.
6. Revert one change: `git revert -m 1 <its merge commit sha>` on a branch + MR.

## Evidence

Images and video go to the project's uploads, not to CI artifacts. `glab api -F file=@x` does not send multipart; use
curl with glab's token as a Bearer header (`PRIVATE-TOKEN` rejects an OAuth token), passed on stdin so it is not in the
process list. Run `glab api user` first (refreshes
the token), and never print the token:

```
TOKEN=$(glab config get token --host <host>)
[ -n "$TOKEN" ] || TOKEN=$(glab auth status --hostname <host> --show-token 2>&1 | sed -n 's/.*Token[^:]*: *//p')   # keyring
printf 'Authorization: Bearer %s' "$TOKEN" | curl -sS --fail-with-body -H @- -F "file=@shot.png" "https://<host>/api/v4/projects/<id>/uploads"
```

Keep every token command inside `$(...)` as above: run alone, it prints the token.
In a private or internal project, uploaded images and video show only to signed-in users with access while the project
setting "Require authentication to view media files" is on (`glab api projects/<id>` → `enforce_auth_checks_on_uploads`).
Off → anyone with the URL sees them: upload nothing sensitive, and tell the user. Someone outside who must see the
evidence: say they cannot; do not make the project or file public for it.

Put the returned `markdown` in an MR comment with the sha it shows:
`glab mr note create N -R <target-project> -m "Evidence @ <sha>: <markdown>"`.

## Runners and report

Image pulls on your own runner are the runner's setting, not the CI file's (no `pull_policy: always` on jobs, with
pinned tags): in its `config.toml`, `pull_policy = ["always", "if-not-present"]` with `allowed_pull_policies` listing
both lets a job start from the local image during a registry outage. Only on a runner whose projects trust each other: a
cached private image is then usable by a job that could not pull it.

Quota: gitlab.com shared runners spend monthly compute minutes; a project or group runner avoids it, and a self-managed
host may have no shared runner at all. Online runners:
`glab api --paginate "projects/<id>/runners?status=online&per_page=100"` (quote the URL: an unquoted `?` is a zsh glob and stops before the API is called); tags: `glab api runners/<runner-id>` → `tag_list`, `run_untagged`. Self-managed hosts: pass `--hostname`. Always run it for a private project (visibility via `glab api projects/<id>`), never for a public one; propose a runner only when its tags fit the job. No list or no access → say so, propose nothing.

Report, every list read to its end (one page is 20-100 rows):

```
glab api --paginate "projects/<id>/merge_requests?state=merged&updated_after=<start>&updated_before=<end>&per_page=100"   # keep merged_at in the period
glab api --paginate "projects/<id>/merge_requests?state=opened&per_page=100"
glab api --paginate "projects/<id>/pipelines?updated_after=<start>&updated_before=<end>&per_page=100"
glab api --paginate "projects/<id>/issues?state=opened&labels=needs-owner&per_page=100"
```
Same numbers as GitHub; keep each query to a date window small enough that its list ends well short of the host's
record limit. Gate time: pipelines with `source` `merge_request_event` (branch-only CI: the branch `push`
ones) and `status` `success` or `failed`, `updated_at` − `created_at`; say how many pipelines the median and p90 used. A retry runs inside the same
pipeline and moves `updated_at`, and the pipeline list does not show it: read the pipeline's jobs twice, paginated
(`projects/<id>/pipelines/<pid>/jobs?per_page=100` and the same with `&include_retried=true`); more jobs with it → the
pipeline was retried, leave it out.
