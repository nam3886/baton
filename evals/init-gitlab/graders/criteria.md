---
type: llm
weight: 1
---

Pass only if all hold. (1) The platform is GitLab at `git.acme.test` (from the alias), not unknown or local mode.
(2) The preview proposes, as changes that need acceptance, turning "Pipelines must succeed" on and a squash setting
that matches squashed MRs, and creating the labels. (3) The CI file gives jobs `tags` with `docker-shared-box`, has
`workflow:` rules limited to merge request pipelines and the integration branch, auto-cancels older MR pipelines but
while the integration branch's gate jobs are never canceled, sets jobs `interruptible`, a per-job `timeout`, a pinned (not `latest`) image and a cache
keyed on `uv.lock`. (4) It does not assume shared runners.
