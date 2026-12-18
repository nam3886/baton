# Platform: GitLab (`glab`)

Check once: `glab auth status`. Missing → `local.md` for issues.

- Issue: `glab issue create -t "<title>" -d "<body>" -y [-l risk:high]`; claim: `glab issue update N --assignee <your-username> --label in-progress` (`@me` is not documented in glab 1.131).
- Comment: `glab issue note N -m "..."`, `glab mr note create N -m "..."` (plain `glab mr note -m` is deprecated). Add `-R <target-project>` to every call after create.
- MR: `glab mr create -y --draft --repo <target-project> --head <fork-project> --source-branch <branch> --target-branch <integration-branch> -t "<PR title, work step 7>" -d "<body>" --remove-source-branch` (`--head` only for a fork; same project: omit it); ready: `glab mr update N -R <target-project> --ready` (or remove "Draft:" from the title).
- Checks: read the MR's own pipeline, not the branch's: `glab api projects/<id>/merge_requests/N` (`<id>` = the target project id or its URL-encoded path, never the fork) → `target_project_id` and `target_branch` must be the recorded target; `head_pipeline` must have
  `sha` equal to the sha you merge and `status: success` (pending, running or a different sha → stop).
- Wait for the pipeline (`work` step 9): `glab ci status --live --branch <source-branch> -R <target-project>` (a fork: the
  project the pipeline runs in), one command per MR; then make the check above (the MR's
  `head_pipeline` still running → wait again: `--live` may have followed another pipeline).
- Red integration branch: `glab ci list --ref <integration-branch> --source push -R <target-project>` (not scheduled
  ones); the newest finished pipeline that is not canceled or skipped did not succeed → red. Green again = success on the
  fix commit or later.
- Merge only after that: `glab mr merge N -R <target-project> -y --sha <sha> --auto-merge=false` (glab defaults to merge-when-pipeline-succeeds
  while a pipeline runs; the explicit flag plus the check above replaces it). Re-read the MR's target branch first.
  GitLab Free can require "Pipelines must succeed" in project settings: turn it on if you own the project.
- Revert: the MR page's Revert button, or `git revert -m 1 <merge sha>` on a branch + MR.
- Evidence: a project upload linked in the MR description or note, or CI job artifacts.

Quota: gitlab.com shared runners spend monthly compute minutes; a project runner avoids it. Online project runners:
`glab api "projects/<id>/runners?status=online"` (quote the URL: an unquoted `?` is a zsh glob and stops before the API is called) (and the group's); self-managed hosts: pass `--hostname`. Always run it for a private project (visibility via `glab api projects/<id>`), never for a public one; propose a runner only when its tags fit the job. No list or no access → say so, propose nothing.

## Report

`glab mr list --merged`, `glab ci list --ref <integration-branch>`, `glab issue list -l needs-owner`; same numbers as GitHub.
