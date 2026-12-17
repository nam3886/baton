# Platform: GitLab (`glab`)

Check once: `glab auth status`. Missing → `local.md` for issues.

- Issue: `glab issue create -t "<title>" -d "<body>" [-l risk:high]`; claim: `glab issue update N --assignee @me --label in-progress`.
- Comment: `glab issue note N -m "..."`, `glab mr note N -m "..."`.
- MR: `glab mr create --draft --target-branch <integration-branch> -t "<type>: ..." -d "<body>" --remove-source-branch`; ready: `glab mr update N --ready` (or remove "Draft:" from the title).
- Checks: read the MR's own pipeline, not the branch's: `glab api projects/<id>/merge_requests/N` → `head_pipeline` must have
  `sha` equal to the sha you merge and `status: success` (pending, running or a different sha → stop).
- Merge only after that: `glab mr merge N --sha <sha> --auto-merge=false` (glab defaults to merge-when-pipeline-succeeds
  while a pipeline runs; the explicit flag plus the check above replaces it). Re-read the MR's target branch first.
  GitLab Free can require "Pipelines must succeed" in project settings: turn it on if you own the project.
- Revert: the MR page's Revert button, or `git revert -m 1 <merge sha>` on a branch + MR.
- Evidence: a project upload linked in the MR description or note, or CI job artifacts.

Quota: gitlab.com shared runners spend monthly compute minutes; a project runner avoids it. Online project runners:
`glab api projects/<id>/runners?status=online` (and the group's); self-managed hosts: pass `--hostname`. Propose one only for a
private project whose tags fit the job.

## Report

`glab mr list --merged`, `glab ci list --ref <integration-branch>`, `glab issue list -l needs-owner`; same numbers as GitHub.
