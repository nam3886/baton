# Platform: GitLab (`glab`)

Check once: `glab auth status`. Missing → `local.md` for issues.

- Issue: `glab issue create -t "<title>" -d "<body>" [-l risk:high]`; claim: `glab issue update N --assignee @me --label in-progress`.
- Comment: `glab issue note N -m "..."`, `glab mr note N -m "..."`.
- MR: `glab mr create --draft -t "<type>: ..." -d "<body>" --remove-source-branch`; ready: `glab mr update N --ready` (or remove "Draft:" from the title).
- Checks: `glab ci status` on the branch; `glab mr view N` shows the pipeline.
- Read the pipeline of that sha first (`glab mr view N`, `glab ci status`); merge only when it is `success`: `glab mr merge N --sha <sha>`. Never use auto-merge-when-pipeline-succeeds (GitLab Free can require "Pipelines
  must succeed" in project settings: turn it on if you own the project).
- Revert: the MR page's Revert button, or `git revert -m 1 <merge sha>` on a branch + MR.
- Evidence: a project upload linked in the MR description or note, or CI job artifacts.

Quota: gitlab.com shared runners spend monthly compute minutes; a project runner avoids it. Online project runners:
`glab api projects/<id>/runners?status=online` (and the group's); self-managed hosts: pass `--hostname`. Propose one only for a
private project whose tags fit the job.

## Report

`glab mr list --merged`, `glab ci list --ref <integration-branch>`, `glab issue list -l needs-owner`; same numbers as GitHub.
